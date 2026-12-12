## Internal input checks shared by several TREG functions. They use
## cli::cli_abort() and cli::cli_warn(), which use rlang to signal the
## conditions. The `call` argument makes the error or warning mention the
## function the user called instead of these helper functions.

.check_sce <- function(sce, call = rlang::caller_env()) {
    if (!inherits(sce, "SummarizedExperiment")) {
        cli::cli_abort(
            c(
                "{.arg sce} must be a {.cls SummarizedExperiment} object, such
                as a {.cls SingleCellExperiment}.",
                "x" = "You provided an object of class {.cls {class(sce)}}."
            ),
            call = call
        )
    }
    invisible(TRUE)
}

.check_group_col <- function(sce, group_col, call = rlang::caller_env()) {
    if (!is.character(group_col) || length(group_col) != 1) {
        cli::cli_abort(
            "{.arg group_col} must be a single column name of
            {.code colData(sce)}.",
            call = call
        )
    }
    if (!group_col %in% colnames(SummarizedExperiment::colData(sce))) {
        cli::cli_abort(
            c(
                "{.arg group_col} must be a column of {.code colData(sce)}.",
                "x" = "{.val {group_col}} is not one of its columns.",
                "i" = "Available columns:
                {.val {colnames(SummarizedExperiment::colData(sce))}}."
            ),
            call = call
        )
    }
    invisible(TRUE)
}

.check_assay <- function(sce, assay, call = rlang::caller_env()) {
    if (!is.character(assay) || length(assay) != 1) {
        cli::cli_abort(
            "{.arg assay} must be a single assay name of {.arg sce}.",
            call = call
        )
    }
    if (!assay %in% SummarizedExperiment::assayNames(sce)) {
        cli::cli_abort(
            c(
                "{.arg assay} must be one of the assays of {.arg sce}.",
                "x" = "{.val {assay}} is not one of its assays.",
                "i" = "Available assays:
                {.val {SummarizedExperiment::assayNames(sce)}}."
            ),
            call = call
        )
    }
    invisible(TRUE)
}

## Drop the empty levels of a factor group column, with a warning
.drop_empty_levels <- function(sce, group_col, call = rlang::caller_env()) {
    groups <- sce[[group_col]]
    if (is.factor(groups)) {
        group_n <- table(groups)
        empty <- names(group_n)[group_n == 0]
        if (length(empty) > 0) {
            cli::cli_warn(
                "Dropping {length(empty)} empty level{?s} of
                {.code sce${group_col}}: {.val {empty}}.",
                call = call
            )
            sce[[group_col]] <- droplevels(groups)
        }
    }
    sce
}
