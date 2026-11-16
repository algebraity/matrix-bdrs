# Exact central damping form

2026-11-16 UTC. Complete analytic proof and finite exact calibration;
independent reviews and specialized Lean binding pending.

The actual two-row logarithmic recurrence is exactly a discrete
oscillator with a restoring force and a central damping term. The
restoring force has the sign of displacement from the unique balanced
state. The damping work is at least `gamma0*w²`, uniformly in state,
with `gamma0=2sqrt(kmin*kmax)/(kmin+kmax)>0`.

For equal row masses the force is strictly increasing and the damping
is odd. For arbitrary positive row ratio the damping has a precise
shifted form; its zero-centered difference still has positive work.
The proof also records the exact common-measure differential coupling
between the balanced force and the damping coefficient.

Multiplying the recurrence by the central velocity gives an exact
kinetic work balance. A hypothetical nonconstant cyclic word must have
strictly negative restoring-force central circulation, balanced by
strict damping. This is a reformulation, not a proof that the required
circulation is impossible. The unresolved term is a central quadrature
of the restoring force, whose sign is not a potential-difference law.

The [full proof](../../../proofs/2xn/central_damping_form/PROOF.md)
preceded the [standalone checker](../../../code/2xn/central_damping_form/check.py).
Its [exact replay](exact_check.json) passed at
16:42:36.399236–16:42:36.440980 UTC: 30 moment/force and physical-coupling
controls, 270 actual transition quadratics, 20 derivative-square bounds
and nine polynomial work identities. All arithmetic was rational;
there was no numerical integration or solver. The
[source manifest](SOURCE_MANIFEST.json) pins the artifacts.

No Lyapunov inequality, excluded nonconstant period, actual divergent
input or global two-row convergence theorem is established. The same
physical measure defines all force and damping coefficients; they
cannot be treated as independent functions. No live query was changed.
