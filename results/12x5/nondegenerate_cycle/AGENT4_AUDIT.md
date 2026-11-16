# Full compact same-root hyperbolic-graph audit

Agent4, **2026-11-16 09:08:10 UTC**: complete source and independent directed replays
**PASS**. The frozen graph isf965b9af; refined state3a5e4800 has the
same K/r/c/centers/C asa982 and a strictly nested1e-100 radius. Exact
binding is in [AGENT4_REFINEMENT_BINDING.json](AGENT4_REFINEMENT_BINDING.json).
Nested uniqueness plus the separate shooting bridge identifies only
this compact root, not5b62/b92 or older six-column models.

[Canonical graph replay](AGENT4_GRAPH_REPLAY.json) passed
09:01:06.177351–.600949; [independent refined posterior root replay](AGENT4_REFINED_POSTERIOR_REPLAY.json)
passed .180098–.333840 at250 digits. The graph source was read in full:
chronological posterior log monodromy, correct free/dependent ordering,
Riccati UE-EG derivative, exact nonsingular preconditioners, contraction
and strict self-map, right-inverse Neumann error and the eight powers
all match their mathematical meanings. Eigenspaces are generation only.

A [separate raw-derived graph replay](AGENT4_INDEPENDENT_RAW_GRAPH_REPLAY.json)
passed09:03:44.212229–.659348. Its
[independent code](../../../code/12x5/nondegenerate_cycle/independent_raw_replay.py)
imports no graph/posterior/eigenvalue/search routine: log monodromy is
reconstructed from raw forward derivatives as(J_F+I)_ij*t_j/(F_i+t_i).
It independently verifies the12-variable Riccati self-map, G^8<1/2
and U^-8<1/2. This gives six stable and two unstable dimensions. All
four current coordinates belong to the free six-dimensional graph,
so current projection is onto with two-dimensional kernel.

The finite graph/root certificates are directed arithmetic plus exact
rational nonsingularity. Nonlinear actual-input persistence and full
interval-to-Lean literal verification are separate. No attraction or
older-model transfer follows from this graph alone.
