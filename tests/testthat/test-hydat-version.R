# Tests for the hydat_version attribute and the HYDAT version banner.

# A copy of tinyhydat with a distinctive release date lets the tests confirm
# that the attribute reflects the database passed via hydat_path rather than
# whichever database happens to be the default.
altered_test_db <- function() {
  path <- tempfile(fileext = ".sqlite3")
  file.copy(hy_test_db(), path)
  con <- DBI::dbConnect(RSQLite::SQLite(), path)
  DBI::dbExecute(con, "UPDATE VERSION SET Date = '2001-02-03 04:05:06'")
  DBI::dbDisconnect(con)
  path
}

test_that("hy objects carry the release date of the test database", {
  stns <- hy_stations(station_number = "08MF005", hydat_path = hy_test_db())
  expect_equal(
    attr(stns, "hydat_version"),
    as.Date(hy_version(hy_test_db())$Date)
  )
  expect_s3_class(attr(stns, "hydat_version"), "Date")
})

test_that("hydat_version reflects the database actually queried", {
  path <- altered_test_db()

  flows <- hy_daily_flows(station_number = "08MF005", hydat_path = path)
  expect_equal(attr(flows, "hydat_version"), as.Date("2001-02-03"))

  remarks <- hy_stn_remarks(station_number = "08MF005", hydat_path = path)
  expect_equal(attr(remarks, "hydat_version"), as.Date("2001-02-03"))
})

test_that("the banner prints the version of the database actually queried", {
  path <- altered_test_db()
  flows <- hy_daily_flows(station_number = "08MF005", hydat_path = path)

  expect_output(
    print(flows),
    "Queried from version of HYDAT released on 2001-02-03",
    fixed = TRUE
  )
})

test_that("the banner omits the version line when the attribute is absent", {
  flows <- hy_daily_flows(station_number = "08MF005", hydat_path = hy_test_db())
  attr(flows, "hydat_version") <- NULL

  out <- capture.output(print(flows))
  expect_false(any(grepl("Queried from version of HYDAT", out)))
  expect_true(any(grepl("Observations", out)))
})

test_that("hy_daily reads every parameter from the database passed to it", {
  path <- altered_test_db()
  con <- DBI::dbConnect(RSQLite::SQLite(), path)
  DBI::dbExecute(con, "DELETE FROM DLY_LEVELS WHERE STATION_NUMBER = '08MF005'")
  DBI::dbExecute(con, "DELETE FROM SED_DLY_LOADS WHERE STATION_NUMBER = '08MF005'")
  DBI::dbDisconnect(con)

  original <- hy_daily(station_number = "08MF005", hydat_path = hy_test_db())
  expect_true(all(c("Level", "Load") %in% original$Parameter))

  altered <- hy_daily(station_number = "08MF005", hydat_path = path)
  expect_true("Flow" %in% altered$Parameter)
  expect_false(any(c("Level", "Load") %in% altered$Parameter))
  expect_equal(attr(altered, "hydat_version"), as.Date("2001-02-03"))
})

test_that("available objects carry hydat_version when the source is HYDAT", {
  path <- altered_test_db()
  local_mocked_bindings(get_provisional_data = function(...) NULL)

  result <- available_flows(
    station_number = "05AA008",
    hydat_path = path,
    start_date = as.Date("1910-07-01"),
    end_date = as.Date("1910-07-05")
  )

  expect_equal(attr(result, "historical_source"), "HYDAT")
  expect_equal(attr(result, "hydat_version"), as.Date("2001-02-03"))
  expect_output(print(result), "HYDAT version: released on 2001-02-03", fixed = TRUE)
})

test_that("available objects have an NA hydat_version for web service data", {
  ws_data <- dplyr::tibble(
    STATION_NUMBER = "08MF005",
    Date = as.Date("2020-01-01"),
    Parameter = "Flow",
    Value = 1,
    Symbol = NA_character_
  )
  local_mocked_bindings(
    get_final_data = function(...) list(data = ws_data, source = "Web Service"),
    get_provisional_data = function(...) NULL
  )

  result <- available_flows(
    station_number = "08MF005",
    start_date = as.Date("2020-01-01"),
    end_date = as.Date("2020-01-01")
  )

  expect_equal(attr(result, "historical_source"), "Web Service")
  expect_true(is.na(attr(result, "hydat_version")))
  expect_s3_class(attr(result, "hydat_version"), "Date")
  out <- capture.output(print(result))
  expect_false(any(grepl("HYDAT version", out)))
})
