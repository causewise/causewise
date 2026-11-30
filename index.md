# causewise

[![Project Status: Active – The project has reached a stable, usable
state and is being actively
developed.](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![License:
MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**Geo-experimentation and incrementality measurement, from the creator
of GeoLift.**

causewise is an end-to-end solution to design geo-experiments and
measure the true incremental effect (lift) of marketing campaigns. It
helps you choose test markets with data-driven power analysis, and then
estimates the lift, its uncertainty, and its return on investment once
the test is over.

causewise is the continuation of
[GeoLift](https://github.com/facebookincubator/GeoLift-Legacy), the
open-source geo-experimentation package I created at Meta. Meta has
moved GeoLift to a legacy repository, so its development continues here,
with fixes for current versions of R and its packages and a roadmap of
new methods.

## Coming from GeoLift?

causewise keeps GeoLift’s functions, arguments, and example datasets, so
existing code keeps working. Replace

``` r

library(GeoLift)
```

with

``` r

library(causewise)
```

and everything else in your script stays the same
([`GeoDataRead()`](https://causewise.dev/reference/GeoDataRead.md),
[`GeoLiftMarketSelection()`](https://causewise.dev/reference/GeoLiftMarketSelection.md),
[`GeoLift()`](https://causewise.dev/reference/GeoLift.md),
[`GeoPlot()`](https://causewise.dev/reference/GeoPlot.md), and so on).

causewise 3.0.0 also fixes errors that GeoLift users hit with recent
versions of R, dplyr, and tibble, including the “Tibble columns must
have compatible sizes” error when analyzing tests with more than one
treatment location.

## Installation

causewise requires R 4.0.0 or newer. Install it from GitHub (this also
installs its `augsynth` dependency):

``` r

install.packages("remotes")
remotes::install_github("causewise/causewise")
```

## Documentation

Full documentation, including a reference for every function, is at
**[causewise.dev](https://causewise.dev)**.

- [Walkthrough](https://causewise.dev/articles/GeoLift_Walkthrough.html)
- [Multi-cell
  walkthrough](https://github.com/causewise/causewise/blob/main/vignettes/GeoLift_MultiCell_Walkthrough.md)
- [Incorporating Commuting
  Zones](https://github.com/causewise/causewise/blob/main/vignettes/Incorporating_CommutingZones.md)

## Contact

- Arturo Esquerra, creator and maintainer: <aesquerrac@gmail.com>
- Please report bugs and request features in the [issue
  tracker](https://github.com/causewise/causewise/issues).

## License and attribution

causewise is MIT licensed, as found in the
[LICENSE.md](https://causewise.dev/LICENSE.md) file.

causewise is based on GeoLift, © Meta Platforms, Inc. and its
affiliates, released under the MIT license. The original copyright
notice is retained in the source code as the license requires.

causewise is an independent project. It is not affiliated with,
sponsored by, or endorsed by Meta Platforms, Inc. “GeoLift” is used here
only to describe the project’s origin and compatibility.
