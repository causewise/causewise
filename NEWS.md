# causewise 3.0.0

GeoLift is now causewise. This release continues GeoLift under a new name,
maintained by its original author. Replace `library(GeoLift)` with
`library(causewise)`; function names, arguments, and datasets are unchanged.

* Renamed the package from GeoLift to causewise.
* Fixed "Tibble columns must have compatible sizes" errors in GeoLift() and
  plot() for tests with more than one treatment location (works around an
  augsynth bug exposed by tibble >= 3.0).
* Fixed dplyr::rename() calls that broke with dplyr >= 1.0 when column names
  were passed as variables.
* Fixed ProportionTotal_Y being computed from a tibble with as.numeric().
* Added .groups to dplyr::summarize() calls and replaced mutate(col = NULL).
* License metadata now matches the MIT license file (DESCRIPTION previously
  said GPL).
* augsynth's augmented synthetic control code (single treatment time) is now
  part of causewise (R/augsynth-*.R, MIT license, credited in DESCRIPTION and
  inst/COPYRIGHTS). causewise no longer depends on the GitHub-only augsynth
  package, no longer patches it at load time, and can coexist with it in the
  same session. Results match augsynth commit 7e70072 exactly; they differ from
  older augsynth builds only at the 1e-6 level because of augsynth's own solver
  update, which also fixes `model = "GSYN"` with gsynth >= 1.3.
* R CMD check now passes with no errors, warnings, or notes.
* Fixed plot() of GeoLiftMarketSelection failing with "Two versions of
  estimated impacts do not correspond" for 2+ treated locations (legacy #226;
  fixed by the updated augsynth code).
* GeoLiftMarketSelection() now works when include_markets has as many markets
  as N, or when no correlation-based group contains all of them (legacy #206).
* GeoLiftMarketSelection() stops with one clear message when no markets meet
  the budget or holdout criteria, instead of a follow-up subsetting error
  (legacy #191).
* Fixed plot() with frequency = "weekly" and post_treatment_periods > 0
  (legacy #225).
* model = "best" (legacy #231): candidates that fail to fit are now skipped
  with a warning instead of silently scoring 1; the selection reports each
  candidate's Scaled L2 Imbalance; GetWeights() now supports "best"; power and
  market selection functions reject unsupported models with a clear error;
  documentation corrected. GSYN fits again with gsynth >= 1.3.
* Every exported function now has a runnable example, and a short "Get
  started" vignette replaces the long walkthroughs in the package; the full
  walkthroughs, multi-cell guide, and Commuting Zones guide are articles on
  https://causewise.dev.
* Fixed GeoLiftPower.search(), GeoLiftPowerFinder() and other callers of
  run_simulations() and pvalueCalc() failing with "promise already under
  evaluation" when inference settings were not passed explicitly.
* Fixed ReplaceTreatmentSplit() failing when the data has no treatment column.
* Replaced the CHANGELOG with NEWS.md.
* Lighter installation: gsynth, MarketMatching and panelView are now optional
  (Suggests) and only needed for model = "GSYN", market selection with
  dtw > 0, and plot(type = "TreatmentSchedule"); causewise explains how to
  install them when needed. directlabels and knitr are no longer required.
  This cuts the dependency tree from 89 to 45 packages (compiled packages from
  42 to 21), removing CausalImpact, bsts, Boom, fixest and fect, which caused
  most installation failures (legacy #188, #156, #46).
* Plot cleanup: replaced deprecated ggplot2 `size` with `linewidth`; GeoPlot
  labels no longer need directlabels and are spaced to avoid overlaps;
  confidence bands are drawn only where they exist (no more "Removed rows"
  warnings); the smoothed power curve is skipped when there are fewer than 6
  effect sizes, where LOESS is unstable. Plots now produce no warnings.
* Power and market selection simulations are now reproducible: set.seed()
  before the call gives identical results whether it runs in parallel or not
  and regardless of the number of workers. Because each simulation now has its
  own seed, simulated p-values differ from earlier versions for the same seed.

# GeoLift 2.7.5 (2026-01-09)

* Remove inputs for importing tidyr and augusth libraries through `eval` command, which created vulnerability

# GeoLift 2.7.3 (2023-08-02)

* Fix issue with Cumulative value plot Confidence Interval calculations.

# GeoLift 2.7.2 (2023-07-19)

* Move CommutingZones to Suggests dependency and add usage guide.

# GeoLift 2.7.1 (2023-07-07)

* Included knitr in imports.R and explicitly declared methods being used.

# GeoLift 2.7.0 (2023-07-01)

* Included the CommutingZones package to cluster locations in GeoDataRead.

# GeoLift 2.6.06 (2023-05-19)

* Explicitly called the functions we are using from other packages.
* Removed magrittr, ggrepel, parallel and graphics from imports.R

# GeoLift 2.6.05 (2023-05-16)

* Added GetMultiCellWeights() to obtain the synthetic control weights of Multi Cell tests.

# GeoLift 2.6.04 (2023-04-24)

* Added additional capabilies in the execution of inference through Conformal Inference, providing the option to customize the 
method (block permutation or iid) and number of resamples (if iid).

# GeoLift 2.6.03 (2023-04-10)

* Updated installation instructions.

# GeoLift 2.6.02 (2023-04-10)

* Updated documentation to hold S3 methods.

# GeoLift 2.6.01 (2023-01-11)

* Fix issue with Lift plot pointwise Confidence Interval calculations.

# GeoLift 2.6 (2022-11-08)

* Refactored for loops in run_simulations to adapt to foreach structure.
* Cut down time in GeoLiftPower by 3.5x.

# GeoLift 2.5.21 (2022-09-16)

* Added treatment schedule to returning objects from ASCMExecution.
* Fixed TreatmentSchedule plot.

# GeoLift 2.5.2 (2022-09-16)

* Refactored GeoLift method into AugsynthExecution to be reused in other functions.

# GeoLift 2.5.1 (2022-09-16)

* Added functions to address data replacement in treatment period for continuous GeoLifts.

# GeoLift 2.5.0 (2022-07-19)

* Added a Conformal Inference procedure to calculate the Confidence Interval of the Aggregate Lift.
* Added Multi-cell capabilities for GeoLift.

# GeoLift 2.4.32 (2022-06-10)

* Added post-treatment analysis capabilities to the GeoLift plot (Lift.plot through the
"post_treatment_periods" parameter.
* Added post-treatment and Region of Practical Equivalence (ROPE) analyses to the ATT plot
(absolute_value.plot).
* Fixed issue with TreatmentSchedule plot.

# GeoLift 2.4.31 (2022-05-09)

* When model = "best", we were running one more time augsynth after the best model was chosen.
If we keep all runs in a list and chose the best one best on the l2 scaled criteria,
then we could just call the previous run.
* Simplified and built a loop for the best runs.
* Split GeoLift into two and added print.GeoLift to get the output if the user wants it.

# GeoLift 2.4.30 (2022-05-09)

* Added get_market_correlation function using the cor function to get within market correlations faster when dtw=0.
* Removed unnecessary MarketCorrelations function.

# GeoLift 2.4.23 (2022-04-28)

* Changed how type of test is displayed from 'TOTAL', 'POSITIVE', 'NEGATIVE' to 'TWO-SIDED LIFT TEST', 'ONE-SIDED POSITIVE LIFT TEST', 'ONE-SIDED NEGATIVE LIFT TEST'
* Changed order of geographies outputted in the synthetic control equation fom alphabetical order to importance by weights
* Simplified summary function by reducing lines of coded needed to handle pasting the confidence interval.

# GeoLift 2.4.22 (2022-04-21)

* Avoided duplicated treatment combination of locations with deterministic setups.
* Added locations as a tie-breaker for ranks in GeoLiftMarketSelection().

# GeoLift 2.4.21 (2022-04-19)

* Added alpha param within the body of GeoLiftMarketSelection.

# GeoLift 2.4.2 (2022-04-11)

* Addressed issues in parallel = FALSE with run_simulations.

# GeoLift 2.4.1 (2022-04-11)

* Removed old check of negative and positive effects (which we can support now).
* Changed N condition given length(include_markets) > 0.

# GeoLift 2.4.0 (2022-04-08)

* Updated .gitignore.
* Removed large website files (reduced by 250MB).
* Updated Rmd vignette to allow for devtools::check() w/ vignettes.
* Removed parallel computation from MarketSelection to fix parallel issues on Windows systems.

# GeoLift 2.3.8 (2022-03-31)

* Remove warning from plot(GeoLiftPower) due to geom_smooth & ylim interaction.
* Remove warning that comes from if condition in limit_test_market.
* Update weights in results object being displayed from GeoLift, kept the augsynth obj, moved df to df_weights.

# GeoLift 2.3.7 (2022-03-22)

* Adapted output of stochastic_market_selection to be always the same, regardless of the size of N.
* moved exclude_locations param to `MarketSelection` function.

# GeoLift 2.3.6 (2022-03-21)

* Added stop when no combinations that fit criteria are obtained in GeoLiftMarketSelection.
* Skipped iterations when power dataframe returns zero rows.

# GeoLift 2.3.5 (2022-03-14)

* Made plot.GeoLiftMarketSelection use plot.GeoLiftPower.
* Aligned nomenclature of all columns across GeoLiftPower & GeoLiftMarketSelection.
* Added side_of_test to plot.GeoLiftMarketSelection to align simulated with test confidence.

# GeoLift 2.3.4 (2022-03-14)

* Simplified GeoLiftPowerFinder, GeoLiftPower.search, GeoLiftPower & GeoLiftMarketSelection, unifying the simulation operations under the same method: run_simulations.

# GeoLift 2.3.3 (2022-03-14)

* Adapted GeoLiftPower & GeoLiftPower.search to use `lookback_window` hyperparameter replacing `horizon`, which is much less confusing.

# GeoLift 2.3.2 (2022-03-14)

* Enabled GeoLiftMarketSelection to go through positive and negative effects, at the same time.

# GeoLift 2.3.1 (2022-03-14)

* Simplified code for plot.GeoLiftPower.
* Added hyperparameter to show MDE values.
* Added optional smoothed curve for power.

# GeoLift 2.3.0 (2022-02-24)

* Simplified Power Analysis through a single function: GeoLiftMarketSelection().
* To aid in MMM calibrations we included the ability to calculate correlations between test markets and the aggregate of all locations.
* Added investment to the GeoLiftPower output object.
* Revamped the GeoLiftPowerPlot and added legends to the plot.
* Updated the NumberLocations() plot.
* Fixed issues with GeoLift() caused when the input of the locations parameter had special characters.
* Fixed issue with the range of the x axis of GeoPlot() to avoid receiving the warning message: Removed 1 rows containing missing values (geom_vline).
* NumberLocations(), GeoLiftPowerFinder(), and GeoLiftPower.search() are now superseeded by GeoLiftMarketSelection(). We recommend the latter for all power analyses.
* New function GetWeights() returns a dataframe with the weights of the synthetic control model for a given test set-up.
* Added a new plotting function: plotCorrels() to analyze similarities between test and control regions.

# GeoLift 2.2.2 (2021-02-04)

* Changed pkg structure.

# GeoLift 2.2.1 (2021-12-30)

* Limiting potential test markets to half the amount of available test markets.

# GeoLift 2.2.0 (2021-12-15)

* Included lift detected in zero into ranking function for GeoLiftPowerFinder.

# GeoLift 2.1.10 (2021-12-03)

* Updated documentation files to match new repository
* Changed devtools for remotes as recommended install method

# GeoLift 2.1.9 (2021-11-17)

* Row names from weight matrix were location names. Now they are another column within the matrix.

# GeoLift 2.1.8 (2021-11-05)

* Fixed budget filter for inverse/negative Lift in GeoLiftMarketSelection().
* Changed the logic of small pre-treatment warnings in all power calcs. We now recommend having 4x pre-treatment to treatment periods.
* Added the keep_unix_time parameter to GeoDataRead() to keep dates in the data.frame.

# GeoLift 2.1.7 (2021-10-29)

* Created the cumulative effect plot in line with our branding guidelines.

# GeoLift 2.1.6 (2021-10-29)

* Enhanced the Lift Plot to agree with our branding guidelines.

# GeoLift 2.1.5 (2021-10-29)

* Enhanced the ATT Plot to be in agreeable with our branding guidelines.  Added incrementality plot as well.

# GeoLift 2.1.4 (2021-10-22)

* Adding the GeoLiftMarketSelection() function which provides an option to perform all power calculations in a single step.

# GeoLift 2.1.3 (2021-10-18)

* Allows to run one sided and two sided tests in power calculations, by specifying the parameter `side_of_test` in GeoLiftPower, GeoLiftPowerFinder.

# GeoLift 2.1.2 (2021-10-03)

* Makes parallelization errors more verbose, by using the `.errorhandling='stop'` option instead of `.errorhandling='remove'` within the `foreach` method.

# GeoLift 2.1.1 (2021-10-01)

* Allows to import packages that are not installed on all nodes being used by parallelization, using the `import_augsynth_from` method.
