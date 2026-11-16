# Ren-Cang Li: secular-equation solvers

- Author: Ren-Cang Li.
- Title: *Solving Secular Equations Stably and Efficiently*.
- Versions inspected on 2026-11-16 UTC: LAPACK Working Note 89, dated
  April 1993; Berkeley technical report UCB/CSD-94-851, archived December 1994.
- Primary archive metadata:
  <https://www2.eecs.berkeley.edu/Pubs/TechRpts/1994/5882.html>.
- Primary PDFs:
  <https://netlib.org/lapack/lawnspdf/lawn89.pdf> and
  <https://www2.eecs.berkeley.edu/Pubs/TechRpts/1994/Archive/CSD-94-851.pdf>.
- Read scope: the Netlib version's setup and Sections 2.2–3.1, plus archive
  metadata. Berkeley PDF text extraction is corrupted; it was not treated
  as a reliable transcription of formulas.
- Relevance: primary rational-interpolation methods for the secular equation
  associated with symmetric rank-one eigenvalue modification. Their updates
  use interpolants and selected spectral poles, rather than the actual
  BDRS positive two-step shifted quotient. No exact algorithmic equivalence
  or applicable BDRS convergence theorem was established.
- Licensing: no explicit redistribution permission was identified in the
  inspected pages or PDF text. No complete PDF or extracted paper text is
  retained in this repository. Links and these original bibliographic notes
  are retained; public availability is not treated as a redistribution license.
- Status: bounded literature comparison only. No theorem is imported, no
  solver cut is justified by this source, and no formal verification is claimed.
