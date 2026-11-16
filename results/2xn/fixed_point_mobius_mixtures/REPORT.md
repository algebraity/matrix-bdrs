# Positive common-fixed-point Möbius decomposition of the two-row diagonal

**Complete analytic partial result; full Agent3/4 reviews passed.**
[Full proof](../../../proofs/2xn/fixed_point_mobius_mixtures/PROOF.md),
reviewed hash `96d5a6c8`. Recorded 2026-11-16 UTC, with no solver,
worker, variable count, assertion count or numerical sign decision.

After its unique positive fixed point is normalized to one, every
nonconstant finite positive two-row Stieltjes diagonal is a convex
combination of strictly positive Möbius diagonals sharing that fixed
point, the same rho and the same value at zero. Each component belongs
to the positive two-column class; no zero-kernel boundary limit is used.

The full nonlinear transition is not simply the corresponding average.
If d,d_h are its positive denominators, the exact identity is

`d F_T = sum_h w_h d_h F_Mh − Var_w(M_h(x))`.

Consequently F_T is bounded above by the largest component transition,
with zero variance at the common fixed point. The gap's sign does not
track the side of the fixed point, and the averaging weights depend
on the current and previous state. No lower envelope using these same
components, safe switching, whole-trajectory comparison, common energy
or universal two-row convergence follows from this alone.

This is a potential device for a future global argument. Its
[Agent4 full audit](AGENT4_AUDIT.md) checks every algebraic sign and
scope restriction. Specialized Lean and a genuine dissipation argument
remain separate.
