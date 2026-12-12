## Input checks
test_that("Bad Inputs Throw Error", {
    bad_input <- data.frame(row.names = c("g1", "g2", "g3"), c1 = c(0, 1, 2))

    ## wrong input format
    expect_error(get_prop_zero(sce = bad_input))

    ## assay that is not in sce
    expect_error(get_prop_zero(sce = sce_zero_test, assay = "NOT_THERE"))

    ## input without the default counts assay
    sce_no_counts <- sce_zero_test
    SummarizedExperiment::assay(sce_no_counts, "counts") <- NULL
    expect_error(get_prop_zero(sce = sce_no_counts))

    ## bad column name
    expect_error(get_prop_zero(sce = sce_zero_test, group_col = "NOT_THERE"))
})


## Test Expected Outputs
test_that("Output is good", {
    output <- get_prop_zero(sce = sce_zero_test)
    expect_s3_class(output, "data.frame")
    expect_true(all(output["g100", ] == 1))
    expect_true(all(output["g0", ] == 0))
})


test_that("Empty Levels Warn", {
    expect_warning(get_prop_zero(sce_zero_test, group_col = "cellType_na"))
})


test_that("Other assays can be used", {
    ## logcounts are 0 when counts are 0, so the proportions match
    expect_equal(
        get_prop_zero(sce = sce_zero_test, assay = "logcounts"),
        get_prop_zero(sce = sce_zero_test)
    )

    ## an assay with different zeros gives different proportions
    sce_shift <- sce_zero_test
    SummarizedExperiment::assay(sce_shift, "shifted") <-
        SummarizedExperiment::assay(sce_shift, "counts") + 1
    expect_true(all(get_prop_zero(sce = sce_shift, assay = "shifted") == 0))
})
