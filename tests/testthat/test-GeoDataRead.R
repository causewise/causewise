test_that("GeoDataRead builds a complete location x time panel", {
  d <- read_pretest()
  expect_s3_class(d, "data.frame")
  expect_true(all(c("location", "time", "Y") %in% names(d)))
  expect_equal(sort(unique(d$time)), 1:90)
  expect_equal(nrow(d), length(unique(d$location)) * 90)
  expect_false(anyNA(d$Y))
})

test_that("GeoDataRead accepts custom column names", {
  # dplyr >= 1.0 broke rename() calls that passed column names as variables.
  data("GeoLift_PreTest", package = "causewise", envir = environment())
  renamed <- GeoLift_PreTest
  names(renamed)[names(renamed) == "date"] <- "fecha"
  names(renamed)[names(renamed) == "location"] <- "ciudad"
  names(renamed)[names(renamed) == "Y"] <- "ventas"
  d <- GeoDataRead(
    data = renamed, date_id = "fecha", location_id = "ciudad",
    Y_id = "ventas", format = "yyyy-mm-dd"
  )
  expect_equal(d, read_pretest())
})
