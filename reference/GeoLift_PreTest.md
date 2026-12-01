# GeoLift Example Data - PreTest

Simulated data of daily conversions for 40 US cities for a period of 90
days. This data provides historica pre-intervention information to run
power calculations for GeoLift.

## Usage

``` r
GeoLift_PreTest
```

## Format

A data frame with historical information to run GeoLift power
calculations:

- date:

  Date in yyyy-mm-dd format

- location:

  Name of the city

- Y:

  Number of conversions

## Examples

``` r
head(GeoLift_PreTest)
#>   location    Y       date
#> 1 new york 3300 2021-01-01
#> 2 new york 3202 2021-01-02
#> 3 new york 4138 2021-01-03
#> 4 new york 3716 2021-01-04
#> 5 new york 3270 2021-01-05
#> 6 new york 3260 2021-01-06
```
