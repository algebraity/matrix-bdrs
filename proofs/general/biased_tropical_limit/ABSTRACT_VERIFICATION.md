# Conditional abstract affine-return certificate

Agent3, 2026-11-16 UTC. This is an ABSTRACT normed-space certificate,
not a specialized positive-matrix or tropical witness. The full
[before-code route](FORMAL_CONTINUATION_ROUTE.md), hash `64040301…`,
received complete root/Agent2/Agent4 mathematical and installed-API
reviews before implementation. Only its finite-prefix, operator,
return-ball and scalar-budget layers are implemented here.

The main theorem is
`BDRS.TropicalCertificate.DerivativeData.exists_unique_return_center_attractor`
in [ReturnBallContinuation.lean](../../../lean/general/biased_tropical_limit/ReturnBallContinuation.lean).
For an arbitrary complete real normed space E it takes the explicit
`DerivativeData E` certificate described below and proves existence of
z with

    norm(z-center0)<=radius/2, f^[period](z)=z,
    EVERY initial-ball p-return history tends to z,
    and z is the ONLY p-return fixed point IN that ball.

The iterates in the convergence assertion are `(f^[period])^[n]`, not
the whole one-step history tending to a single point. No least-period,
phase-distinctness or positive-matrix conclusion is part of this top.

## Explicit assumptions and derived properties

`PrefixData E` contains ONE actual function f, finite phase centers c,
continuous linear comparison factors A_n and a positive period p.
The affine comparison stage is exactly

    g_n(x)=c_(n+1)+A_n(x-c_n).

Its finite local hypotheses are positive initial radius r, nonnegative
operator bound B and value error e0, closed phase radius R, cyclic
center c_p=c_0, the literal ZERO ordered product of A factors, and:

* norm(A_n)<=B for n<p;
* norm(f(x)-g_n(x))<=e0 for EVERY x in its specified closed phase ball;
* B^n*r+e0*S_n<=R for every n<=p, where S_0=0 and S_(n+1)=B*S_n+1;
* e0*S_p<=r/2.

`DerivativeData E` adds ONE actual derivative function df(x), a
nonnegative derivative error e1, and on the SAME phase balls:
`HasFDerivAt f (df x) x`, norm(df x)<=B,
norm(df x-A_n)<=e1, and the explicit finite product-error budget
P_p<=1/2, where P_0=0 and P_(n+1)=B*P_n+e1*B^n.

Return invariance, Lipschitz contraction and attraction are NOT fields
of either structure. They are derived. There is no freely chosen
phase-dependent actual map: every stage refers to the SAME f and df.
The uniform local error/derivative hypotheses are substantive and
remain EXPLICIT in this abstract result.

## Full source semantics

| Module | Kernel-checked role |
| --- | --- |
| `AffineReturnPrefix` | The actual n-prefix stays in its phase ball before the local estimate is used. Actual-to-affine prefix error is at most e0*S_n. The affine return is constant because c_p=c_0 and its ordered operator product is zero; hence the actual p-return maps the initial ball into its half-radius ball. |
| `AffineReturnDerivative` | Telescopes two ordered operator prefixes with bound P_n. Chain rule at the already verified actual prefixes yields the actual return derivative and norm at most 1/2. Convex mean-value calculus derives return Lipschitz factor at most 1/2 on the entire closed initial ball. |
| `ReturnBallContinuation` | The closed-ball subtype is complete and nonempty. Its DERIVED contracting self-map has a unique fixed point in that ball; every initial-ball return sequence, including the exact center, converges to it. The fixed point lies in the half-radius subball. |
| `EffectiveReturnBudgets` | Proves S_6(n)=(6^n-1)/5 and P_B,e(n)=n*B^(n-1)*e for n>0. The reviewed small-radius/value conditions imply every prefix domain budget. Exact positive scalar power inequalities supply the value and derivative budgets. |

The source does not assume itinerary persistence and then apply its
local hypotheses circularly. The actual current prefix is proved to
belong to its known phase ball before the next bound is used. The
comparison affine maps are globally defined algebraic expressions;
their derivatives are fixed factors, so there is no omitted
evaluation-point error in the derivative-product estimate.

The installed `Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le`
and `ContractingWith.fixedPoint` / `tendsto_iterate_fixedPoint` APIs
are used with their convexity, completeness and nonemptiness
hypotheses proved. No new axiom or numerical test is involved.

## Frozen closure and verification gates

[ABSTRACT_LEAN_SOURCE_MANIFEST.json](../../../results/general/biased_tropical_limit/ABSTRACT_LEAN_SOURCE_MANIFEST.json)
has SHA
`405b3169d25a1fdc5d3fdc473524f8c33ecf9773d4d456a33cb0c74c6cc10aee`:
four new modules/418 lines, eleven pinned files, three local edges and
twelve advertised tops. The canonical driver is
[check_abstract_lean.sh](../../../code/general/biased_tropical_limit/check_abstract_lean.sh).
All four modules passed serial incremental compilation with standard
three axioms only.

Agent3's independent full canonical empty-project-cache rebuild PASSED
at `2026-11-16T23:57:33.740594–23:57:48.107034 UTC`; owned handle
`11471` was consumed with actual exit zero. The private cache is
`.work/agent3-tropical-abstract-cold-isolated`, with unique log
`.work/agent3-tropical-abstract-cold.log`. The receipt
[AGENT3_ABSTRACT_LEAN_REBUILD.json](../../../results/general/biased_tropical_limit/AGENT3_ABSTRACT_LEAN_REBUILD.json)
checks all eleven main/copied hashes, four ordered zero exits/nonempty
objects and all twelve axiom reports/tops exactly the standard three.
Agent2's complete four-body/hash gate also passed at
`2026-11-16T23:58:34.451334 UTC`, and Agent4's at
`2026-11-16T23:58:41.696279 UTC`, without another compiler.

Root independently completed the whole four-module canonical
empty-project-cache rebuild at
`2026-11-17T00:00:29.195998–00:00:44.558283 UTC`; owned handle `7905`
was consumed with actual exit zero. All eleven main/copied pins,
four ordered zero exits/nonempty objects and all twelve axiom
reports/tops exactly the standard three passed. Root's complete
four-body source/semantic review also passed. The authoritative
[ROOT_ABSTRACT_FINAL_GATES.json](../../../results/general/biased_tropical_limit/ROOT_ABSTRACT_FINAL_GATES.json)
books both independent whole builds and all root/Agent2/Agent4 gates.
The abstract layer's required formal gates are now CLOSED. Its scope
remains conditional as stated above; no further cold build is needed.

All one hundred prior rank-two and eighty-five prior two-row pinned
bytes remain unchanged. The actual softmax/C1 derivations, physical
branch/witness constructor, phase/least-period/rank preservation,
dyadic physical data and SAME-original center binding remain separate
PENDING specialized clients. Neither a physical witness nor an actual
positive-matrix counterexample/convergence theorem is supplied here.
The sole guidance query's raw unverified UNSAT proves none of those
missing hypotheses or conclusions. No further solver or period series,
numerical calibration, production edit or README change is made.
