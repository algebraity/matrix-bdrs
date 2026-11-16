# Agent2 complete compact ten-by-six Lean semantic and literal audit

**2026-11-16 09:35 UTC — semantic/source audit: PASS.** All nine
new concrete modules and their generator were read completely.
Agent3's complete31-module canonical replay passed, with the final
top object at **09:35:49.601313 UTC**, standard axioms. Its immutable
manifest is pinned below. The coordinator's fresh independent
compilation is a separate event.
No duplicate compiler was started for this audit.

## Exact data and physical equations

The numerical source only proposes phase centers and C. The actual
model uses positive integer kernel/input tables, exact rational row
masses, c=1/6 and exact normalized probabilities. IntegerChecks
kernel-reduces every positivity, mass sum, input cross-product,
posterior product/sum,512 rounding, H bound, calibration, center
matrix and phase-gap assertion. No unchecked imported JSON or
numerical inverse is a theorem premise.

The independent
[literal parser](../../../code/general/periodic_state_multiple_shooting/verify_lean_literals.py)
extracts all23 numeric definitions and4495 integer literals using
safe AST parsing, without importing the emitter. Every value matches
the separately audited rounding6d99fce5 and center56b324b1 packets.
Replay **09:33:59.641158–09:33:59.692096 UTC** is in
[AGENT2_LEAN_LITERAL_CHECK.json](AGENT2_LEAN_LITERAL_CHECK.json).
The source Data hash is
`a87ab18b3b4e2484ea6b36fd3415f4b35b9f3194d8633316593f2fdcbf9450f0`.

Probabilities proves the actual p=K*z/(Kz), W=r*p/H,
H=z*gradient and exact prefactor identities, including positivity
and all probability sums. Rounding transfers the kernel-checked
512-bit/H enclosures to |p-phat|,|W-what|<=2^-48 and
|A-1|<=10^-38. The positive lower H bound correctly validates
every division; no posterior lower entry is silently clipped.

## Controls, center and complete root

Rows=Fin10, Cols=Fin6, Times=Fin6, Controls=Fin30. The free column
index is modulo5 and time is integer division by5. The fixed anchor
is column5, and slot(t,j)=5t+j. Previous means t-1 in Fin6; next
means t+1. Data uses wa=last-column weights and wb=output-column
weights. SelectorCheck's finite identity is exactly the complete
all-selector center derivative, including signs and all shifts.

CenterBounds identifies the real C/J/E with the integer scales
L,L^2,L^3, bounds induced C by128 and defect by10^-6, and proves
the actual center ENTRY error <=10^-10. The generic estimate is
4delta+280epsilon. Root uses the full thirty-column factor and
the8000r variation theorem; its contraction upper bound is
3378907/2441406250000<1/2. All generic probability, calibration,
radius, displacement and strict-self-map hypotheses are discharged.
The inherited generic finite-Newton chain proves existence and
preconditioner injectivity; no root or interval premise remains.

## Actual original counterexample and precise scope

Physical proves exact row/column denominator cancellation and
normalizes the actual Sinkhorn map by column5. A shooting zero
therefore satisfies all six actual phase equations. The control
cube implies every phase is positive, anchored at one, with every
pair separated by coordinate0.

Counterexample uses the CURRENT-first positive state map, previous
phase t-1, timeOf=n modulo6, and proves the complete iterate formula
for all natural n. The generic original-realization theorem then
constructs M=K diag(x0), v=x0/x5, with all original updates and
positive scalar normalization factors. The six matrix tail phases
are distinct; every positive tail period is at least six, and no
matrix limit exists.

The top `BDRS.CompactTen.ten_by_six_counterexample` is unconditional
for positive actual M/start, the fixed positive probability r and
uniform c6. It is existential in the real root-dependent M/start.
It does not explicitly include rank6, ten row distinctions,
rational/integer actual inputs/starts, the sharper control-root
displacement, identity with the92e2 state root, stability/openness,
or every larger shape. Those exact/analytic consequences have their
separate audits. It does not identify the compact physical data
with the earlier037d72 model.

The full independent physical/calibration audit and both250-digit
state replays are in
[AGENT2_SHOOTING_AUDIT.md](AGENT2_SHOOTING_AUDIT.md).
The inherited generic Newton/shooting/center/rounding and original
realization dependencies were read in earlier complete audits;
the five-column frozen source files were not changed by this chain.

## Final frozen file check

All38 files in [LEAN_SOURCE_MANIFEST.json](LEAN_SOURCE_MANIFEST.json)
matched independently at **09:38:57.167632–09:38:57.177969 UTC**;
see [AGENT2_FROZEN_MANIFEST_REPLAY.json](AGENT2_FROZEN_MANIFEST_REPLAY.json).
Manifest SHA256:
`bcf3f75c80d84e9b286c0a21ae242d991ab8904710652c43c9da8c24a3854f09`.
It pins31 Lean modules and the supporting finite data/drivers, with
Lean4.35.0, mathlib56a005855ea17e0b0958f73ec801ae140b0a1679 and only
propext, Classical.choice and Quot.sound. No custom axiom, admitted
root or interval premise occurs in the final top.
