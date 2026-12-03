test_that("daily_mean takes a range of values for yesterday and reduces it to one value per parameter", {
  skip_on_cran()

  date_utc <- as.Date(as.POSIXct(Sys.time(), tz = "UTC"))
  df <- realtime_dd("08MF005")
  df_yesterday <- df[as.Date(df$Date) == date_utc - 1, ]
  expect_equal(nrow(realtime_daily_mean(df_yesterday, na.rm = FALSE)), 2)
})

httptest2::with_mock_dir("fixtures", {
  test_that("daily_mean accepts realtime_ws output, which lacks PROV_TERR_STATE_LOC", {
    ws <- realtime_ws(
      station_number = "08MF005",
      parameters = c(46),
      start_date = as.Date("2025-10-22"),
      end_date = as.Date("2025-10-22")
    )

    daily <- realtime_daily_mean(ws, na.rm = TRUE)

    expect_identical(
      colnames(daily),
      c("STATION_NUMBER", "Date", "Parameter", "Value")
    )
    expect_equal(nrow(daily), dplyr::n_distinct(as.Date(ws$Date), ws$Parameter))
    expect_equal(
      daily$Value[daily$Date == as.Date("2025-10-22")],
      mean(ws$Value[as.Date(ws$Date) == as.Date("2025-10-22")], na.rm = TRUE)
    )
  })
})
