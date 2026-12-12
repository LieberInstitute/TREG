#' Get the Proportion of Zero Counts for Each Gene in Each Group
#'
#' This function calculates the Proportion Zero for each gene in each user defined group.
#' Proportion Zero = number of zero counts for a gene for a group of cells/number of cells in the group.
#' By default it uses the `counts` assay, but you can use any other assay
#' where a 0 means that the gene was not detected, such as `logcounts`.
#'
#' For more information about calculating Proportion Zero, check equation 1 from
#'  the vignette in section "Calculate Proportion Zero and Pick Cutoff".
#'
#' @param sce [SummarizedExperiment-class][SummarizedExperiment::SummarizedExperiment-class] object
#' @param group_col name of the column in the
#' [colData()][SummarizedExperiment::SummarizedExperiment-class] of `sce`
#' that defines the group of interest.
#' @param assay A `character(1)` specifying the name of the
#' [assay()][SummarizedExperiment::SummarizedExperiment-class] in the
#' `sce` object to use to compute the proportion of zeros. Defaults to `counts`.
#' Other assays where 0 values also mean that the gene was not detected, such as
#' `logcounts` computed with a pseudo-count of 1, can be used too.
#'
#' @return A `data.frame()` containing proportion of zero counts, genes as rows,
#' groups as columns.
#' @export
#'
#' @examples
#' ## Basic Proportion counts == 0
#' rowSums(assays(sce_zero_test)$counts == 0) / ncol(sce_zero_test)
#'
#' ## Get proportion by the default group "cellType"
#' get_prop_zero(sce_zero_test)
#'
#' ## Get proportion by user defined grouping of the data
#' get_prop_zero(sce_zero_test, group_col = "group")
#'
#' ## Groups with missing levels will be dropped
#' get_prop_zero(sce_zero_test, group_col = "cellType_na")
#'
#' ## Use another assay where 0 values also mean that the gene was not detected
#' get_prop_zero(sce_zero_test, assay = "logcounts")
#' @importFrom rafalib splitit
#' @importFrom purrr map_dfc
#' @importFrom SummarizedExperiment assay assayNames colData
#' @family Proportion Zero functions
get_prop_zero <- function(sce, group_col = "cellType", assay = "counts") {
    ## Error checks
    .check_sce(sce)
    .check_assay(sce, assay)
    .check_group_col(sce, group_col)

    ## Check for empty levels in grouping col
    sce <- .drop_empty_levels(sce, group_col)

    gene_propZero <- purrr::map_dfc(rafalib::splitit(sce[[group_col]]), function(indx) {
        sce_group <- sce[, indx, drop = FALSE]
        # TODO test with removing as.matrix, what breaks?
        prop_zero <- rowSums(as.matrix(SummarizedExperiment::assay(sce_group, assay)) == 0) / ncol(sce_group)
        return(prop_zero)
    })
    gene_propZero <- as.data.frame(gene_propZero)
    rownames(gene_propZero) <- rownames(sce)
    return(gene_propZero)
}
