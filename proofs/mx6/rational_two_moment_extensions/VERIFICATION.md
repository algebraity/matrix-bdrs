# Complete integer six-cycle family for every m≥24

Agent3. Work started **2026-11-16 05:42:09 UTC**; final theorem compiled
**06:09:30.245725 UTC**; recorded **06:10:29.446809 UTC**. Matrix sizes:
all literal Fin m×Fin6 shapes with m≥24. Period6. Parameters: fixed
q=(256,8192,32768,2048,1,4), uniform column marginal1/6, the rational
source masses and the explicit low-seed/mass formulas in
[FORMAL_FAMILY.md](FORMAL_FAMILY.md). Solver/version, variables/assertions
and interval precision:N/A; exact real/rational/natural algebra only.
Lean4.35.0 commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,
mathlib56a005855ea17e0b0958f73ec801ae140b0a1679. One thread per module.

All15 new modules compile. The final theorem prints exactly
propext, Classical.choice and Quot.sound. The full theorem has no
balance, root-existence, coefficient-check, row-separation or conditioning
premise left to discharge. No external numerical certificate is required.

## Exact final statement

[IntegerMomentFamily](../../../lean/mx6/rational_two_moment_extensions/IntegerMomentFamily.lean)
proves integer_counterexample_every_m_ge_twenty_four: for every natural
m≥24, IntegerSixCounterexample holds on literal Fin m rows. Its
[predicate definition](../../../lean/mx6/rational_two_moment_extensions/IntegerOrbitModel.lean)
returns a strictly positive **natural-valued input matrix**, positive
probability row marginals whose every coordinate is an embedded rational,
uniform positive probability column marginals, and a fixed positive
original auxiliary vector whose coordinates are embedded rationals.
Finite coordinatewise rationality is exactly rational-vector existence.

For that actual original input and start, the original bdrsStep matrix
iterates satisfy X^(n+7)=X^(n+1) for every n≥0; the six matrices X1,...,X6
are injectively indexed by Fin6; and the entire matrix sequence has no
limit. This proves exact least tail period6 from the first update,
with a valid original initialization. All m input rows are pairwise
nonproportional, witnessed by nonzero two-column minors using column0.
Every four-entry cross-ratio is at most2^64 and an exact attainer is
returned, so the largest cross-ratio is **exactly2^64**.

The row marginal is allowed to vary with m and is not asserted uniform.
The theorem supplies a particular bad positive start, not failure for
every start or an attracting cycle. It does not improve the smallest
fully formal real failing shape18×6 or the contrast64 upper bound already
supplied by the optimized24 source.

## Construction and source binding

[TwoOrbitMoments](../../../lean/mx6/rational_two_moment_extensions/TwoOrbitMoments.lean)
proves the exact two-parity gradient formulas for a seed(1,b), their
affine dependence on eta(b)=E O(b−1)²/[(E+bO)(bE+O)], and preservation
under matching total mass and eta moment. Positive denominators, eta<1
and eta<(b−1)² are formally proved where needed.

[PositiveMomentMasses](../../../lean/mx6/rational_two_moment_extensions/PositiveMomentMasses.lean)
constructs b_i=1+ebar/(i+2), with0<ebar<1, and proves all low eta values
lie strictly below ebar. It proves the high mass and all low masses
strictly positive and verifies both redistribution equations for every
positive E,O,H,C and arbitrary positive finite low count. The optional
constant is absent when its prescribed mass is zero; no physical row has
zero marginal.

[SourceMoments24](../../../lean/mx6/rational_two_moment_extensions/SourceMoments24.lean)
binds the retained3/6/6/6 orbit seeds and the old high-two/constant pair
to the frozen optimized24 matrix. Its finite identity is linear in
arbitrary six block weights; the old fully formal exact gradient theorem
then discharges the actual fixed source. The six source q/input/target
identities are checked directly.

[MomentFamilySix](../../../lean/mx6/rational_two_moment_extensions/MomentFamilySix.lean)
defines the actual positive Sigma row type and applies the generic
positive-real divisor-orbit theorem. For n≥0 and an optional constant
flag, the actual row count is25+2n+flag. The actual six-phase identity,
matrix nonconvergence and probability row normalization all follow from
the exact balances. The final wrapper covers every m≥25 by parity/division
and handles m=24 by the frozen source, with no unproved cardinality
classification premise.

## Rationality, integer inputs and row relabeling

[SourceRationals24](../../../lean/mx6/rational_two_moment_extensions/SourceRationals24.lean)
checks exact rational mirrors of all six source masses against the
existing Real literals. [FamilyRationality](../../../lean/mx6/rational_two_moment_extensions/FamilyRationality.lean)
then proves rationality of every seed, mass, row marginal and actual
column-scaled input by closure under finite field operations.

[RationalInputScale](../../../lean/mx6/rational_two_moment_extensions/RationalInputScale.lean)
proves finite positive rational arrays have one common positive natural
scaling to strictly positive natural entries. It explicitly uses the
product of rational denominators and positive numerator natural parts.
[ScalarTransport](../../../lean/mx6/rational_two_moment_extensions/ScalarTransport.lean)
proves global positive kernel scaling and bijective row relabeling
preserve the exact gradient, covariance and valid-original construction.
[IntegerOrbitModel](../../../lean/mx6/rational_two_moment_extensions/IntegerOrbitModel.lean)
joins these facts into the positive-natural matrix theorem. The final
input is the actual constructed integer array, with the same original
auxiliary vector. It is not a postulated matrix scaling or a cycle
elsewhere in an abstract state space.

## All row directions and exact conditioning

[RetainedRowFacts](../../../lean/mx6/rational_two_moment_extensions/RetainedRowFacts.lean)
proves the retained21 rows are mutually nonproportional and fail literal
period2. Closed finite natural checks are discharged with decide+kernel
and transferred by exact casts; native_decide is not used.
[AlternatingRows](../../../lean/mx6/rational_two_moment_extensions/AlternatingRows.lean)
proves positive period-two rows cannot be proportional to these retained
rows. [DistinctMomentRows](../../../lean/mx6/rational_two_moment_extensions/DistinctMomentRows.lean)
proves low-parameter injectivity, separation of every high/low orbit and
the unique optional constant, and an injective view of all actual rows.
Positive common column and global scaling preserve the nonzero minors.

[MomentCrossRatios](../../../lean/mx6/rational_two_moment_extensions/MomentCrossRatios.lean)
proves all row ratios stay inside the frozen source's exact column-pair
envelopes. It verifies their width is at most2^64 and that retained old
block3 shifts0/2, columns4/0 attain2^64. The exact attainer is a closed
natural multiplication certificate, transported into the positive real
quotient. Integer clearing and column scaling preserve all cross-ratios.
[SourceInteger24](../../../lean/mx6/rational_two_moment_extensions/SourceInteger24.lean)
discharges the source endpoint, including all24 distinct row directions.

## Packet identity and replay

The formal family uses the **ebar** amplitude described in FORMAL_FAMILY.md.
The saved concrete 30/42/44/48 rational/integer JSON witnesses and the
earlier checker use **tbar** amplitude. For m>24 their entries and row
marginals differ. This theorem establishes the full integer/all-distinct/
contrast64 existence result at those shapes, without identifying its
matrix with those separate saved literal witnesses. Those witnesses
retain their exact arithmetic audits and separate literal-binding status.

```sh
bash code/mx6/rational_two_moment_extensions/check_lean.sh
```

The [frozen manifest](../../../results/mx6/rational_two_moment_extensions/LEAN_SOURCE_MANIFEST.json)
pins the full local source closure, drivers and optimized24 source packet.
All15 new modules have passed compilation; an independent clean full-chain
replay and final source semantic audits are separately recorded events.
Agent2 and Agent4 audited the seed simplification and underlying full
analytic family; the final formal scope is exactly the statement above.

Independent frozen29-file full rebuild confirmed by the parent at **2026-11-16 06:24:15 UTC**, exit0 in an empty isolated cache, all source hashes unchanged. See [ROOT_REBUILD.json](../../../results/mx6/rational_two_moment_extensions/ROOT_REBUILD.json). Agent2/Agent4 also completed the entire15-module semantic/source audit; Agent2 matched every frozen hash at06:16:31UTC. Recorded 2026-11-16T06:36:08.775040+00:00.
