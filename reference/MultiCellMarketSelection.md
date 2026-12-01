# Multi-Cell Sampling Method.

**\[experimental\]**

`MultiCellMarketSelection` performs a Power-Analysis driven Market
Selection for a Multi-Cell GeoLift test using a specified sampling
methodology to split the data set into k similar partitions.

**\[experimental\]**

`GetMultiCellWeights` returns the synthetic control weights as a data
frame for a given test set-up.

## Usage

``` r
MultiCellMarketSelection(
  data,
  k = 2,
  sampling_method = "systematic",
  top_choices = 10,
  N = c(),
  X = c(),
  Y_id = "Y",
  location_id = "location",
  time_id = "time",
  effect_size = seq(-0.5, 0.5, 0.05),
  treatment_periods,
  lookback_window = 1,
  cpic = 1,
  alpha = 0.1,
  normalize = FALSE,
  model = "none",
  fixed_effects = TRUE,
  dtw = 0,
  Correlations = FALSE,
  run_stochastic_process = FALSE,
  parallel = TRUE,
  parallel_setup = "sequential",
  side_of_test = "two_sided",
  conformal_type = "iid",
  ns = 1000
)

# S3 method for class 'MultiCellMarketSelection'
print(x, ...)

GetMultiCellWeights(x, test_markets = list())

# S3 method for class 'MultiCellMarketSelection'
plot(
  x,
  test_markets = list(),
  type = "Lift",
  treatment_end_date = NULL,
  frequency = "daily",
  plot_start_date = NULL,
  post_treatment_periods = 0,
  title = "",
  stacked = TRUE,
  ...
)
```

## Arguments

- data:

  A data.frame containing the historical conversions by geographic unit.
  It requires a "locations" column with the geo name, a "Y" column with
  the outcome data (units), a time column with the indicator of the time
  period (starting at 1), and covariates.

- k:

  Number of partitions or cells. k = 2 by default.

- sampling_method:

  Sampling Method used to create the k partitions. Set to "systematic"
  by default.

- top_choices:

  Number of top Market Selection choices to print for each cell. 10 by
  default.

- N:

  List of number of test markets to calculate power for. If left empty
  (default), it will populate the list of markets with the deciles of
  the total number of locations.

- X:

  List of names of covariates.

- Y_id:

  Name of the outcome variable (String).

- location_id:

  Name of the location variable (String).

- time_id:

  Name of the time variable (String).

- effect_size:

  A vector of effect sizes to test by default a sequence between 0 - 25
  percent in 5 percent increments: seq(0,0.25,0.05). Make sure that the
  sequence includes zero.

- treatment_periods:

  List of treatment periods to calculate power for. It is recommended to
  specify a single treatment length for multi-cell Market Selections.

- lookback_window:

  A number indicating how far back in time the simulations for the power
  analysis should go. For instance, a value equal to 5 will simulate
  power for the last five possible tests. By default lookback_window = 1
  which will only execute the most recent test based on the data.

- cpic:

  Number indicating the Cost Per Incremental Conversion.

- alpha:

  Significance Level. By default 0.1.

- normalize:

  A logic flag indicating whether to scale the outcome which is useful
  to accelerate computing speed when the magnitude of the data is large.
  The default is FALSE.

- model:

  A string indicating the outcome model used to augment the Augmented
  Synthetic Control Method. Augmentation through a prognostic function
  can improve fit and reduce L2 imbalance metrics.

  "None":

  :   ASCM is not augmented by a prognostic function. Defualt.

  "Ridge":

  :   Augments with a Ridge regression. Recommended to improve fit for
      smaller panels (less than 40 locations and 100 time-stamps.))

  "GSYN":

  :   Augments with a Generalized Synthetic Control Method. Recommended
      to improve fit for larger panels (more than 40 locations and 100
      time-stamps.

- fixed_effects:

  A logic flag indicating whether to include unit fixed effects in the
  model. Set to TRUE by default.

- dtw:

  Emphasis on Dynamic Time Warping (DTW), dtw = 1 focuses exclusively on
  this metric while dtw = 0 (default) relies on correlations only.

- Correlations:

  A logic flag indicating whether an additional column with the
  correlations between the test regions and total control markets will
  be included in the final output. Set to FALSE by default.

- run_stochastic_process:

  A logic flag indicating whether to select test markets through random
  sampling of the the similarity matrix. Given that interpolation biases
  may be relevant if the synthetic control matches the characteristics
  of the test unit by averaging away large discrepancies between the
  characteristics of the test and the units in the synthetic controls,
  it is recommended to only use random sampling after making sure all
  units are similar. This parameter is set by default to FALSE.

- parallel:

  A logic flag indicating whether to use parallel computing to speed up
  calculations. Set to TRUE by default.

- parallel_setup:

  A string indicating parallel workers set-up. Set to "sequential" by
  default.

- side_of_test:

  A string indicating whether confidence will be determined using a one
  sided or a two sided test.

  "two_sided":

  :   The test statistic is the sum of all treatment effects, i.e.
      sum(abs(x)). Defualt.

  "one_sided":

  :   One-sided test against positive or negaative effects i.e. If the
      effect being applied is negative, then defaults to -sum(x). H0: ES
      \>= 0; HA: ES \< 0. If the effect being applied is positive, then
      defaults to sum(x). H0: ES \<= 0; HA: ES \> 0.

- conformal_type:

  Type of conformal inference used. Can be either "iid" for Independent
  and identically distributed or "block" for moving block permutations.
  Set to "iid" by default.

- ns:

  Number of resamples for "iid" permutations if `conformal_type = "iid`.
  Set to 1000 by default.

- x:

  `MultiCellMarketSelection()`

- ...:

  additional arguments

- test_markets:

  List of market IDs per cell. The list must contain exactly k numeric
  values corresponding to the power analysis. The recommended layout is
  `list(cell_1 = 1, cell2 = 1, cell3 = 1,...)`.

- type:

  Type of plot. By default "Lift" which plots the incrementality on the
  outcome variable. If type is set to "ATT", the average ATT is plotted.
  If type is set to "Incrementality", daily incremental values are
  plotted.

- treatment_end_date:

  Character that represents a date in year-month=day format.

- frequency:

  Character that represents periodicity of time stamps. Can be either
  weekly or daily. Defaults to daily.

- plot_start_date:

  Character that represents initial date of plot in year-month-day
  format.

- post_treatment_periods:

  Number of post-treatment periods. Zero by default.

- title:

  String for the title of the plot. Empty by default.

- stacked:

  Logic flag indicating whether to stack all the Multi-Cell plots
  together vertically or to output each one of them separately. Set to
  TRUE by default.

## Value

A 'MultiCellMarketSelection' object of four objects:

- "TopChoices"::

  Data frame with the top choices by cell.

- "Models"::

  The complete list of all Market Selections for each cell.

- "data"::

  The input data.

- "test_details"::

  The test details.

Data-frame with the locations and the synthetic control weights for each
cell.

## Examples

``` r
# \donttest{
geo_pre <- GeoDataRead(GeoLift_PreTest, date_id = "date", location_id = "location",
  Y_id = "Y", format = "yyyy-mm-dd")
set.seed(1)
markets <- MultiCellMarketSelection(data = geo_pre, k = 2, top_choices = 3, N = 2,
  effect_size = c(0, 0.1, 0.2), treatment_periods = 10, cpic = c(7, 7.5),
  alpha = 0.1, side_of_test = "one_sided", parallel = FALSE, ns = 100)
markets
#>   cell ID               location duration EffectSize AvgScaledL2Imbalance
#> 1    1  1 honolulu, indianapolis       10        0.1            0.3083715
#> 2    2  1  detroit, jacksonville       10        0.1            0.3240558
#> 3    1  2        denver, memphis       10        0.1            0.6659785
#> 4    2  2   nashville, san diego       10        0.1            0.4341552
#> 5    1  3    memphis, washington       10        0.1            0.4849799
#> 6    2  3  las vegas, saint paul       10        0.1            0.7694359
#>   abs_lift_in_zero Investment ProportionTotal_Y   Holdout rank
#> 1            0.001   42224.70        0.03307948 0.9669205    1
#> 2            0.002   40002.00        0.02940561 0.9705944    1
#> 3            0.002   53951.10        0.04433701 0.9556630    2
#> 4            0.003   51087.75        0.03891756 0.9610824    2
#> 5            0.005   48582.10        0.03939854 0.9606015    3
#> 6            0.007   60643.50        0.04571975 0.9542802    3
weights <- GetMultiCellWeights(markets, test_markets = list(cell_1 = 1, cell_2 = 1))
head(weights)
#>      location        Cell_1        Cell_2
#> 1     atlanta -2.976037e-12 -2.763959e-12
#> 2      austin  3.798279e-01  3.034181e-01
#> 3   baltimore -3.149115e-13 -4.005185e-13
#> 4 baton rouge  7.812526e-02 -3.310463e-13
#> 5      boston -1.236211e-12  1.051897e-01
#> 6     chicago -5.550417e-13 -1.055173e-12
# }
```
