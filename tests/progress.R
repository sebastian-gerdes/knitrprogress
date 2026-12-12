# Capture the two OS streams separately, as a render process would.
script <- tempfile(fileext = ".R")
out <- tempfile()
err <- tempfile()
writeLines(c(
  "library(knitrprogress)",
  "pb <- indicator(2, 'Patient')",
  "update(pb)",
  "update(pb)",
  "finish(pb)",
  "finish(pb)",
  "stopifnot(inherits(try(update(pb), silent = TRUE), 'try-error'))",
  "finish(indicator(0))"
), script)

status <- system2(file.path(R.home("bin"), "Rscript"),
                  c("--vanilla", shQuote(script)), stdout = out, stderr = err)
lines <- readLines(err)
if (status != 0L) stop(paste(lines, collapse = "\n"))
timing <- "[0-9]+h[0-5][0-9]m[0-5][0-9]s"
completion <- paste0(" finished: elapsed walltime ", timing, ", R CPU time ", timing, "$")
stopifnot(
  length(readLines(out)) == 0L,
  length(lines) == 5L, lines[1] == "",
  lines[2] == "Patient 1 / 2 running ...",
  grepl(paste0("^Patient 1 / 2", completion), lines[3]),
  lines[4] == "Patient 2 / 2 running ...",
  grepl(paste0("^Patient 2 / 2", completion), lines[5])
)
unlink(c(script, out, err))
