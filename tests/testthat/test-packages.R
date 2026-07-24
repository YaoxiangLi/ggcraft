test_that("ggcraft_packages reports the stable core", {
  expect_identical(
    ggcraft_packages(include_self = FALSE, stage = "core"),
    c("ggvolcano", "ggpca")
  )
})

test_that("ggcraft_packages reports official development extensions", {
  expect_identical(
    ggcraft_packages(include_self = FALSE, stage = "development"),
    c(
      "ggpower", "ggdot", "ggheat", "ggpalettes", "ggmanhattan",
      "ggwaterfall", "ggscrna"
    )
  )
  expect_identical(tail(ggcraft_packages(), 1), "ggcraft")
})

test_that("ggcraft package names are unique", {
  expect_false(anyDuplicated(ggcraft_packages()) > 0)
})

test_that("unknown release stages fail clearly", {
  expect_error(ggcraft_packages(stage = "unknown"), "arg")
})
