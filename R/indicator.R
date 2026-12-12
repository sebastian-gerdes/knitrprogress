indicator <- function(n, text = "Item", in_document = FALSE) {
  if (!is.numeric(n) || length(n) != 1L || !is.finite(n) ||
      n < 0 || n != floor(n)) {
    stop("Supply a non-negative whole number for n.", call. = FALSE)
  }
  if (!is.character(text) || length(text) != 1L || is.na(text)) {
    stop("Supply a single text label.", call. = FALSE)
  }

  if (!is.logical(in_document) || length(in_document) != 1L || is.na(in_document)) {
    stop("Supply TRUE or FALSE for in_document.", call. = FALSE)
  }

  pb <- new.env(parent = emptyenv())
  class(pb) <- "knitrprogress_indicator"
  pb$n <- n
  pb$text <- text
  pb$i <- 0
  pb$in_document <- in_document
  pb$closed <- n == 0
  if (!pb$closed) {
    cat("\n", file = stderr())
    start_item(pb)
  }
  pb
}

update.knitrprogress_indicator <- function(object, ...) {
  pb <- object
  if (pb$closed) {
    stop("No active item to complete.", call. = FALSE)
  }

  report_finished(pb)
  pb$closed <- pb$i == pb$n
  if (!pb$closed) start_item(pb)
  invisible(pb)
}

start_item <- function(pb) {
  pb$i <- pb$i + 1
  pb$label <- paste(pb$text, pb$i, "/", pb$n)
  write_line(pb, paste(pb$label, "running ..."))
  pb$start <- proc.time()
  invisible(pb)
}

finish <- function(pb) {
  if (!inherits(pb, "knitrprogress_indicator")) {
    stop("Supply an indicator created by indicator().", call. = FALSE)
  }
  if (!pb$closed) {
    report_finished(pb)
  }
  pb$closed <- TRUE
  invisible(pb)
}

report_finished <- function(pb) {
  elapsed <- proc.time() - pb$start
  write_line(pb, sprintf(
    "%s finished: elapsed walltime %s, R CPU time %s",
    pb$label, duration(elapsed[["elapsed"]]),
    duration(elapsed[["user.self"]] + elapsed[["sys.self"]])
  ))
}

duration <- function(seconds) {
  s <- round(seconds)
  sprintf("%dh%02dm%02ds", s %/% 3600, (s %/% 60) %% 60, s %% 60)
}

write_line <- function(pb, text) {
  cat(text, "\n", sep = "", file = stderr())
  flush(stderr())
  if (pb$in_document) cat(text, "\n", sep = "")
}
