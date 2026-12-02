# Lean verification of the 5×4 continuation example

`five_by_four_counterexample` uses the exact rational kernel and probability
marginals from the published state certificate. The proof constructs a positive
input matrix and start from a real root of the six-phase shooting equations.
For the original `BDRS.Cycle.bdrsStep` iteration, the matrix sequence has six
distinct phases, least tail period six from iteration one, and no limit.
[Lean theorem](ContinuationFiveFourCounterexample.lean) ·
[State certificate](../../../results/5x4/continuation_six_cycle/interval_certificate.json)

The shooting system has 18 real controls, three free coordinates for each of
six phases. Lean verifies the posterior rounding bounds and the preconditioner
defect with `decide +kernel` and applies the existing finite Newton theorem
in the relative-radius `10⁻²²` box. Column two separates every pair of phases
on that box. The physical equations identify the root with a normalized
projective orbit, and the existing realization theorem passes it to the original
iteration. The generator also checks in exact rational arithmetic that the
shooting box, projected onto the initial current and previous phases, lies
inside the published state box.
[Integer checks](ContinuationFiveFourIntegerChecks.lean) ·
[Root proof](ContinuationFiveFourRoot.lean) ·
[Physical equations](ContinuationFiveFourPhysical.lean) ·
[Data generator](../../../code/5x4/continuation_six_cycle/generate_shooting_lean.py)

`counterexample_for_every_m_ge_five_n_ge_four` applies the existing positive
row and column subdivision results. Its
conclusion covers all ten formerly daggered cells, including the unbounded
row and column ranges. It preserves positivity, probability marginals, all
six distinct phases, least tail period, and nonconvergence.
[Shape theorem](ContinuationFiveFourLifts.lean)

Run the dependency build and axiom audits from the repository root.

```sh
bash code/5x4/check_lean.sh
```
