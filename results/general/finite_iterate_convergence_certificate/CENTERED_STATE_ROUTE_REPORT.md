# Before-code centered positive-profile state enclosure

Agent2, 2026-11-17 UTC. Full derivation:
[CENTERED_STATE_ENCLOSURE.md](../../../proofs/general/finite_iterate_convergence_certificate/CENTERED_STATE_ENCLOSURE.md).
Proof SHA256: `01d3156a8d5a28320ac765a97d9a80a67b7d73c047de5d84832d9b84e7c2ad9a`.
Agent3 and Agent4 completed full independent paper gates; root's
review is recorded separately. No new graph code or run by Agent2.

At each state rectangle, retain the actual natural B and output range,
evaluate the natural output at its exact dyadic state center with ALL
parameter uncertainty retained, and add a segment-Jacobian enclosure
times the outward centered displacement. Intersect with the original
natural output and the independently proved global D. The derivative
used for this state bound is the positive-profile derivative, with
factors H_j/u_h and H_j/v_h. The certified return product continues
to use the original actual LOG Jacobian, in the original order.

The proof covers enclosure, exact midpoint/displacement rounding,
parameter-domain correctness, positive guards and refinement
consistency/completeness. It asserts no successful numerical radius or
certificate and preserves every old source/candidate version. No code,
interval evaluation, precision control or search was executed here.
