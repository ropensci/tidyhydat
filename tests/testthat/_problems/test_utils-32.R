# Extracted from test_utils.R:32

# test -------------------------------------------------------------------------
skip_on_cran()
skip_on_ci()
base_url_cmc <- "http://collaboration.cmc.ec.gc.ca/cmc/hydrometrics/www/"
expect_snapshot_error(
    tidyhydat:::network_check(base_url_cmc, "64.251.21.73", 8080)
  )
