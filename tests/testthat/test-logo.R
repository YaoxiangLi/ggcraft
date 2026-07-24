test_that("the logo is printable", {
  logo <- ggcraft_logo()
  expect_s3_class(logo, "ggcraft_logo")
  expect_length(logo, 7)
  expect_invisible(print(logo))
})
