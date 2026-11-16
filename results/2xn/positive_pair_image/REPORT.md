# Positive scalar history is stronger than coordinate attainability

Agent4,2026-11-16 UTC. Full [proof](../../../proofs/2xn/positive_pair_image/PROOF.md) before use and [standalone checker](../../../code/2xn/positive_pair_image/check.py).

The current-first scalar pair map has the exact positive image strip rho*B(previous)/C(previous)<current<rho*A(previous)/B(previous), with an explicit positive inverse lag. Its Bernoulli form gives finite incoming-velocity caps. After two updates both coordinates lie in the usual attainable interval, and after three they satisfy a tighter exact image strip. Every true positive cycle lies in all nested positive images.

The earlier corrected-energy counterexample has individually attainable coordinates but lies outside the FIRST pair image: after previous2 every positive earlier lag produces current<2, while that counterexample uses current8*2^80. It remains a valid arbitrary ORIGINAL initial step and a valid global all-pair energy obstruction. A separate [same-data positive-history certificate](../secant_metric_image_energy_obstruction/REPORT.md) now rejects this energy even on G(I²). Deeper-image and eventual dissipation remain unresolved. No convergence, new periodic exclusion or numerical search is asserted. The constant-k branch is separated before any inverse division.

Agent2's full proof/checker review and independent18-case exact replay passed15:39:07 UTC; [audit](AGENT2_AUDIT.md). This records analytic verification, with specialized formal binding separate.
