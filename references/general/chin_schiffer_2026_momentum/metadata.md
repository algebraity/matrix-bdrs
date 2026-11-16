# Chin and Schiffer (2026): annealed Sinkhorn with momentum

Samuel J. K. Chin and Maximilian Schiffer. *Annealed Sinkhorn with
Momentum: Certified Unregularized Optimal Transport in Linear Memory*.
arXiv:2609.33814v1; submitted 27 September 2026 18:09:27 UTC.
Primary [abstract/version history](https://arxiv.org/abs/2609.33814),
[full HTML](https://arxiv.org/html/2609.33814v1), and
[PDF](https://arxiv.org/pdf/2609.33814). Rechecked 2026-11-16 UTC.

License: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), as
linked by the arXiv abstract page. An unmodified copy is stored as
[paper.pdf](paper.pdf), with attribution to the authors above. No
modifications were made. Download succeeded through the approved public
network route after the sandbox's DNS lookup failed.
The file has 14,161,523 bytes and SHA-256
`6a783ff997ded663ba637de466797f8c2c202f77029e0e47f8e4968cb39dd732`.

## Relevance and limitations

The paper derives algebraic equivalences between BDRS, a warm-started
single-inner-iteration IPOT scheme, and an annealed scaling recurrence
with momentum. Its limitations section explicitly leaves global
convergence and a priori rates for BDRS unresolved. Consequently the
equivalence does not transfer the convergence guarantee of an exact
proximal-point algorithm or of an annealed Sinkhorn schedule to the
recurrence studied here.

This is literature context only. No theorem from this source is used
as a solver assertion or proof premise. Any imported mathematical
statement requires Agent 3's matching Lean verification first.

Primary history/license refreshed **2026-11-16 04:12 UTC**:
only v1 remains listed, dated27September2026 18:09:27UTC;
the linked license is still CC BY4.0. No additional copy made.

Primary full-text cycle-scope review **2026-11-16 05:08–05:11 UTC**: re-read Remark1 and the conclusion Limitations; no minimum-period-six or C4-only theorem found there. No external theorem imported.
