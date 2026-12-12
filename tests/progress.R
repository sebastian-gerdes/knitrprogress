# Capture the two OS streams separately, as a render process would.
script <- tempfile(fileext = ".R")
out <- tempfile()
err <- tempfile()
writeLines(c(
  "library(knitrprogress)",
  "pb <- indicator(2, 'Patient')",
  "cat('created\\n', file = stderr())",
  "update(pb)",
  "cat('work 1\\n', file = stderr())",
  "update(pb)",
  "cat('work 2\\n', file = stderr())",
  "finish(pb)",
  "finish(pb)",
  "stopifnot(inherits(try(update(pb), silent = TRUE), 'try-error'))",
  "finish(indicator(0))",
  "pb <- indicator(1, 'Document', in_document = TRUE)",
  "update(pb)",
  "finish(pb)"
), script)

status <- system2(file.path(R.home("bin"), "Rscript"),
                  c("--vanilla", shQuote(script)), stdout = out, stderr = err)
lines <- readLines(err)
if (status != 0L) stop(paste(lines, collapse = "\n"))
stopifnot(lines[1] == "created")
lines <- lines[-1]
timing <- "[0-9]+h[0-5][0-9]m[0-5][0-9]s"
completion <- paste0(" finished: elapsed walltime ", timing, ", R CPU time ", timing, "$")
stopifnot(
  length(lines) == 10L, lines[1] == "",
  lines[2] == "Patient 1 / 2 running ...",
  lines[3] == "work 1",
  grepl(paste0("^Patient 1 / 2", completion), lines[4]),
  lines[5] == "Patient 2 / 2 running ...",
  lines[6] == "work 2",
  grepl(paste0("^Patient 2 / 2", completion), lines[7]),
  lines[8] == "",
  lines[9] == "Document 1 / 1 running ...",
  grepl(paste0("^Document 1 / 1", completion), lines[10]),
  identical(readLines(out), lines[9:10])
)
unlink(c(script, out, err))
