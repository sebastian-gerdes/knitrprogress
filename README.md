# knitrprogress

Print a start line and a timed completion line for each item in a sequential
loop. Each line is flushed to standard error for display in the render console.

## Installation

From a local checkout, run `devtools::install()`. To install the published
GitHub source, use `devtools::install_github("sebastian-gerdes/knitrprogress")`.

## Example

```r
library(knitrprogress)
pb <- indicator(2, "Patient")
for (i in seq_len(2)) {
  Sys.sleep(0.5)
  update(pb)
}
```

Creating the indicator starts the first patient. Each update reports the
completed patient and starts the next one if any remain. In loops written for
version 0.1.0, move the update to the end of the loop body and omit the final
finish call.

Set `in_document = TRUE` in `indicator()` to also include the progress lines
as ordinary chunk output in Quarto. Leave chunk output visible for these lines
to appear. The default sends progress only to the render console.

Wall time and R CPU time are rounded to the nearest second. CPU time covers
user and system time in the current R process and excludes external workers.

To try the bundled example after installation, run this in a writable directory:

```r
file.copy(system.file("examples", "patients.qmd", package = "knitrprogress"),
          "patients.qmd")
```

Open patients.qmd and click Render, or use `quarto render patients.qmd`.
Expect six progress lines over about three seconds in both the console and HTML.
