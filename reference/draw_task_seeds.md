# Draw one seed per simulation task.

Seeds come from the session's random number generator, so
[`set.seed()`](https://rdrr.io/r/base/Random.html) before a power or
market selection call makes it reproducible regardless of whether it
runs in parallel or how many workers are used.

## Usage

``` r
draw_task_seeds(n)
```

## Arguments

- n:

  Number of tasks.

## Value

Integer vector of seeds.
