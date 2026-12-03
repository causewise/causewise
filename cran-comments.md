## Resubmission

This is a resubmission of a new package. Changes since 3.0.0, which did not pass
the automatic pre-tests:

* The GeoLift() example took 7s on r-devel-linux-x86_64-debian-gcc. It now
  analyzes a shorter period; the full analysis is in \donttest{}.

The Windows pre-test also reported "SSL connect error ... Connection was reset"
for the https://causewise.dev URLs. The Debian pre-test reached the same URLs
without problems and they work in a browser, so this looks like a temporary
connection problem.

## About the package

This is a new submission. causewise continues the 'GeoLift' package, which was
developed at Meta by the same author (the maintainer) and distributed on GitHub
under the MIT license. Meta has moved GeoLift to a legacy repository, so its
development continues here under a new name.

The package includes code adapted from the MIT-licensed 'augsynth' package
(https://github.com/ebenmichael/augsynth), which is not on CRAN. The adapted code
is in R/augsynth-*.R, its author is listed in Authors@R as contributor and
copyright holder, and the full copyright notice is in inst/COPYRIGHTS.

## Test environments

* local macOS (aarch64), R 4.6.1
* win-builder (R-devel)
* GitHub Actions: macOS-latest (release), windows-latest (release),
  ubuntu-latest (devel, release, oldrel-1)

## R CMD check results

0 errors | 0 warnings | 1 note

* New submission.
* Possibly misspelled words in DESCRIPTION: Chernozhukov, Wuthrich, Zhu and
  Rothstein are author surnames in the cited references; "geo",
  "Incrementality" and "counterfactuals" are standard terms in the field.

## Notes for reviewers

* Examples that run simulations or refit models are wrapped in \donttest{}
  because each takes longer than 5 seconds; they run successfully with
  --run-donttest.
* Functions with a `parallel` argument default to parallel execution for
  interactive use; all examples, tests and vignettes use `parallel = FALSE`.
* build_cluster() is wrapped in \dontrun{} because it creates a cluster that
  uses all but one of the machine's cores.
