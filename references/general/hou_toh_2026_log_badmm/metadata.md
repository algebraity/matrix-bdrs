# Hou and Toh (2026): logarithmic-dual-update BADMM

Di Hou and Kim-Chuan Toh. *A Logarithmic-dual-update Bregman ADMM for
Optimal Transport*. arXiv:2610.08087v2; first submitted 6 October 2026
10:17:38 UTC, revised 12 October 2026 11:55:47 UTC.
Primary [abstract/version history](https://arxiv.org/abs/2610.08087),
[v2 HTML](https://arxiv.org/html/2610.08087v2), and
[PDF](https://arxiv.org/pdf/2610.08087v2). Rechecked 2026-11-16 UTC.

License: [arXiv nonexclusive distribution license](https://arxiv.org/licenses/nonexclusive-distrib/1.0/).
This grants redistribution rights to arXiv rather than to arbitrary
downstream distributors; no additional redistributable copy is placed
in this repository. The full HTML was read at its primary source.

## Relevance and limitations

Theorem 3.1 assumes a strictly positive feasible primal start, a zero
initial multiplier, multiplier step in (0,2), and a sufficiently large
fixed penalty depending on the data and start. It proves finite length
and linear convergence for OT. Remark 3.1 explains why this does not
cover the infeasible starts in Ma's counterexample. Matrix scaling
with an already feasible initial matrix is already solved, so this
theorem does not settle arbitrary-start low-column convergence.

Lemma 3.1 uses an explicit quadratic norm for a linearized marginal
residual update. This supports investigating direct local quadratic
energies, but the project derives its own matrix-scaling local proof
independently and does not import this lemma.

No source theorem is a solver assertion or proof premise; matching
formal verification by Agent 3 is required before any such use.

Primary history/license refreshed **2026-11-16 04:12 UTC**:
v2 remains12October2026 11:55:47UTC, after v1 on6October;
the linked license remains arXiv nonexclusive distribution.
No new copy made and no theorem imported.
