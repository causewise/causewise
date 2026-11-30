test_that("GeoLift handles multiple treatment locations", {
  # augsynth's treated_table() produced mismatched tibble columns with more
  # than one treated unit under tibble >= 3.0.
  d <- read_test()
  g <- GeoLift(
    Y_id = "Y", data = d, locations = c("chicago", "portland"),
    treatment_start_time = 91, treatment_end_time = 105
  )
  expect_s3_class(g, "GeoLift")
  expect_true(is.finite(g$inference$ATT))
  expect_gte(g$inference$pvalue, 0)
  expect_lte(g$inference$pvalue, 1)
  expect_gt(g$inference$Perc.Lift, 0)
  expect_equal(sum(g$df_weights$weight), 1, tolerance = 1e-6)
  expect_no_error(summary(g))
})

test_that("GeoLift runs with a single treatment location", {
  d <- read_test()
  g <- GeoLift(
    Y_id = "Y", data = d, locations = "chicago",
    treatment_start_time = 91, treatment_end_time = 105
  )
  expect_s3_class(g, "GeoLift")
  expect_true(is.finite(g$inference$ATT))
})

test_that("GeoLift plots build without error", {
  d <- read_test()
  g <- GeoLift(
    Y_id = "Y", data = d, locations = c("chicago", "portland"),
    treatment_start_time = 91, treatment_end_time = 105
  )
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)
  expect_no_error(plot(g, type = "Lift"))
  expect_no_error(plot(g, type = "ATT"))
})
