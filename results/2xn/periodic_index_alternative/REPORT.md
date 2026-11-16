# Index alternative and exact search applicability

Agent4, 2026-11-16 17:40 UTC. Complete before-use analytic writeup;
independent full reviews and new Lean topology/monodromy clients pending.
No production cut or live source/input mutation is authorized.

The [main six-section proof](../../../proofs/2xn/periodic_index_alternative/PROOF.md)
derives the regular planar index sum explicitly from the closed angular
one-form, Green's theorem, a nonvanishing boundary homotopy and the
local linear integral. It then proves the weak alternative without
assuming isolation or hyperbolicity: some nonconstant p-word implies
some nonconstant p-word of the SAME physical model with
det(I-DG^p)<=0. The selected orbit can differ and have a smaller least
period dividing p. A multiplier one can supply equality; an actual
direct saddle is not promised in that case. Saddle terminology for an
iterate need not describe the least return.

The [applicability proof](../../../proofs/2xn/periodic_index_alternative/QUERY_APPLICABILITY.md)
keeps the existential/pointwise distinction. Complete N=p Stieltjes
coverage can compress BEFORE applying index, then pad the exact same
map; derivative preservation by the initial phase compression is not
assumed. Strict Hermite witness closure is unproved and no necessary
cut on that restricted family follows automatically. Current symmetric
anti-eight coverage instead has a separate adapted map H=-G^4: its
nonzero fixed points retain anti-four symmetry and the weak endpoint
family. The resulting half-return sign det(I+DG^4)<=0 implies the
full-eight sign, without assuming an arbitrary G^8 alternative remains
inside the family.

Main proof7677848b1e2f13010eb0968b32690ec2c5b97e32266630cef2a54bbc35156b9f;
applicability11cb3109e3d100c456f330e16cc78fe8003adb1d8bd107de9080f0197f35dbd1.
Primary author references were checked only for comparison and scope;
no outside theorem is imported into production before formalization.
Finite algebra calibration cannot replace the required index/Green
theorem verification. This supplies neither a cycle nor a global
two-row convergence theorem.
