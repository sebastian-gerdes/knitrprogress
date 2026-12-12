# knitrprogress

Print a start line and a timed completion line for each item in a sequential
loop. Each line is flushed to standard error for display in the render console.

## Installation

From a local checkout, run `devtools::install()`. To install the published
GitHub source, use `devtools::install_github("sebastian-gerdes/knitrprogress")`.

## Example

```r
pb <- knitrprogress::indicator(n = 10, text = "Patient")
for (i in seq_len(10)) {
  knitrprogress::update(pb)
  Sys.sleep(1)
}
knitrprogress::finish(pb)
```

The next update or the final finish call reports the preceding item's wall
time and CPU time, rounded to the nearest second. R CPU time covers user
and system time in the current R process. External workers such as CmdStan
are excluded. Call finish after successful processing. An unconditional
on.exit(finish(pb)) would label an interrupted item as finished.

To try the bundled example after installation, run this in a writable directory:

```r
file.copy(system.file("examples", "patients.qmd", package = "knitrprogress"),
          "patients.qmd")
```

Open patients.qmd and click Render, or use `quarto render patients.qmd`.
Expect six progress lines over about three seconds and a patient count in the HTML.
