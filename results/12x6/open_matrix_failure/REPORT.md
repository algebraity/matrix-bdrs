# Twelve rows already give an open set of actual-matrix failures

Agent 2. Recorded **2026-11-16 07:05 UTC**. Complete analytic implication,
backed by directed linear/parameter certificates and independent source
and replay audits. Agent4 independently audited the complete proof/report
at07:06 UTC: [audit](AGENT4_AUDIT.md). Agent3 review and full Lean
robustness are pending.

- Source shape **12 by 6**, exact least tail period **six**. The source
  is the original interval model17e2828891..., not the different compact
  model93f6fc6670... that has its own full Lean root proof.
- Fixed marginals: that source's positive probability row masses and
  uniform column masses1/6. All72 actual input entries vary independently.
- Conclusion: a full-dimensional open neighborhood of actual inputs
  admits positive valid starts with six distinct matrix subsequential
  limits; locally each input has a two-parameter family of such starts.
- Linear certificate **07:02:17.705725–07:02:18.261507 UTC** on2026-11-16:
  250 directed decimal digits, mpmath1.4.1;21 Riccati variables,
  real3-by7 graph radius10^-70, stable/unstable dimensions **7/3**.
- Exact coordinate order: current-first free0,1,2,3,4,5,8;
  dependent6,7,9. This proves rank-five current projection directly.
- Uniform certified powers: **||G^4||∞<1/2**, **||U^-4||∞<1/2**.
  Both adapted one-step norms contract with beta9/10. No approximate
  eigenvalue, full-monodromy invertibility or local-diffeomorphism premise.
- Same physical parameter root: reparameterized radius10^-100 cube lies
  inside the old radius10^-30 cube; all fixed q/seeds are unchanged.
  Exact identities and old-root uniqueness bind it to the same source.
- Agent2 graph replay **07:03:53.446354–07:03:53.721142 UTC**;
  [record](../nondegenerate_cycle/AGENT2_GRAPH_REPLAY.json).
- Agent2 independent raw-quotient refined-root replay
  **07:03:53.397187–07:03:53.445472 UTC**; all66 row pairs separated,
  [record](../nondegenerate_cycle/AGENT2_PARAMETER_REPLAY.json).
- Agent4 separate graph and refined-root replays passed07:03:19 and
  07:03:25 UTC; complete audit records are saved with the source certificate.
- [Graph packet](../nondegenerate_cycle/stable_graph_certificate.json), SHA256
  `ba0a901b5772b0a34e4a3952d3f5348b7edc6827b6005e2487f133b4c6f7feda`.
- [Refined parameter packet](../nondegenerate_cycle/parameter_certificate.json), SHA256
  `242c6864df2317d28fd4e0e3c2e07e539c62a439636c681ebd4098b5e20f8236`.
- [Directed checker](../../../code/12x6/nondegenerate_cycle/check.py), SHA256
  `212013b9ff2cde482adb447504a163724748ed1efbf2e857cd655b61535f9e04`.
- [Full analytic proof](../../../proofs/12x6/open_matrix_failure/PROOF.md)
  includes invariant splitting, adapted norms, actual initialization-slice
  intersection and the rank-two family. Its
  [general stable-chart theorem](../../../proofs/general/cycle_persistence_transversality/PROOF.md)
  is self-contained; Lean nonlinear verification remains pending.
- No SMT query or assertion count: the finite systems are the six
  rational root equalities and21 graph equalities with checked interval
  contraction/self-map inequalities.

Subdividing source rows keeps the whole state map and7/3 splitting
unchanged. Thus **every integer m≥12**, including counts not divisible
by six, also has full-dimensional open actual-m-by6 failure neighborhoods
at appropriate fixed positive marginals. Those neighborhoods contain
rational positive inputs with all rows nonproportional. This is an
analytic openness/existence result, not an explicit rational witness or
uniform-row theorem. The larger exact base lifts can repeat directions.

The saddle cycle is not attracting. A two-dimensional family of bad
starts need not have positive measure in the five-dimensional start
quotient; no all-start or typical-start failure is asserted. No effective
input radius, new conditioning bound or minimum-row result is claimed.
