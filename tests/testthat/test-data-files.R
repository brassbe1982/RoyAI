test_that("download_piaac_puf() needs a destination and fails gracefully", {
  expect_error(download_piaac_puf("CHL"), "dest")
  dir <- tempfile("puf")
  old <- getOption("timeout")
  none <- paste0("file://", tempfile("no-such-folder"), "/")
  expect_message(f <- download_piaac_puf("CHL", dest = dir, base = none), "CHL")
  expect_length(f, 0)
  expect_identical(getOption("timeout"), old)
  expect_length(list.files(dir), 0)
  unlink(dir, recursive = TRUE)
})

test_that("read_soc_2010_2018() reads the layout of the BLS workbook", {
  skip_if_not_installed("readxl")
  x <- read_soc_2010_2018(system.file("extdata", "soc_crosswalk_example.xlsx", package = "RoyAI"))
  expect_named(x, c("soc2010", "soc2018"))
  expect_equal(x$soc2018, c("15-1251", "15-1252", "43-9021"))
})
