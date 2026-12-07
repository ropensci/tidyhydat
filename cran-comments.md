# tidyhydat 1.0.2
=========================

There were zero WARNINGS and zero ERRORS.

- new vignette, "Reproducible and auditable analyses with tidyhydat", explaining why results change between HYDAT releases and as provisional data is revised, how to record the HYDAT release and query time behind an analysis, and how to keep the data when exact reproduction matters
- the message printed when `available_flows()` and `available_levels()` fall back to the web service now reports why the HYDAT query failed. It previously said "HYDAT unavailable" even when HYDAT was present but held no data for the request
- `hy_*` outputs now carry a `hydat_version` attribute holding the release date of the HYDAT database that was queried, and `available_flows()` / `available_levels()` carry it alongside `query_time` (`NA` when the final data came from the web service). The print banner now reads the version from this attribute, fixing a bug where it reported the default database's version even when another database was passed via `hydat_path`
- fixed a bug in `hy_daily()` where levels and sediment data were read from the default HYDAT rather than the database passed via `hydat_path`
- `realtime_daily_mean()` now accepts `realtime_ws()` output, which has no `PROV_TERR_STATE_LOC` column

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.5.2 (via R CMD check --as-cran)
* linux (ubuntu-latest on GitHub), R-* (any version) (rhub)
* m1-san (macos-15 on GitHub, ASAN + UBSAN), R-* (any version) (rhub)
* macos-arm64 (macos-latest on GitHub), R-* (any version) (rhub)
* windows (windows-latest on GitHub), R-* (any version) (rhub)

## revdepcheck results

We checked 3 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package.

 * We saw 0 new problems
 * We failed to check 0 packages


tidyhydat 1.0.1
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- fixed a bug in `available_flows()` and `available_levels()` where a station with complete final coverage suppressed provisional data for every other station in the request; provisional coverage is now determined per station
- wrapped literal CSV strings passed to `readr::read_csv()` in `I()` in the datamart realtime functions, silencing the readr 2.2.0 deprecation warning
- `realtime_ws()` now accepts bare `YYYY-MM-DD` character strings for `start_date` and `end_date`, consistent with the `hy_*` functions, rather than requiring a `Date` object or a full datetime string (#242)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.5.2 (via R CMD check --as-cran)
* linux (ubuntu-latest on GitHub), R-* (any version) (rhub)
* m1-san (macos-15 on GitHub, ASAN + UBSAN), R-* (any version) (rhub)
* macos-arm64 (macos-latest on GitHub), R-* (any version) (rhub)
* windows (windows-latest on GitHub), R-* (any version) (rhub)

## revdepcheck results

We checked 3 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package.

 * We saw 0 new problems
 * We failed to check 0 packages

tidyhydat 1.0.0
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- `hy_daily_flows()` and `hy_daily_levels()` now support `hydat_path = FALSE` to access historical web service data without downloading HYDAT
- new `available_flows()` and `available_levels()` functions combine validated historical data with provisional real-time data
- web service outputs now have custom classes with print methods (#212)
- plot methods add padding around the start and end of records for better visualization
- httptest2 used for mocking web service tests (#212)
- update copyright and license information (#236)


## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.5.2 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* ubuntu-devel, r: 'release' (rhub)
* linux, r: 'devel' (rhub)
* macos-arm64, r: 'devel' (rhub)
* windows, r: 'devel' (rhub)

tidyhydat 0.7.2
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- fixed a bug where `param_id` internal data wasnt' being accessed correctly (#224)
- changed based datamart url (#228)
- fail more gracefully and informatively when urls behind `realtime_*` functions are down or changed. (#229)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.3.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* ubuntu-devel, r: 'release' (rhub)
* linux, r: 'devel' (rhub)
* macos-arm64, r: 'devel' (rhub)
* windows, r: 'devel' (rhub)
  
## revdepcheck results

We checked 3 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package.

 * We saw 0 new problems

tidyhydat 0.7.1
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- add columns added by a webservice update (#213)
- fix some partial matching in `realtime_add_local_datetime` internals
- re-format all code with the lovely air tool

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.3.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* ubuntu-devel, r: 'release' (rhub)
* linux, r: 'devel' (rhub)
* macos-arm64, r: 'devel' (rhub)
* windows, r: 'devel' (rhub)
  
## revdepcheck results

We checked 3 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package.

 * We saw 0 new problems
 * We failed to check 0 packages

tidyhydat 0.7.0
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- bump minimum R version to 4.2.0
- dropped httr in favour of httr2
- fix bug where `download_hydat()` fails if `tempdir()` is on a different device than `hydat_path` (@mpdavison, #192)
- fix bug where `download_hydat()` wasn't checking alternative paths for success (@Travis-Simmons)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.3.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub
## revdepcheck results

We checked 3 reverse dependencies, comparing R CMD check results across CRAN and dev versions of this package.

 * We saw 0 new problems
 * We failed to check 0 packages

tidyhydat 0.6.1
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- Add `...` to print methods so you can pass arguments all the way down. 
- Add workaround for vroom#519 bug that prevents `realtime_*` functions from working
- `realtime_ws` now returns the `Approval/Approbation` column as a character vector rather than a integer. ECCC is now putting non-integers in that column so this is a less strict formatting solution. 

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.3.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.6.0
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- Add capability to access ECCC webservice. The return of `realtime_ws`!

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.2.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.5.9
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- drop `.data` pronoun throughout
- fixed failing CRAN test

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.2.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.5.8
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- fix bug where hydat folder was not being created

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.2.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub

tidyhydat 0.5.7
=========================

There were zero WARNINGS and zero ERRORS.

## NEWS
- new `hy_remote` function which looks to see what version is available from ECCC (#183)
- Improved logic to download HYDAT even if there is some clutter present (@gdelaplante #180)
- Updated to work with coming changes to dbplyr (#179)
- Use testthat 3rd edition and update a bunch of tests
- Make tinyhydat even tinier to remove R CMD check note


## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.2.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.5.6
=========================

There were zero WARNINGS and zero ERRORS.

There was one NOTE: 'Note: found 122 marked UTF-8 strings'. These strings are necessary for testing as the data source that this package accesses includes data with UTF-8 strings (french language accents)

## NEWS
- fixed CRAN document issue
- fixed bug created by HYDAT database name (#175)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local macOS, R 4.2.1 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub

tidyhydat 0.5.5
=========================

There were zero WARNINGS and zero ERRORS.

There was one NOTE: 'Note: found 122 marked UTF-8 strings'. These strings are necessary for testing as the data source that this package accesses includes data with UTF-8 strings (french language accents)

## NEWS
- `download_hydat()` now has an `ask` parameter that can be used to bypass the keypress confirmation when downloading the HYDAT database (@rchlumsk, #165). 
- Change maintainer email. 
- Precompile vignettes for CRAN
- Minor tweaks to vignettes

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 4.1.2 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub

tidyhydat 0.5.4
=========================
- When add a local timezone column, use the most common timezone in the data rather than the first one. This just seems more likely to be useful to users
- Add more documentation to `realtime_add_local_datetime` to make how timezones are dealt with clearer (#157)
- Expose the query time for realtime functions as an attribute (#160)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 4.1.0 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.5.3
=========================
## NEWS
- Allow pkg to loaded without internet and rather just issue an message when it is not. (#149)
- Added `add = TRUE` to all `on.exit` call so add not to overwrite previous call (#151)
- Remove redundant and ill-advised  `closeAllConnections` (#153)
- Update internal data
- Convert most of the docs to markdown (#121)

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 4.0.5 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub



tidyhydat 0.5.2
=========================
## NEWS
- add internal function `hy_check` to verify that HYDAT contains all the right tables and that those tables contain data. 

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 4.0.3 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub



tidyhydat 0.5.1
=========================
## Re-submission note
- Fix all non-secure or broken links

## NEWS
- Replace `class(x) ==` with `inherits`
- Fix bug and added corresponding tests where a request for multiple stations to `realtime_dd` would fail if any data was missing
- Update internal data

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 4.0.2 (via R CMD check --as-cran)
* ubuntu-20.04, r: 'release' (github actions)
* ubuntu-20.04, r: 'devel' (github actions)
* macOS,        r: 'release' (github actions)
* windows,      r: 'release' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub


tidyhydat 0.5.0
=========================
## Re-submission note
* Vignette linked changed to canonical form. 
* GitHub actions badge link now points only to GitHub repo.
* `CONTRIBUTING.md` and `CODE_OF_CONDUCT.md` now link directly to GitHub repo.
* CRAN checks link changed to `CRAN.R-project.org` link
* Add title to README and fixed bug in realtime `plot` method and reduce size of README as per Uwe comments

## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 3.6.1 (via R CMD check --as-cran)
* ubuntu, R 3.6.1 (travis-ci) (release)
* ubuntu, (travis-ci) (devel)
* ubuntu-16.04, r: '3.3' (github actions)
* ubuntu-16.04, r: '3.4' (github actions)
* ubuntu-16.04, r: '3.5' (github actions)
* ubuntu-16.04, r: '3.6' (github actions)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub
* macOS 10.11 El Capitan, R-release (experimental) - r-hub


tidhydat 0.4.0
=========================
## Test environments
* win-builder (via `devtools::check_win_devel()` and `devtools::check_win_release()`)
* local Windows 10, R 3.5.3 (via R CMD check --as-cran)
* ubuntu, R 3.5.3 (travis-ci) (release)
* ubuntu, R 3.5.3 (travis-ci) (devel)
* Fedora Linux, R-devel, clang, gfortran - r-hub
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub
* macOS 10.11 El Capitan, R-release (experimental) - r-hub


tidyhydat 0.3.5
=========================
### IMPROVEMENTS
* New function: `realtime_add_local_datetime()` adds a local datetime column to `realtime_dd()` tibble (#64)
* New function: `pull_station_number()` wraps `pull(STATION_NUMBER)` for convenience

### MINOR BREAKING CHANGES
* In effort to standardize, the case of column names for some rarely used function outputs were changed to reflect more commonly used function outputs. This may impact some workflows where columns are referenced by names (#99).   

### BUG FIXES
* Functions that have a `start_date` and `end_date` actually work with said argument (#98)
* `hy_annual_instant_peaks()` now parses the date correctly into UTC and includes a datetime and time zone column.  (#64)
* `hy_stn_data_range()` now returns actual `NA`'s rather than string NA's (#97)

### MINOR IMPROVEMENT
* `download_hydat()` now returns an informative error if the download fails due to proxy-related connection issues (@rywhale, #101). 

## Test environments
* win-builder (via `devtools::build_win()`)
* local Windows 10, R 3.4.3 (via R CMD check --as-cran)
* ubuntu, R 3.4.3 (travis-ci) (release)
* Debian Linux, R-release, GCC (debian-gcc-release) - r-hub
* Windows Server 2008 R2 SP1, R-devel, 32/64 bit - r-hub
* macOS 10.11 El Capitan, R-release (experimental) - r-hub
* macOS 10.9 Mavericks, R-oldrel (experimental) (macos-mavericks-oldrel) - r-hub
 
## R CMD check results

* No warnings
* No notes
* No errors



## Downstream dependencies

There are currently no downstream dependencies.
