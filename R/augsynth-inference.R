# This file is adapted from the augsynth package (commit 7e70072, v0.2.0),
# https://github.com/ebenmichael/augsynth
# Copyright (c) 2018 Elijahu Ben-Michael. Licensed under the MIT license; see
# inst/COPYRIGHTS for the full notice. Modified for causewise.

################################################################################
## Code for inference
################################################################################

# Jackknife+ algorithm over time
# @param ascm Fitted `augsynth` object
# @param alpha Confidence level
# @param conservative Whether to use the conservative jackknife+ procedure
# @return List that contains:
#          \item{"att"}{Vector of ATT estimates}
#          \item{"heldout_att"}{Vector of ATT estimates with the time period held out}
#          \item{"se"}{Standard error, always NA but returned for compatibility}
#          \item{"lb"}{Lower bound of 1 - alpha confidence interval}
#          \item{"ub"}{Upper bound of 1 - alpha confidence interval}
#          \item{"alpha"}{Level of confidence interval}
time_jackknife_plus <- function(ascm, alpha = 0.05, conservative = F) {
    wide_data <- ascm$data
    synth_data <- ascm$data$synth_data
    n <- nrow(wide_data$X)
    n_c <- dim(synth_data$Z0)[2]
    Z <- wide_data$Z

    t0 <- dim(synth_data$Z0)[1]
    tpost <- ncol(wide_data$y)
    t_final <- dim(synth_data$Y0plot)[1]

    jack_ests <- lapply(1:t0,
        function(tdrop) {
            # drop unit i
            new_data <- drop_time_t(wide_data, Z, tdrop)
            # refit
            new_ascm <- do.call(fit_augsynth_internal,
                    c(list(wide = new_data$wide,
                            synth_data = new_data$synth_data,
                            Z = new_data$Z,
                            progfunc = ascm$progfunc,
                            scm = ascm$scm,
                            fixedeff = ascm$fixedeff),
                        ascm$extra_args))
            # get ATT estimates and held out error for time t
            # t0 is prediction for held out time
            est <- predict(new_ascm, att = F)[(t0 +1):t_final]
            est <- c(est, mean(est))
            err <- c(colMeans(wide_data$X[wide_data$trt == 1,
                                         tdrop,
                                         drop = F]) -
                    predict(new_ascm, att = F)[t0])
            list(err, rbind(est + abs(err), est - abs(err), est + err, est))
        })
    # get errors and jackknife distribution
    held_out_errs <- vapply(jack_ests, `[[`, numeric(1), 1)
    jack_dist <- vapply(jack_ests, `[[`,
                        matrix(0, nrow = 4, ncol = tpost + 1), 2)

    out <- list()
    att <- predict(ascm, att = T)
    out$att <- c(att,
                 mean(att[(t0 + 1):t_final]))
    # held out ATT
    out$heldout_att <- c(held_out_errs,
                          att[(t0 + 1):t_final],
                          mean(att[(t0 + 1):t_final]))

    # out$se <- rep(NA, 10 + tpost)
    if(conservative) {
        qerr <- stats::quantile(abs(held_out_errs), 1 - alpha)
        out$lb <- c(rep(NA, t0), apply(jack_dist[4,,], 1, min) - qerr)
        out$ub <- c(rep(NA, t0), apply(jack_dist[4,,], 1, max) + qerr)
    } else {
        out$lb <- c(rep(NA, t0), apply(jack_dist[2,,], 1, stats::quantile, alpha / 2))
        out$ub <- c(rep(NA, t0), apply(jack_dist[1,,], 1, stats::quantile, 1 - alpha / 2))
    }
    # shift back to ATT scale
    y1 <- predict(ascm, att = F) + att
    y1 <-  c(y1, mean(y1[(t0 + 1):t_final]))
    shifted_lb <- y1 - out$ub
    shifted_ub <- y1 - out$lb
    out$lb <- shifted_lb
    out$ub <- shifted_ub
    out$alpha <- alpha


    return(out)
}

# Drop time period from pre-treatment data
# @param wide_data (X, y, trt)
# @param Z Covariates matrix
# @param t_drop Time to drop
# @noRd
drop_time_t <- function(wide_data, Z, t_drop) {

        new_wide_data <- list()
        new_wide_data$trt <- wide_data$trt
        new_wide_data$X <- wide_data$X[, -t_drop, drop = F]
        new_wide_data$y <- cbind(wide_data$X[, t_drop, drop = F],
                                 wide_data$y)

        X0 <- new_wide_data$X[new_wide_data$trt == 0,, drop = F]
        x1 <- matrix(colMeans(new_wide_data$X[new_wide_data$trt == 1,,
                                              drop = F]),
                     ncol=1)
        y0 <- new_wide_data$y[new_wide_data$trt == 0,, drop = F]
        y1 <- colMeans(new_wide_data$y[new_wide_data$trt == 1,, drop = F])

        new_synth_data <- list()
        new_synth_data$Z0 <- t(X0)
        new_synth_data$X0 <- t(X0)
        new_synth_data$Z1 <- x1
        new_synth_data$X1 <- x1

        return(list(wide_data = new_wide_data,
                    synth_data = new_synth_data,
                    Z = Z))
}

# Conformal inference procedure to compute p-values and point-wise confidence intervals
# @param ascm Fitted `augsynth` object
# @param alpha Confidence level
# @param stat_func Function to compute test statistic
# @param type Either "iid" for iid permutations or "block" for moving block permutations; default is "block"
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param grid_size Number of grid points to use when inverting the hypothesis test
# @return List that contains:
#          \item{"att"}{Vector of ATT estimates}
#          \item{"heldout_att"}{Vector of ATT estimates with the time period held out}
#          \item{"se"}{Standard error, always NA but returned for compatibility}
#          \item{"lb"}{Lower bound of 1 - alpha confidence interval}
#          \item{"ub"}{Upper bound of 1 - alpha confidence interval}
#          \item{"p_val"}{p-value for test of no post-treatment effect}
#          \item{"alpha"}{Level of confidence interval}

conformal_inf <- function(ascm, alpha = 0.05,
                          stat_func = NULL, type = "iid",
                          q = 1, ns = 1000, grid_size = 50) {
  wide_data <- ascm$data
  synth_data <- ascm$data$synth_data
  n <- nrow(wide_data$X)
  n_c <- dim(synth_data$Z0)[2]
  Z <- wide_data$Z

  t0 <- dim(synth_data$Z0)[1]
  tpost <- ncol(wide_data$y)
  t_final <- dim(synth_data$Y0plot)[1]

  # grid of nulls
  att <- predict(ascm, att = T)
  post_att <- att[(t0 +1):t_final]
  post_sd <- sqrt(mean(post_att ^ 2))
  # iterate over post-treatment periods to get pointwise CIs
  vapply(1:tpost,
         function(j) {
          # fit using t0 + j as a pre-treatment period and get reisduals
          new_wide_data <- wide_data
          new_wide_data$X <- cbind(wide_data$X, wide_data$y[, j, drop = TRUE])
          if(tpost > 1) {
            new_wide_data$y <- wide_data$y[, -j, drop = FALSE]
          } else {
            # set the post period has to be *something*
            new_wide_data$y <- matrix(1, nrow = n, ncol = 1)
          }


          # make a grid around the estimated ATT
          grid <- seq(att[t0 + j] - 2 * post_sd, att[t0 + j] + 2 * post_sd,
                      length.out = grid_size)
          compute_permute_ci(new_wide_data, ascm, grid, 1, alpha, type,
                             q, ns, stat_func)
         },
         numeric(3)) -> cis

  # test a null post-treatment effect
  new_wide_data <- wide_data
  new_wide_data$X <- cbind(wide_data$X, wide_data$y)
  new_wide_data$y <- matrix(1, nrow = n, ncol = 1)
  null_p <- compute_permute_pval(new_wide_data, ascm, 0, ncol(wide_data$y),
                                 type, q, ns, stat_func)
  out <- list()
  att <- predict(ascm, att = T)
  out$att <- c(att, mean(att[(t0 + 1):t_final]))
  # out$se <- rep(NA, t_final)
  # out$sigma <- NA
  out$lb <- c(rep(NA, t0), cis[1, ], NA)
  out$ub <- c(rep(NA, t0), cis[2, ], NA)
  out$p_val <- c(rep(NA, t0), cis[3, ], null_p)
  out$alpha <- alpha
  return(out)
}


# Conformal inference procedure to compute a confidence interval for a linear in time effect
# @param ascm Fitted `augsynth` object
# @param alpha Confidence level
# @param stat_func Function to compute test statistic
# @param type Either "iid" for iid permutations or "block" for moving block permutations; default is "iid"
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param grid_size Number of grid points to use when inverting the hypothesis test
# @return List that contains:
#          \item{"att"}{Vector of ATT estimates}
#          \item{"heldout_att"}{Vector of ATT estimates with the time period held out}
#          \item{"se"}{Standard error, always NA but returned for compatibility}
#          \item{"lb"}{Lower bound of 1 - alpha confidence interval}
#          \item{"ub"}{Upper bound of 1 - alpha confidence interval}
#          \item{"p_val"}{p-value for test of no post-treatment effect}
#          \item{"alpha"}{Level of confidence interval}
conformal_inf_linear <- function(ascm, alpha = 0.05,
                          stat_func = NULL, type = "iid",
                          q = 1, ns = 1000, grid_size = 50) {
  wide_data <- ascm$data
  synth_data <- ascm$data$synth_data
  n <- nrow(wide_data$X)
  n_c <- dim(synth_data$Z0)[2]
  Z <- wide_data$Z

  t0 <- dim(synth_data$Z0)[1]
  tpost <- ncol(wide_data$y)
  t_final <- dim(synth_data$Y0plot)[1]

  # grid of nulls
  att <- predict(ascm, att = T)
  post_att <- att[(t0 +1):t_final]
  post_second <- sqrt(mean(post_att^2))

  # grid for slope
  # use ols to get pilot estimate
  ts <- 1:tpost
  lm_out <- summary(lm(post_att ~ ts))$coefficients
  # grid for intercept
  grid_int <- seq(lm_out[1,1] - 2 * post_second,
                  lm_out[1,1] + 2 * post_second,
                  length.out = grid_size)
  if(tpost == 2) {
    warning(paste0("There are 2 post-treatment time periods, so a linear model has a perfect fit. A confidence interval for the slope may not be reasonable here."))
    grid_slope <- seq(lm_out[2,1] - abs(lm_out[2,1]),
                  lm_out[2,1] + abs(lm_out[2,1]),
                  length.out = grid_size)
  } else if(tpost <= 1) {
    stop("There is only one post-treatment time period, so an intercept and a slope cannot be computed.")
  } else {
    grid_slope <- seq(lm_out[2,1] - 4 * lm_out[2,2] * sqrt(tpost),
                  lm_out[2,1] + 4 * lm_out[2,2] * sqrt(tpost),
                  length.out = grid_size)
  }

  # test a null post-treatment effect
  new_wide_data <- wide_data
  new_wide_data$X <- cbind(wide_data$X, wide_data$y)
  new_wide_data$y <- matrix(1, nrow = n, ncol = 1)
  null_p <- compute_permute_pval(new_wide_data, ascm, 0, ncol(wide_data$y), 
                                 type, q, ns, stat_func)

  # confidence interval for linear in time treatment effects
  cis <- compute_permute_ci_linear(new_wide_data, ascm, grid_int, grid_slope,
                                   ncol(wide_data$y), alpha, type, q, ns, stat_func)

  return(cis)
}


# Compute conformal test statistics
# @param wide_data List containing pre- and post-treatment outcomes and outcome vector
# @param ascm Fitted `augsynth` object
# @param h0 Null hypothesis to test
# @param post_length Number of post-treatment periods
# @param type Either "iid" for iid permutations or "block" for moving block permutations
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param stat_func Function to compute test statistic
#
# @return List that contains:
#         \itemize{
#          \item{"resids"}{Residuals after enforcing the null}
#          \item{"test_stats"}{Permutation distribution of test statistics}
#          \item{"stat_func"}{Test statistic function}
#         }
# @noRd
compute_permute_test_stats <- function(wide_data, ascm, h0,
                                       post_length, type,
                                       q, ns, stat_func) {
  # format data
  new_wide_data <- wide_data
  t0 <- ncol(wide_data$X) - post_length
  tpost <- t0 + post_length
  # adjust outcomes for null
  new_wide_data$X[wide_data$trt == 1,(t0 + 1):tpost ] <- new_wide_data$X[wide_data$trt == 1,(t0 + 1):tpost] - h0
  X0 <- new_wide_data$X[new_wide_data$trt == 0,, drop = F]
  x1 <- matrix(colMeans(new_wide_data$X[new_wide_data$trt == 1,, drop = F]),
              ncol=1)

  new_synth_data <- list()
  new_synth_data$Z0 <- t(X0)
  new_synth_data$X0 <- t(X0)
  new_synth_data$Z1 <- x1
  new_synth_data$X1 <- x1

  # fit synth with adjusted data and get residuals
  new_ascm <- do.call(fit_augsynth_internal,
                    c(list(wide = new_wide_data,
                            synth_data = new_synth_data,
                            Z = wide_data$Z,
                            progfunc = ascm$progfunc,
                            scm = ascm$scm,
                            fixedeff = ascm$fixedeff),
                        ascm$extra_args))
  resids <- predict(new_ascm, att = T)[1:tpost]
  # permute residuals and compute test statistic
  if(is.null(stat_func)) {
    stat_func <- function(x) (sum(abs(x) ^ q)  / sqrt(length(x))) ^ (1 / q)
  }
  if(type == "iid") {
    test_stats <- sapply(1:ns,
                        function(x) {
                          reorder <- sample(resids)
                          stat_func(reorder[(t0 + 1):tpost])
                        })
  } else {
    ## increment time by one step and wrap
    test_stats <- sapply(1:tpost,
                        function(j) {
                          reorder <- resids[(0:tpost -1 + j) %% tpost + 1]
                          stat_func(reorder[(t0 + 1):tpost])
                        })
  }

  return(list(resids = resids,
              test_stats = test_stats,
              stat_func = stat_func))
}


# Compute conformal p-value
# @param wide_data List containing pre- and post-treatment outcomes and outcome vector
# @param ascm Fitted `augsynth` object
# @param h0 Null hypothesis to test
# @param post_length Number of post-treatment periods
# @param type Either "iid" for iid permutations or "block" for moving block permutations
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param stat_func Function to compute test statistic
#
# @return Computed p-value
# @noRd
compute_permute_pval <- function(wide_data, ascm, h0,
                                 post_length, type,
                                 q, ns, stat_func) {
  t0 <- ncol(wide_data$X) - post_length
  tpost <- t0 + post_length
  out <- compute_permute_test_stats(wide_data, ascm, h0,
                                    post_length, type, q, ns, stat_func)
  mean(out$stat_func(out$resids[(t0 + 1):tpost]) <= out$test_stats)
}

# Compute conformal p-value
# @param wide_data List containing pre- and post-treatment outcomes and outcome vector
# @param ascm Fitted `augsynth` object
# @param grid Set of null hypothesis to test for inversion
# @param post_length Number of post-treatment periods
# @param type Either "iid" for iid permutations or "block" for moving block permutations
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param stat_func Function to compute test statistic
#
# @return (lower bound of interval, upper bound of interval, p-value for null of 0 effect)
# @noRd
compute_permute_ci <- function(wide_data, ascm, grid,
                               post_length, alpha, type,
                               q, ns, stat_func) {
  # make sure 0 is in the grid
  grid <- c(grid, 0)
  ps <-sapply(grid,
              function(x) {
                compute_permute_pval(wide_data, ascm, x,
                                     post_length, type, q, ns, stat_func)
              })
  c(min(grid[ps >= alpha]), max(grid[ps >= alpha]), ps[grid == 0])
}



# Compute conformal confidence interval for a linear model for effects
# int + slope * time
# @param wide_data List containing pre- and post-treatment outcomes and outcome vector
# @param ascm Fitted `augsynth` object
# @param grid_int Set of null hypothesis values for the intercept
# @param grid_slope Set of null hypothesis values for the slope
# @param post_length Number of post-treatment periods
# @param type Either "iid" for iid permutations or "block" for moving block permutations
# @param q The norm for the test static `((sum(x ^ q))) ^ (1/q)`
# @param ns Number of resamples for "iid" permutations
# @param stat_func Function to compute test statistic
# 
# @return (lower bound of interval, upper bound of interval, p-value for null of 0 effect)
# @noRd
compute_permute_ci_linear <- function(wide_data, ascm, grid_int, grid_slope,
                               post_length, alpha, type,
                               q, ns, stat_func) {
  # make sure 0 is in both grids
  # grid_int <- c(grid_int, 0)
  # grid_slope <- c(grid_slope, 0)
  # make the combined grid
  grid_comb <- expand.grid(grid_int, grid_slope)
  grid_comb$p_val <-apply(grid_comb, 1,
              function(x) {
                compute_permute_pval(wide_data, ascm, x[1] + x[2] * (1:post_length), 
                                     post_length, type, q, ns, stat_func)
              })
  ci_int <- c(min(grid_comb[grid_comb$p_val >= alpha, 1]),
              max(grid_comb[grid_comb$p_val >= alpha, 1]))
  ci_slope <- c(min(grid_comb[grid_comb$p_val >= alpha, 2]),
                   max(grid_comb[grid_comb$p_val >= alpha, 2]))
  int_slope_est <- as.numeric(grid_comb[which.max(grid_comb$p_val), 1:2])
  return(list(est_int = int_slope_est[1], ci_int = ci_int,
              est_slope = int_slope_est[2], ci_slope = ci_slope))
}




# Drop unit i from data
# @param wide_data (X, y, trt)
# @param Z Covariates matrix
# @param i Unit to drop
# @noRd
drop_unit_i <- function(wide_data, Z, i) {

        new_wide_data <- list()
        new_wide_data$trt <- wide_data$trt[-i]
        new_wide_data$X <- wide_data$X[-i,, drop = F]
        new_wide_data$y <- wide_data$y[-i,, drop = F]

        X0 <- new_wide_data$X[new_wide_data$trt == 0,, drop = F]
        x1 <- matrix(colMeans(new_wide_data$X[new_wide_data$trt == 1,, drop = F]),
                     ncol=1)
        y0 <- new_wide_data$y[new_wide_data$trt == 0,, drop = F]
        y1 <- colMeans(new_wide_data$y[new_wide_data$trt == 1,, drop = F])

        new_synth_data <- list()
        new_synth_data$Z0 <- t(X0)
        new_synth_data$X0 <- t(X0)
        new_synth_data$Z1 <- x1
        new_synth_data$X1 <- x1
        new_Z <- if(!is.null(Z)) Z[-i, , drop = F] else NULL

        return(list(wide_data = new_wide_data,
                    synth_data = new_synth_data,
                    Z = new_Z))
}


# Estimate standard errors for single ASCM with the jackknife
# Do this for ridge-augmented synth
# @param ascm Fitted augsynth object
#
# @return List that contains:
#          \item{"att"}{Vector of ATT estimates}
#          \item{"se"}{Standard error estimate}
#          \item{"lb"}{Lower bound of 1 - alpha confidence interval}
#          \item{"ub"}{Upper bound of 1 - alpha confidence interval}
#          \item{"alpha"}{Level of confidence interval}
jackknife_se_single <- function(ascm) {

    wide_data <- ascm$data
    synth_data <- ascm$data$synth_data
    n <- nrow(wide_data$X)
    n_c <- dim(synth_data$Z0)[2]
    Z <- wide_data$Z

    t0 <- dim(synth_data$Z0)[1]
    tpost <- ncol(wide_data$y)
    t_final <- dim(synth_data$Y0plot)[1]
    errs <- matrix(0, n_c, t_final - t0)


    # only drop out control units with non-zero weights
    nnz_weights <- numeric(n)
    nnz_weights[wide_data$trt == 0] <- round(ascm$weights, 3) != 0
    # if more than one unit is treated, include them in the jackknife
    if(sum(wide_data$trt) > 1) {
      nnz_weights[wide_data$trt == 1] <- 1
    }

    trt_idxs <- (1:n)[as.logical(nnz_weights)]


    # jackknife estimates
    ests <- vapply(trt_idxs,
                   function(i) {
                       # drop unit i
                       new_data <- drop_unit_i(wide_data, Z, i)
                       # refit
                       new_ascm <- do.call(fit_augsynth_internal,
                                c(list(wide = new_data$wide,
                                       synth_data = new_data$synth_data,
                                       Z = new_data$Z,
                                       progfunc = ascm$progfunc,
                                       scm = ascm$scm,
                                       fixedeff = ascm$fixedeff),
                                  ascm$extra_args))
                       # get ATT estimates
                       est <- predict(new_ascm, att = T)[(t0 + 1):t_final]
                       c(est, mean(est))
                   },
                   numeric(tpost + 1))
    # convert to matrix
    ests <- matrix(ests, nrow = tpost + 1, ncol = length(trt_idxs))
    ## standard errors
    se2 <- apply(ests, 1,
                 function(x) (n - 1) / n * sum((x - mean(x, na.rm = T)) ^ 2))
    se <- sqrt(se2)

    out <- list()
    att <- predict(ascm, att = T)
    out$att <- c(att, mean(att[(t0 + 1):t_final]))

    out$se <- c(rep(NA, t0), se)
    # out$sigma <- NA
    return(out)
}