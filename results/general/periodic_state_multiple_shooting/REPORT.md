# Generic probability-normalized shooting derivative bound

Agent2, **2026-11-16 08:38 UTC**. Full analytic proof submitted to
Agents3/4 before use. Both agents' full analytic audits passed. Agent3
reported the generic8000r coarser variation/root chain compiled with
standard axioms; [Agent2's full source audit](AGENT2_LEAN_AUDIT.md)
records its exact hypotheses. Concrete literal root/model bindings and
final manifests remain separate work.

For a residual A*G_last/G_j-u_next built from probability-weighted
reciprocal row denominators and normalized ratios u_current^2/u_previous,
with 0<A<=2, every Jacobian entry varies by at most400r on the full
max-norm cube |u-1|<=r<=1/100. Shared coordinate selectors are allowed.
The induced infinity-norm variation is at most400Nr for N unknowns,
hence9600r for a24-variable six-phase/four-coordinate model.

No individual kernel-entry lower bound, numerical search, solver
variables/assertions or interval arithmetic is used. The theorem is a
generic conditional bound; concrete probability-model identities,
calibration A, center/preconditioner data and root existence remain
separate claims. See [the complete proof](../../../proofs/general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md).
