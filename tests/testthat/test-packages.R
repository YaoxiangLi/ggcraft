test_that("ggcraft_packages reports the stable core", {
  expect_identical(
    ggcraft_packages(include_self = FALSE),
    c("ggvolcano", "ggpca")
  )
  expect_identical(
    ggcraft_packages(),
    c("ggvolcano", "ggpca", "ggcraft")
  )
})

test_that("ggcraft package names are unique", {
  expect_false(anyDuplicated(ggcraft_packages()) > 0)
})
