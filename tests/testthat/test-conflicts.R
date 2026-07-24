test_that("conflict inspection returns the documented class", {
  conflicts <- ggcraft_conflicts()
  expect_s3_class(conflicts, "ggcraft_conflicts")
})

test_that("only limits conflict inspection without errors", {
  conflicts <- ggcraft_conflicts(only = "stats")
  expect_s3_class(conflicts, "ggcraft_conflicts")
})

test_that("empty conflict messages are suppressed", {
  conflicts <- structure(list(), class = "ggcraft_conflicts")
  expect_null(ggcraft:::ggcraft_conflict_message(conflicts))
})
