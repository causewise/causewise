# Build cluster to parallelize operations across nodes in machine.

**\[stable\]**

This function builds the cluster and imports the necessary packages to
run causewise: causewise itself, dplyr and tidyr.

## Usage

``` r
build_cluster(parallel_setup)
```

## Arguments

- parallel_setup:

  A string indicating parallel workers set-up. Can be "sequential" or
  "parallel".

## Value

Cluster object that will parallelize operations.
