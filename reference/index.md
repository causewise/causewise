# Package index

## Read and explore data

- [`GeoDataRead()`](https://causewise.dev/reference/GeoDataRead.md)
  **\[stable\]** : Data reading function for GeoLift.
- [`GeoPlot()`](https://causewise.dev/reference/GeoPlot.md)
  **\[stable\]** : Plotting function for Exploratory Analysis.
- [`TrimControls()`](https://causewise.dev/reference/TrimControls.md)
  **\[experimental\]** : Helper to trim controls for shorter run-times
  with minimal loss of precision.
- [`MarketCorrelations()`](https://causewise.dev/reference/MarketCorrelations.md)
  **\[stable\]** : Get within market correlations for all locations.
- [`plotCorrels()`](https://causewise.dev/reference/plotCorrels.md)
  **\[stable\]** : Plotting function for historical correlations between
  the test market's and total markets KPI.

## Design a test (market selection and power)

- [`GeoLiftMarketSelection()`](https://causewise.dev/reference/GeoLiftMarketSelection.md)
  [`print(`*`<GeoLiftMarketSelection>`*`)`](https://causewise.dev/reference/GeoLiftMarketSelection.md)
  [`plot(`*`<GeoLiftMarketSelection>`*`)`](https://causewise.dev/reference/GeoLiftMarketSelection.md)
  **\[stable\]** : GeoLift Market Selection algorithm based on a Power
  Analysis.
- [`GeoLiftPower()`](https://causewise.dev/reference/GeoLiftPower.md)
  [`plot(`*`<GeoLiftPower>`*`)`](https://causewise.dev/reference/GeoLiftPower.md)
  **\[stable\]** : Power Calculation for GeoLift for known test
  locations.
- [`GetWeights()`](https://causewise.dev/reference/GetWeights.md)
  **\[stable\]** : Function to obtain the synthetic control weights.

## Analyze a test

- [`GeoLift()`](https://causewise.dev/reference/GeoLift.md)
  [`print(`*`<GeoLift>`*`)`](https://causewise.dev/reference/GeoLift.md)
  [`summary(`*`<GeoLift>`*`)`](https://causewise.dev/reference/GeoLift.md)
  [`print(`*`<summary.GeoLift>`*`)`](https://causewise.dev/reference/GeoLift.md)
  [`plot(`*`<GeoLift>`*`)`](https://causewise.dev/reference/GeoLift.md)
  **\[stable\]** : GeoLift inference calculation.
- [`cumulative_lift()`](https://causewise.dev/reference/cumulative_lift.md)
  **\[experimental\]** : Calculate cumulative lift
- [`ConfIntervals()`](https://causewise.dev/reference/ConfIntervals.md)
  **\[stable\]** : GeoLift Confidence Intervals

## Multi-cell tests

- [`MultiCellMarketSelection()`](https://causewise.dev/reference/MultiCellMarketSelection.md)
  [`print(`*`<MultiCellMarketSelection>`*`)`](https://causewise.dev/reference/MultiCellMarketSelection.md)
  [`GetMultiCellWeights()`](https://causewise.dev/reference/MultiCellMarketSelection.md)
  [`plot(`*`<MultiCellMarketSelection>`*`)`](https://causewise.dev/reference/MultiCellMarketSelection.md)
  **\[experimental\]** : Multi-Cell Sampling Method.
- [`MultiCellPower()`](https://causewise.dev/reference/MultiCellPower.md)
  [`print(`*`<MultiCellPower>`*`)`](https://causewise.dev/reference/MultiCellPower.md)
  [`plot(`*`<MultiCellPower>`*`)`](https://causewise.dev/reference/MultiCellPower.md)
  **\[experimental\]** : Multi-Cell Power Analysis Method.
- [`MultiCellWinner()`](https://causewise.dev/reference/MultiCellWinner.md)
  [`print(`*`<MultiCellWinner>`*`)`](https://causewise.dev/reference/MultiCellWinner.md)
  **\[experimental\]** : Multi-Cell Winner Declaration Method for Market
  Selection.
- [`GeoLiftMultiCell()`](https://causewise.dev/reference/GeoLiftMultiCell.md)
  [`print(`*`<GeoLiftMultiCell>`*`)`](https://causewise.dev/reference/GeoLiftMultiCell.md)
  [`summary(`*`<GeoLiftMultiCell>`*`)`](https://causewise.dev/reference/GeoLiftMultiCell.md)
  [`plot(`*`<GeoLiftMultiCell>`*`)`](https://causewise.dev/reference/GeoLiftMultiCell.md)
  **\[experimental\]** : GeoLiftMultiCell inference calculation.
- [`GeoLift_Test_MultiCell`](https://causewise.dev/reference/GeoLift_Test_MultiCell.md)
  : GeoLift Multi-Cell Example Data - Test

## Datasets

- [`GeoLift_PreTest`](https://causewise.dev/reference/GeoLift_PreTest.md)
  : GeoLift Example Data - PreTest
- [`GeoLift_Test`](https://causewise.dev/reference/GeoLift_Test.md) :
  GeoLift Example Data - Test
- [`GeoLift_Test_MultiCell`](https://causewise.dev/reference/GeoLift_Test_MultiCell.md)
  : GeoLift Multi-Cell Example Data - Test

## Lower-level and legacy functions

- [`GeoLiftPowerFinder()`](https://causewise.dev/reference/GeoLiftPowerFinder.md)
  **\[superseded\]** : Power calculations for unknown test market
  locations, number of test markets, and test duration.
- [`GeoLiftPower.search()`](https://causewise.dev/reference/GeoLiftPower.search.md)
  **\[superseded\]** : Power calculations for unknown test market
  locations, number of test markets, and test duration.
- [`NumberLocations()`](https://causewise.dev/reference/NumberLocations.md)
  **\[superseded\]** : Power Calculation to determine the number of test
  periods with unknown test locations.
- [`MarketSelection()`](https://causewise.dev/reference/MarketSelection.md)
  **\[stable\]** : Market selection tool.
- [`stochastic_market_selector()`](https://causewise.dev/reference/stochastic_market_selector.md)
  **\[stable\]** : Stochastic Market Selector.
- [`limit_test_markets()`](https://causewise.dev/reference/limit_test_markets.md)
  **\[stable\]** : Limit the amount of test market potential elements.
- [`run_simulations()`](https://causewise.dev/reference/run_simulations.md)
  **\[stable\]** : Run simulations for treatment markets.
- [`pvalueCalc()`](https://causewise.dev/reference/pvalueCalc.md)
  **\[stable\]** : Calculate p-value for GeoLift.
- [`type_of_test()`](https://causewise.dev/reference/type_of_test.md)
  **\[stable\]** : Decides type of statistical function being applied
  for Conformal Inference.
- [`ASCMExecution()`](https://causewise.dev/reference/ASCMExecution.md)
  **\[stable\]** : Augsynth execution.
- [`SplitTreatmentEstimation()`](https://causewise.dev/reference/SplitTreatmentEstimation.md)
  **\[experimental\]** : GeoLift fit for each Treatment location within
  Treatment group.
- [`ReplaceTreatmentSplit()`](https://causewise.dev/reference/ReplaceTreatmentSplit.md)
  **\[experimental\]** : Replace Treatment locations to be able to use
  them for continuous GeoLift studies.
- [`AppendAgg()`](https://causewise.dev/reference/AppendAgg.md)
  **\[stable\]** : Calculate the total and test market's aggregated KPI
  by time and location.
- [`CorrelationCoefficient()`](https://causewise.dev/reference/CorrelationCoefficient.md)
  **\[stable\]** : Calculate correlations between input markets.
- [`fn_treatment()`](https://causewise.dev/reference/fn_treatment.md)
  **\[stable\]** : Auxiliary function to generate the treatment variable
  D.
- [`build_cluster()`](https://causewise.dev/reference/build_cluster.md)
  **\[stable\]** : Build cluster to parallelize operations across nodes
  in machine.
- [`get_date_from_test_periods()`](https://causewise.dev/reference/get_date_from_test_periods.md)
  **\[stable\]** : Link dates to GeoLift time periods.
- [`Lift.plot()`](https://causewise.dev/reference/Lift.plot.md)
  **\[stable\]** : Aggregate Lift plot function for GeoLift.
- [`absolute_value.plot()`](https://causewise.dev/reference/absolute_value.plot.md)
  **\[stable\]** : Daily Incrementality or ATT plot function for GeoLift
  output.
- [`cumulative_value.plot()`](https://causewise.dev/reference/cumulative_value.plot.md)
  **\[experimental\]** : Plot the accumulated lift effect.
