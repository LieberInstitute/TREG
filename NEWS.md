# TREG 1.18.2

SIGNIFICANT USER-VISIBLE CHANGES

* Added Nicholas J. Eagles (@Nick-Eagles) as a contributor (`ctb`). Nick
helps maintain `TREG`.

# TREG 1.18.1

NEW FEATURES

* `get_prop_zero()` has a new `assay` argument to compute the proportion of
zeros with an assay other than `counts`, such as `logcounts`. It defaults to
`counts`, so existing code gives the same results. Resolves
<https://github.com/LieberInstitute/TREG/issues/12>.

SIGNIFICANT USER-VISIBLE CHANGES

* `TREG` now uses `cli` and `rlang` for its error and warning messages,
following the tidyverse style, as done in `biocthis` for
<https://github.com/lcolladotor/biocthis/issues/47>. The input checks that
used `stopifnot()` now explain what was expected, and errors about
`group_col` or `assay` list the available `colData()` columns or assays.
* `rank_cells()`, `rank_group()`, and `rank_invariance_express()` now check
that `sce` is a `SummarizedExperiment` object, like `get_prop_zero()` does.
The warning about dropped empty levels of `group_col` now lists them.

MINOR IMPROVEMENTS

* Updated the GitHub Actions workflow with `biocthis::use_bioc_github_action()`
from `biocthis` version 1.25.24.
* Added the R-universe GitHub Actions workflow with
`biocthis::use_bioc_runiverse_action()`. It runs the same build, check, and
`BiocCheck` steps that R-universe runs for Bioconductor packages. The `README`
now has two R-universe badges: one for the Bioconductor R-universe checks at
<https://bioc.r-universe.dev/TREG> and one for the results of this workflow.
* `BugReports` now uses the `https://support.bioconductor.org/tag/TREG`
format, and the links to the documentation website and other sites now use
https.
* The GitHub Actions workflow of the `RELEASE_3_24` branch checks the package
with Bioconductor 3.24.

BUG FIXES

* `citation("TREG")` now cites the published version of the TREG paper:
Huuki-Myers et al., _Genome Biology_ 24, 233 (2023),
<https://doi.org/10.1186/s13059-023-03066-w>, instead of the 2022 bioRxiv
preprint. Resolves <https://github.com/LieberInstitute/TREG/issues/13>.
* `inst/CITATION` now uses `c()` instead of the deprecated `personList()`.

These changes were backported from `TREG` versions 1.19.1 to 1.19.4 in
Bioconductor devel.

# TREG 0.99.0

NEW FEATURES

* Added a `NEWS.md` file to track changes to the package.

SIGNIFICANT USER-VISIBLE CHANGES

* Your main changes to a function `foo()` or parameter `param`.

BUG FIXES

* Your bug fixes. See more details at
<http://bioconductor.org/developers/package-guidelines/#news>.
