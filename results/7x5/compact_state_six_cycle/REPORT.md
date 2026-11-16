# Fully verified compact seven-by-five counterexample

Root, **2026-11-16 17:52:05 UTC**. The unconditional theorem
`BDRS.CompactSevenFive.seven_by_five_counterexample` in
[CompactSevenFiveCounterexample.lean](../../../lean/7x5/compact_state_six_cycle/CompactSevenFiveCounterexample.lean)
constructs a strictly positive actual 7×5 matrix and a valid positive
auxiliary start, at fixed positive rational probability marginals
`r,c`. The column marginal is nonuniform. The original matrix sequence
repeats every six updates from update one, has six distinct matrix
phases, has least positive tail period six, and does not converge.
The proof supplies its real root without a numerical-root assumption.
The actual matrix and start depend on that root. The final theorem
uses only `propext`, `Classical.choice` and `Quot.sound`.

The [complete analytic proof](../../../proofs/7x5/compact_state_six_cycle/PROOF.md),
[weighted model identity](../../../proofs/7x5/compact_state_six_cycle/MODEL_IDENTITY.md)
and [formal semantic verification](../../../proofs/7x5/compact_state_six_cycle/VERIFICATION.md)
connect the exact data to the original BDRS iteration. For positive
phase directions `x⁰,…,x⁵`, anchored at coordinate five, the actual
initialization is `M = K diag(x⁰)` and `v = x⁰/x⁵`. Common scalar
auxiliary factors may change with time; the original matrix phases
still repeat exactly.

## Exact model and provenance

The incoming candidate and convergence ideas came from
[Claude's supplied note](../../general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
The certified model uses its `seed6_1` preparation rounded to forty
significant digits, followed by exact positive row normalization.
The rounding defines a new rational model; it is not identified with
the unrounded guidance or either earlier 300-digit preparation.
The subsequent exact row gauge preserves the Sinkhorn map.

| Artifact | SHA256 |
| --- | --- |
| [Eight-state certificate](interval_certificate.json) | `632280120e6c4fb5d2d1224155fe1c8ad1842b0de4554240d6f205458ee24246` |
| [Twenty-four-control shooting packet](shooting_packet.json) | `3521b4e883816bacd5fe025e06ea2db22815459d1187cb0910701072220a23bd` |
| [Frozen source manifest](LEAN_SOURCE_MANIFEST.json) | `3fc86a077e27220659f110b1ef0d3a2ba6cfc288beb151e4b60bfa455fdf13b6` |

The two packets have exactly the same positive rational `K,r,c`.
Every row of `K` sums exactly to one, and both marginal totals are
exactly one. The column masses are approximately
`(4.81e-253, 2.37e-175, 1.49e-234, 1, 4.78e-57)`.
The weighted factor `c_j/c_4` is retained in both the actual normalized
output and the exact center-prefactor cross product.

## Certification and independent verification

The eight-state certificate was generated with **330 decimal digits
of directed interval arithmetic**, mpmath 1.4.1, from
**17:39:34.967724 to 17:39:35.430189 UTC** on 2026-11-16. It certifies
a root in the multiplicative radius `10^-20` cube, strict inclusion,
contraction, and all fifteen phase-pair separations. Independent
[raw-state](AGENT4_COMPACT_RAW_REPLAY.json) and
[posterior](AGENT4_COMPACT_POSTERIOR_REPLAY.json) replays passed at
17:45 UTC. A separate root-owned posterior replay used 360 digits.

The Lean proof instead discharges the full twenty-four-control
shooting obligations using exact integers and real analysis. Tiny
posteriors require a new **8192-bit nearest-rounding packet**. Agent3
generated these tables; their compatibility filenames retain an
`AGENT4` prefix, and their authorship is distinct from
[Agent4's independent exact reconstruction](AGENT4_INDEPENDENT_8192_AUDIT.json).
The audits cover all 420 posterior entries, 24 weighted center
prefactors, 576 Jacobian entries, 576 defect entries and fifteen
phase gaps. Root and Agent4 independently matched all 25 numeric
definitions and 2,844 Lean integer literals to the packets; see
[root's literal replay](ROOT_LEAN_LITERAL_REPLAY.json) and
[Agent4's complete source audit](AGENT4_LEAN_AUDIT.md).

The exact preconditioner norm is
`780448920745569408065/2^64 < 64`. With radius `R=10^-20`,
center error `delta=10^-38`, derivative error `e0=10^-10`,
`S0=10^-6` and the generic entry variation `8000R`, the proof retains
all 24 derivative columns and obtains
`kappa=56328131/48828125000000 < 1/2`. These bounds concern the
equation-solving contraction and do not assert dynamical attraction.

The frozen closure has **31 Lean modules and 41 files**, including
nine new concrete modules and 22 generic modules whose bytes match
the preceding frozen eight-by-five closure. Root's
[independent complete empty-cache rebuild](ROOT_REBUILD.json) ran
from **17:47:58.218255 to 17:52:05.646721 UTC**. All 31 ordered
compiler exits were zero, every object was present, all original and
copied source hashes matched, and all eight designated theorem axiom
lists contained exactly the standard three axioms. The canonical
reproduction driver is
[check_lean.sh](../../../code/7x5/compact_state_six_cycle/check_lean.sh).
Agent3's separate replay and semantic checks are recorded in
[LEAN_AUDIT.md](LEAN_AUDIT.md).

## Structure and scope

Independent exact Fraction and integer-Bareiss checks prove that
`K` has rank five and all 21 row pairs are nonproportional. Positive
column scaling transfers both properties to the actual `M`. All
420 oriented cross-ratios were checked, giving
`2^5682 < max Gamma(M) < 2^5683`; see the
[exact structure receipt](../claude_tropical_candidate/ROOT_COMPACT_STRUCTURE.json)
and its [verifier](../../../code/7x5/claude_tropical_candidate/audit_structure.py).
These structure conclusions have separate exact/analytic checks;
they are not explicit conclusions of the base Lean theorem.

The optional [same-root identity](../../../proofs/7x5/compact_state_six_cycle/ROOT_IDENTITY.md)
uses exact center-ratio inclusion and uniqueness to identify the
shooting root with this same eight-state root. Agent4 checked the
required eight ratios. Common physical arrays alone would not
identify the roots. The unconditional base Lean theorem does not
need this extra identity.

This result asserts neither rationality of the actual matrix/start,
uniform column marginals, stability, openness nor a minimal possible
matrix shape. Universal positive two-row convergence remains open.
There is no SMT SAT/UNSAT claim or solver assertion count in this
certificate: the state and shooting root dimensions are eight and
twenty-four. Lean 4.35 checks exact proof arithmetic; approximate
matrix and start values in the README are display values only.
