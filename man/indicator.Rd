\name{indicator}
\alias{indicator}
\alias{update}
\alias{update.knitrprogress_indicator}
\alias{finish}
\title{Report progress through a sequential loop}
\description{Write one line to standard error at the start and end of each item.}
\usage{
indicator(n, text = "Item", in_document = FALSE)

\method{update}{knitrprogress_indicator}(object, ...)

finish(pb)
}
\arguments{
\item{n}{Planned number of items, a non-negative whole number.}
\item{in_document}{Logical. Also copy progress lines to standard output for inclusion in rendered chunks.}
\item{text}{Singular item label.}
\item{object, pb}{An indicator returned by \code{indicator()}.}
\item{...}{Unused arguments of the \code{stats::update()} generic.}
}
\details{Creating the indicator starts the first item when the count is positive.
Call \code{update(pb)} after completing each item. It reports the timings
and starts the next item if one remains. The final update closes the indicator.
Use \code{finish(pb)} to mark the active item complete and close early.
Calling it on a closed indicator is harmless. Timings cover the interval between calls and
are rounded to the nearest second. CPU time measures user and system time
in the current R process.}
\value{An indicator environment. Update and finish return it invisibly.}
\examples{
pb <- indicator(2, "Patient")
for (i in seq_len(2)) {
  Sys.sleep(0.01)
  update(pb)
}
}
