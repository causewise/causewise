test_that("GeoLiftMarketSelection returns ranked, well-formed markets", {
  set.seed(42)
  d <- read_pretest()
  ms <- suppressMessages(GeoLiftMarketSelection(
    data = d, treatment_periods = 10, N = 2,
    Y_id = "Y", location_id = "location", time_id = "time",
    effect_size = c(0, 0.1, 0.2), lookback_window = 1,
    include_markets = "chicago", exclude_markets = "honolulu",
    cpic = 7.5, alpha = 0.1, fixed_effects = TRUE,
    side_of_test = "two_sided", parallel = FALSE, ProgressBar = FALSE
  ))
  expect_s3_class(ms, "GeoLiftMarketSelection")
  best <- ms$BestMarkets
  expect_gt(nrow(best), 0)
  expect_true(all(grepl("chicago", best$location)))
  expect_false(any(grepl("honolulu", best$location)))
  # ProportionTotal_Y was NA when computed with as.numeric() on a tibble.
  expect_type(best$ProportionTotal_Y, "double")
  expect_false(anyNA(best$ProportionTotal_Y))
  expect_true(all(best$ProportionTotal_Y > 0 & best$ProportionTotal_Y < 1))

  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)
  expect_no_error(plot(ms, market_ID = 1, print_summary = FALSE))
})
