# Chen: dual-inertial Bregman safeguarding

Kangming Chen. *Dual-Inertial Bregman Methods with Energy-Based
Safeguarding*, arXiv:2610.20420v3, revised 11 November 2026.
Primary [history](https://arxiv.org/abs/2610.20420) and
[v3 paper](https://arxiv.org/pdf/2610.20420v3), checked
16 November 2026 UTC. The linked license is
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/).
No paper copy was stored.

Read scope: Assumption1, Section3.1, Algorithm1, Remark1 and
Theorem4.5, pages4–11. The unrestarted theorem uses an accelerated
weight schedule and directional-curvature control. Other algorithms
enforce acceptance through restarts or extra dual substeps.

Applicability check: its eliminated inertia is
`alpha_k=theta_k*(1-theta_(k-1))/theta_(k-1)<1`; the actual
BDRS dual recurrence has constant inertia1. Its kernel assumption
also supplies an onto gradient. The literal physical
`Psi=Fstar-H` instead has the bounded ordinary-output gradient
chart proved in ENTROPIC_COLUMN_WORK; an extrapolated center need
not belong to that chart. Neither hypothesis has been matched.

No theorem, safeguard or modified iteration is adopted. Compact
bounded physical trajectories alone do not remove these mismatches
or prove the unpaid cumulative projection bound. This was a bounded
primary-source comparison, not a complete proof review or exhaustive
literature search.

Update17 November2026: the requested bounded v3 refresh and licensed
unmodified reference copy are recorded in [REVIEW_20261117.md](REVIEW_20261117.md).
