# Copyright (c) 2026 causewise authors.
# This source code is licensed under the MIT license found in the
# LICENSE file in the root directory of this source tree.

.onAttach <- function(libname, pkgname) {
  packageStartupMessage(
    "causewise ", utils::packageVersion(pkgname),
    ": the continuation of GeoLift by its original author. ",
    "Not affiliated with or endorsed by Meta."
  )
}
