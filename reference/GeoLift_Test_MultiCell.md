# GeoLift Multi-Cell Example Data - Test

Simulated Multi-Cell data of daily conversions for 40 US cities for a
period of 90 pre-intervention days followed by a 15-day campaign on two
cells: Cell 1 chicago & cincinnati and Cell B honolulu and indianapolis.
This dataset provides information to run a Multi-Cell GeoLift test for
the two cells that received an intervention.

## Usage

``` r
GeoLift_Test_MultiCell
```

## Format

A data frame with historical information to run a GeoLift analysis:

- date:

  Date in yyyy-mm-dd format

- location:

  Name of the city

- Y:

  Number of conversions

## Examples

``` r
head(GeoLift_Test_MultiCell)
#>   location    Y       date
#> 1 new york 3300 2021-01-01
#> 2 new york 3202 2021-01-02
#> 3 new york 4138 2021-01-03
#> 4 new york 3716 2021-01-04
#> 5 new york 3270 2021-01-05
#> 6 new york 3260 2021-01-06
```
