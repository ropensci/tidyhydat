test_that("hy_monthly_flows accepts single and multiple province arguments", {
  stns <- "08MF005"
  expect_identical(
    unique(
      hy_monthly_flows(
        station_number = stns,
        hydat_path = hy_test_db()
      )$STATION_NUMBER
    ),
    stns
  )
  expect_identical(
    length(unique(
      hy_monthly_flows(
        station_number = c("08MF005", "05AA008"),
        hydat_path = hy_test_db()
      )$STATION_NUMBER
    )),
    length(c("08NM083", "08NE102"))
  )
})


test_that("hy_monthly_flows accepts single and multiple province arguments", {
  expect_true(
    nrow(
      hy_monthly_flows(
        prov_terr_state_loc = "BC",
        hydat_path = hy_test_db()
      )
    ) >=
      1
  )
  expect_true(
    nrow(
      hy_monthly_flows(
        prov_terr_state_loc = c("BC", "YT"),
        hydat_path = hy_test_db()
      )
    ) >=
      1
  )
})

test_that("hy_monthly_flows produces an error when a province is not specified correctly", {
  expect_error(hy_monthly_flows(
    prov_terr_state_loc = "BCD",
    hydat_path = hy_test_db()
  ))
  expect_error(hy_monthly_flows(
    prov_terr_state_loc = c("AB", "BCD"),
    hydat_path = hy_test_db()
  ))
})


test_that("hy_monthly_flows respects Date specification", {
  date_vector <- c("1912-03-01", "1912-05-01")
  temp_df <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db(),
    start_date = date_vector[1],
    end_date = date_vector[2]
  )
  month_dates <- as.Date(paste0(temp_df$Year, "-", temp_df$Month, "-01"))
  expect_true(min(month_dates) >= as.Date("1912-03-01"))
  expect_true(max(month_dates) <= as.Date("1912-05-01"))
  expect_setequal(unique(temp_df$Sum_stat), c("MAX", "MEAN", "MIN", "TOTAL"))
})

test_that("functions that accept a date argument return data when specifying only the start date or end date", {
  date_string <- "1961-01-01"

  open_date_start <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db(),
    start_date = date_string
  )
  start_month_dates <- as.Date(
    paste0(open_date_start$Year, "-", open_date_start$Month, "-01")
  )
  expect_true(min(start_month_dates) >= as.Date(date_string))
  expect_setequal(
    unique(open_date_start$Sum_stat),
    c("MAX", "MEAN", "MIN", "TOTAL")
  )

  open_date_end <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db(),
    end_date = date_string
  )
  end_month_dates <- as.Date(
    paste0(open_date_end$Year, "-", open_date_end$Month, "-01")
  )
  expect_true(max(end_month_dates) <= as.Date(date_string))
  expect_setequal(
    unique(open_date_end$Sum_stat),
    c("MAX", "MEAN", "MIN", "TOTAL")
  )
})

test_that("hy_monthly_flows retains MEAN and TOTAL when start_date and end_date are specified", {
  all_flows <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db()
  )

  q_year <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db(),
    start_date = "2000-01-01",
    end_date = "2000-12-31"
  )
  expect_identical(q_year, dplyr::filter(all_flows, Year == 2000))

  q_cross_year <- hy_monthly_flows(
    station_number = "08MF005",
    hydat_path = hy_test_db(),
    start_date = "1999-11-15",
    end_date = "2000-02-10"
  )
  expect_identical(
    q_cross_year,
    dplyr::filter(
      all_flows,
      (Year == 1999 & Month >= 11) | (Year == 2000 & Month <= 2)
    )
  )
})

test_that("When hy_monthly_flows is ALL there is an error", {
  expect_error(hy_monthly_flows(station_number = "ALL"))
})
