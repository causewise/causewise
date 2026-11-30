read_pretest <- function() {
  data("GeoLift_PreTest", package = "causewise", envir = environment())
  GeoDataRead(
    data = GeoLift_PreTest, date_id = "date", location_id = "location",
    Y_id = "Y", format = "yyyy-mm-dd"
  )
}

read_test <- function() {
  data("GeoLift_Test", package = "causewise", envir = environment())
  GeoDataRead(
    data = GeoLift_Test, date_id = "date", location_id = "location",
    Y_id = "Y", format = "yyyy-mm-dd"
  )
}
