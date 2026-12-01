# Check that an optional package is installed.

Check that an optional package is installed.

## Usage

``` r
check_suggested(pkg, feature)
```

## Arguments

- pkg:

  Package name.

- feature:

  Short description of the feature that needs it.

## Value

`TRUE`, invisibly. Raises an error with installation instructions when
the package is missing.
