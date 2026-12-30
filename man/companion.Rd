\name{companion}
\alias{companion}
\alias{copy_companion}
\title{Read and work through the STA5001 computational companion}
\description{
Open the local exercise index or a rendered notebook. Copy a notebook and
its supporting files to a fresh directory when you want to edit the code.
}
\usage{
companion(section = NULL, open = interactive())

copy_companion(section, to = ".")
}
\arguments{
\item{section}{Lecture section number from 1 to 14. In \code{companion()},
use \code{NULL} for the index of investigations, worked examples and handouts.}
\item{open}{Open the HTML file in your browser. By default this happens in
interactive sessions.}
\item{to}{Parent directory for the new working folder.}
}
\details{
All HTML pages can be read offline after installation. Use the lecture
numbers for approximate Bayesian computation (12), Laplace approximation
(13) and variational Bayes (14). Files retain their original archive names.
The index lists a suggested exercise on paper for each subsection.

\code{copy_companion()} copies the R Markdown source, any associated
handout and the section's local input files. It creates a directory such
as \file{BayesComp-12} and refuses to replace a previous copy. Run the
chunks in order from the beginning. Use \code{companion()} for links
between sections. Rendering requires \pkg{rmarkdown}, \pkg{knitr} and
Pandoc. Some notebooks also use \pkg{posterior} or \pkg{BayesLogit}.
}
\value{
For \code{companion()}, the local path to the HTML file, invisibly if
opened. For \code{copy_companion()}, the path of the editable R Markdown file.
}
\examples{
companion(open = FALSE)
companion(12, open = FALSE)
work <- copy_companion(14, to = tempfile("lecture-"))
list.files(dirname(work))
}
