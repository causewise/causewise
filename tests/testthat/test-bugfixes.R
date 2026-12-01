# Regression tests for issues reported on facebookincubator/GeoLift-Legacy.

test_that("#206: include_markets with as many markets as N", {
  d <- read_pretest()
  ms <- suppressMessages(GeoLiftMarketSelection(
    data = d, treatment_periods = 10, N = 2,
    Y_id = "Y", location_id = "location", time_id = "time",
    effect_size = c(0, 0.1, 0.2), lookback_window = 1,
    include_markets = c("chicago", "honolulu"), cpic = 7.5, alpha = 0.1,
    parallel = FALSE, ProgressBar = FALSE
  ))
  expect_true(all(ms$BestMarkets$location == "chicago, honolulu"))
})

test_that("#191: no feasible markets gives one clear error", {
  d <- read_pretest()
  expect_error(
    suppressMessages(GeoLiftMarketSelection(
      data = d, treatment_periods = 10, N = 2,
      Y_id = "Y", location_id = "location", time_id = "time",
      effect_size = c(0, 0.1), lookback_window = 1,
      include_markets = "chicago", cpic = 7.5, budget = 1, alpha = 0.1,
      parallel = FALSE, ProgressBar = FALSE
    )),
    "No markets meet the criteria"
  )
})

test_that("#225: weekly dates have one entry per period with post-treatment periods", {
  g <- list(TreatmentStart = 91, TreatmentEnd = 105)
  for (freq in c("daily", "weekly")) {
    dates <- get_date_from_test_periods(g, "2021-04-15",
      post_treatment_periods = 2, frequency = freq
    )
    expect_length(dates$date_vector, 105)
    step <- if (freq == "daily") 1 else 7
    expect_equal(max(dates$date_vector), as.Date("2021-04-15") + 2 * step)
  }
})

test_that("#231: model = 'best' works in GetWeights and reports failures", {
  d <- read_pretest()
  w <- suppressMessages(GetWeights(
    Y_id = "Y", location_id = "location", time_id = "time", data = d,
    locations = c("chicago", "portland"), pretreatment_end_time = 90,
    model = "best"
  ))
  expect_equal(sum(w$weight), 1, tolerance = 1e-6)

  expect_error(check_simulation_model("best"), "only available in GeoLift")
  expect_silent(check_simulation_model("Ridge"))
})

test_that("Simulations are reproducible with set.seed()", {
  d <- read_pretest()
  run <- function() {
    set.seed(123)
    suppressMessages(GeoLiftMarketSelection(
      data = d, treatment_periods = 10, N = 2,
      Y_id = "Y", location_id = "location", time_id = "time",
      effect_size = c(0, 0.1), lookback_window = 2,
      include_markets = "chicago", cpic = 7.5, alpha = 0.1,
      parallel = FALSE, ProgressBar = FALSE
    ))$PowerCurves
  }
  expect_identical(run(), run())
})

test_that("with_task_seed restores the session's RNG state", {
  set.seed(1)
  expected <- runif(1)
  set.seed(1)
  with_task_seed(99, runif(5))
  expect_identical(runif(1), expected)
})

test_that("Optional packages give a clear installation message", {
  expect_error(
    check_suggested("notarealpackage123", "This feature"),
    'install.packages\\("notarealpackage123"\\)'
  )
  expect_true(check_suggested("stats", "Anything"))
})

test_that("GeoPlot labels are spread apart and plotting raises no warnings", {
  y <- c(10, 10.1, 10.2, 50)
  spread <- spread_labels(y, min_gap = 1)
  expect_true(all(diff(sort(spread)) >= 1 - 1e-9))
  expect_equal(mean(spread), mean(y))
  expect_identical(order(spread), order(y))

  d <- read_test()
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)
  expect_no_warning(GeoPlot(d, Y_id = "Y", time_id = "time", location_id = "location", treatment_start = 91))
})

test_that("ReplaceTreatmentSplit works when the data has no treatment column", {
  d <- read_test()
  out <- suppressMessages(ReplaceTreatmentSplit(
    treatment_locations = c("chicago", "portland"), data = d,
    treatment_start_time = 91, treatment_end_time = 105, model = "none"
  ))
  expect_equal(nrow(out$data), nrow(d))
  expect_false("D" %in% names(out$data))
})

test_that("Power search functions run with their default inference settings", {
  d <- read_pretest()
  set.seed(1)
  expect_no_error(suppressMessages(GeoLiftPower.search(
    d, treatment_periods = 10, N = 2, top_results = 2, parallel = FALSE
  )))
})
