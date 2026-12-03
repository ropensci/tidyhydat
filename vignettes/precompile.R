# Copyright 2019 Province of British Columbia
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and limitations under the License.

# Precompile vignettes

# Vignettes rendered against an outdated HYDAT will publish stale output, so the
# local release is compared with the one ECCC currently serves. The check only
# warns, because building offline or against a deliberately pinned release is
# legitimate, and it stays silent when the remote cannot be reached.
check_hydat_current <- function() {
  local_version <- as.Date(tidyhydat::hy_version()$Date)
  remote_version <- tryCatch(
    as.Date(tidyhydat::hy_remote(), format = "%Y%m%d"),
    error = function(e) NULL
  )

  if (!is.null(remote_version) && local_version < remote_version) {
    warning(
      "Local HYDAT was released on ", local_version,
      " but ECCC now serves the release from ", remote_version,
      ". Run download_hydat() to precompile against current data.",
      call. = FALSE
    )
  }

  invisible(NULL)
}

precompile <- function(vignette_to_run = NULL) {
  check_hydat_current()

  orig_files <- file.path(list.files(
    path = "vignettes/",
    pattern = "*\\.Rmd\\.orig",
    full.names = TRUE
  ))

  if (!is.null(vignette_to_run)) {
    orig_files <- orig_files[basename(orig_files) %in% vignette_to_run]

    if (rlang::is_empty(orig_files)) stop("Not a vignette!")
  }

  # Convert *.orig to *.Rmd -------------------------------------------------
  purrr::walk(orig_files, ~ knitr::knit(.x, tools::file_path_sans_ext(.x)))

  # Move .png files into correct directory so they render -------------------
  images <- file.path(list.files(".", pattern = 'vignette-fig.*\\.png$'))
  success <- file.copy(
    from = images,
    to = file.path("vignettes", images),
    overwrite = TRUE
  )

  # Clean up if successful --------------------------------------------------
  if (!all(success)) {
    stop("Image files were not successfully transferred to vignettes directory")
  } else {
    unlink(images)
  }
}
