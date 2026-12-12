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
\details{Call \code{update(pb)} immediately before starting each item and
\code{finish(pb)} after the loop. Each update completes the previous item.
Finishing twice is harmless. Timings cover the interval between calls and
are rounded to the nearest second. CPU time measures user and system time
in the current R process.}
\value{An indicator environment. Update and finish return it invisibly.}
\examples{
pb <- indicator(2, "Patient", in_document = TRUE)
for (i in seq_len(2)) {
  update(pb)
  Sys.sleep(0.01)
}
finish(pb)
}
