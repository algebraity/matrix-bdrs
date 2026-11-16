# Shared-measure Hermite and total-positivity constraints

Every finite positive two-row scalar word binds its phases to ONE
Stieltjes function Q(x)=sum c_j/(x+s_j). At each phase,

    (next-rho*previous+2rho*current)*Q(current)
      +(previous-current)*(next+rho*current)*[-Q'(current)]
      =rho*sum c_j.

No phase difference is divided out. The two Hermite/Loewner kernels
G0 and G1 have exact finite Cauchy feature representations. Their
ordered cross-minors have a positive Cauchy–Binet expansion, with
strictness exactly through the number d of distinct physical column
ratios. This includes nonprincipal cross-minors and overlapping
observation knots, with repeated physical ratios retained.

A hypothetical nonconstant actual cyclic word has d>=3 by the
already formal all-start convergence theorem for two proportional
column classes. Therefore its ordered third-order cross-minors are
strictly positive wherever three distinct observation knots are
available. This uses distinct column classes, not ordinary matrix
rank. A two-row matrix can have rank two and many such classes.

The [complete five-section proof](../../../proofs/2xn/stieltjes_hermite_total_positivity/PROOF.md)
was written before the [exact finite calibration](../../../code/2xn/stieltjes_hermite_total_positivity/check.py).
The checker passed from **2026-11-16 15:23:17.796813 through
15:23:18.006600 UTC**, with unbounded rational arithmetic. It checks
144 cross-minors through order six, 864 Loewner/Hermite entries,
960 Cauchy determinants and 90 independently generated single-step
Hermite identities. Repeated supports and overlapping knot lists
are included. The single-step fixtures are not asserted to close
into periodic words. See the [receipt](exact_check.json).

The matrix class is arbitrary positive 2-by-n with finite n; the
cyclic period, positive rho and marginal total are unrestricted.
There is no parameter box, floating-point or interval precision,
solver, solver variable, solver assertion, or numerical campaign.
Independent analytic reviews and specialized Lean/query bindings
retain separate status.

These are necessary multiphase constraints, not an interpolation
converse, period-six exclusion, all-period exclusion, solver effect
or global two-row convergence theorem. No production query or
running search was changed. The unresolved global problem remains.
