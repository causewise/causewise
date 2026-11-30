# Choose the prognostic model with the lowest Scaled L2 Imbalance.

**\[experimental\]**

Fits the Augmented Synthetic Control Method with each candidate
prognostic function ("none", "ridge" and, with more than one treatment
location, "GSYN") and returns the one with the lowest Scaled L2
Imbalance, rounded to three decimals. Ties go to the simpler model, in
that order. Candidates that fail to fit are skipped with a warning.

Note that "GSYN" augments the outcome model but reports the same Scaled
L2 Imbalance as "none" when there are no covariates, so in that case it
is never chosen over "none".

## Usage

``` r
select_best_model(
  data,
  locations,
  treatment_start_time,
  treatment_end_time,
  Y_id = "Y",
  time_id = "time",
  location_id = "location",
  X = c(),
  fixed_effects = TRUE
)
```

## Arguments

- data:

  A data.frame containing the historical conversions by geographic unit.
  It requires a "locations" column with the geo name, a "Y" column with
  the outcome data (units), a time column with the indicator of the time
  period (starting at 1), and covariates.

- locations:

  Vector of treatment locations.

- treatment_start_time:

  Time index of the start of the treatment.

- treatment_end_time:

  Time index of the end of the treatment.

- Y_id:

  Name of the outcome variable (String).

- time_id:

  Name of the time variable (String).

- location_id:

  Name of the location variable (String).

- X:

  Vector with covariates names.

- fixed_effects:

  A logic flag indicating whether to include unit fixed effects in the
  model. Set to TRUE by default.

## Value

The name of the selected model.
