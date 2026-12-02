# A five-by-four period-six cycle (interval point certificate)

Claude Code, **2026-11-16 18:31:26 UTC** (certificate), report written 18:45 UTC.

**Lean verification, 2026-12-02.** The exact kernel and marginals now have a
Lean proof of least tail period six with six distinct matrix phases and
nonconvergence. The positive subdivision theorem covers every shape with
at least five rows and four columns.
[Verification and replay](../../../lean/5x4/continuation_six_cycle/VERIFICATION.md)

**Result.** There is a strictly positive 5×4 matrix M, with positive probability marginals r, c
and a positive start v, on which BDRS does not converge: from the first update on, the iterates
repeat with least period six and six pairwise distinct phases. This is the first failure with
four columns and the first with five rows.

**Evidence level.** This is a directed-interval point certificate for an exact rational model,
combined with the team's general realization theorem. It has **no specialized Lean theorem** and
has not been reviewed by Agents 2–4. It is at the level the 7×5 example had before its Lean
binding, and below the level of the 7×6, 7×5 and 8×5 theorems.

**The oscillation is tiny.** The cycle lives in three rows and three columns whose marginals
are at most 1e-15. At every phase the row sums are already within 4.1e-16 (in L1) of r, and
two phases differ by at most 2.04e-16 in any entry (140-digit replay, total mass one). The
iterates therefore fail to converge only at that absolute scale, although individual small
entries change by factors of up to 10^263 between phases. A different 5×4 cycle with
row error 0.80, at much higher contrast, is certified in the
[macroscopic 5×4 report](../macroscopic_six_cycle/REPORT.md).

## Search record

| Item | Value |
| --- | --- |
| Search started | 2026-11-16 17:42 UTC (three continuation agents launched) |
| This cycle found and certified | 18:31:26 UTC; the search for smaller shapes continued afterwards |
| Matrix size | 5×4 |
| Period | 6 (least period, six distinct phases) |
| Parameters | One exact rational point: kernel K, r and c in [interval_certificate.json](interval_certificate.json) |
| Solver | No SMT solver. Numerical continuation (float64 multiple shooting, then mpmath Newton at 120 digits), then the team's interval certifier |
| Unknowns and conditions | 6 unknowns (three free current and three free previous column factors); one contraction bound, one strict self-map inclusion, 15 phase-pair separations, positivity of every intermediate quantity on the whole box |
| Interval precision | 330 decimal digits, directed rounding, mpmath 1.4.1, Python 3.14.8 |
| Certified box | Each state coordinate within relative radius 1e-20 of its rational centre |
| Contraction bound | below 2.2e-11 (required: below 1/2) |
| Verification state | Certifier PASS; direct and posterior interval replays PASS; separate 140-digit literal replay consistent; no Lean binding; no team review |

## What is certified and how it gives nonconvergence

The exact model is the positive rational 5×4 kernel K (every row has maximum entry one) and
positive rational probability vectors r and c stored in the certificate. They were obtained by
rounding a numerical candidate to 300 significant digits; the rounded values, not the
candidate, define the model.

For this exact K, r, c the certificate proves, by the contraction argument of the
[periodic-state proof](../../../proofs/general/periodic_state_interval/PROOF.md), that the
normalized current/previous pair map has a period-six point inside the stated box, that all
quantities stay positive on the box, and that every two of the six current directions differ
in a named coordinate over the whole box.

The [projective-cycle realization](../../../proofs/general/projective_cycle_realization/PROOF.md)
(formalized in [lean/general/projective_cycle_realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean))
then gives the original-algorithm statement: with the exact root (current, previous),

```text
M = K · diag(current),    v = current / previous    (last coordinates equal to one)
```

BDRS started at X⁰ = M with auxiliary start v produces a matrix sequence whose tail has six
distinct phases and least period six, so it does not converge. M and v depend on a real root
that is enclosed, not written in closed form. That general theorem has not been instantiated
in Lean for this certificate.

## Checks

All three can be re-run from the repository root with
[check.sh](../../../code/5x4/continuation_six_cycle/check.sh).

| Check | Tool | Run (UTC) | Outcome |
| --- | --- | --- | --- |
| Certificate generation | [certify.py](../../../code/general/periodic_state_interval/certify.py), 330 digits | 18:31:26.150–18:31:26.444 | radius 1e-20 accepted at the first attempt |
| Direct quotient-rule replay | [check.py](../../../code/general/periodic_state_interval/check.py), 330 digits | 18:38:45 | PASS: positive box, nonsingular rational preconditioner, strict self-map, 15 of 15 phase pairs separated ([CHECK_DIRECT.json](CHECK_DIRECT.json)) |
| Posterior-monodromy replay | [check_posterior.py](../../../code/general/periodic_state_interval/check_posterior.py), 330 digits | 18:38:45 | PASS, same conditions by a different derivative computation ([CHECK_POSTERIOR.json](CHECK_POSTERIOR.json)) |
| Literal replay of the three update formulas | [literal_replay.py](../../../code/5x4/continuation_six_cycle/literal_replay.py), 140 digits, not interval arithmetic | 18:38:46 | consistent: return error 3.4e-140 after one period, smallest phase separation 104 nats in some entry ([LITERAL_REPLAY.json](LITERAL_REPLAY.json)) |

The first two rows were also run by the search agent at 18:31 with the same outcome.

Exact rational checks on K (in the literal replay script): rank 4, all five rows pairwise
non-proportional, largest cross-ratio 2^1017.7.

| File | SHA256 |
| --- | --- |
| [interval_certificate.json](interval_certificate.json) | `66ab38d4dcac0cdaf668c172f89a66cd536038f3c50a8d2363f318ca439825b4` |
| [rational_candidate.json](rational_candidate.json) | `023bc65dc6b133f477941609106567e0e2d68edbd7b80add4d23faed235fb7b7` |
| [numerical_guidance.json](numerical_guidance.json) | `c5c4d0abb995b3b7673f713cb8178f1e5247e9bed629983725cf7c7af5939bdd` |
| [prepare_generic.py](../../../code/5x4/continuation_six_cycle/prepare_generic.py) | `7a8dd819439a12d3d927119f25dcd0bb8c78b4c4d61ccc74f93b00f328bb6248` |
| certify.py | `22f215909cadca6d8867f3c62f9a04e8759e45311c1406c4593e574571ca64c1` |
| check.py | `7a4f18a5c23231a733214594f2383e917b54506d5ac9469c79f2edfa4417a511` |

## The example

Rows of M are scaled to maximum one, which does not change any iterate after the first update.
Values are rounded to three figures; the exact data are in the certificate.

| Row | Column 1 | Column 2 | Column 3 | Column 4 | r |
| :-: | --: | --: | --: | --: | --: |
| 1 | 1.00 | 1.83e-34 | 1.34e-123 | 2.59e-84 | 6.91e-40 |
| 2 | 3.23e-184 | 3.90e-69 | 1.00 | 1.37e-168 | 4.56e-104 |
| 3 | 2.36e-50 | 1.00 | 9.62e-93 | 1.18e-91 | 3.67e-40 |
| 4 | 1.96e-54 | 7.82e-5 | 1.00 | 3.73e-95 | 4.90e-40 |
| 5 | 2.04e-16 | 1.41e-35 | 5.06e-59 | 1.00 | 1.00 |

Column marginals c ≈ (2.04e-16, 1.41e-35, 9.60e-59, 1.00). Start v ≈ (1.00, 9.05e29, 5.26e120, 1).

Row 5 and column 4 carry almost all the mass and are close to the scaled limit throughout.
Columns 1, 2 and 3 take turns dipping relative to column 4, and rows 1–4 pass the dominance of
those columns between them; this is what repeats with period six.

## How it was found

Everything before the certificate is numerical guidance and proves nothing by itself. The
steps, from the search agent's timestamped notes (`.work/claude-shrink-20261116/6x5/NOTES.md`):

1. Start from the 7×5 numerical cycle `seed4_1` of the
   [earlier session](../../general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
2. Row deletion by continuation, twice (the agent's label `s41d3d0`: the fourth row of the
   7×5, then the first row of the resulting 6×5): move the
   kernel and marginals along the cycle family until one row's share of every column sum is
   negligible at every phase, delete it, and re-solve. This gave a 5×5 cycle.
3. Shrink the overall scale of the logarithmic data with a least-norm correction at each step
   (largest cross-ratio 2^3052).
4. Two columns of that 5×5 had a constant state ratio over the whole cycle, because the same
   heavy row dominated both at every phase. Such columns merge exactly (the inverse of the
   column-splitting lift), giving a 5×4 cycle.
5. Lower the contrast again by descent on the double-centred kernel norm along the cycle
   family, stopping at a phase-separation guard (2^1018).
6. Polish at 120 digits, round to an exact rational model, certify.

## Scope

* Not claimed: a Lean theorem for this matrix; an oscillation of visible size; stability or an
  open set of failing inputs; uniform or prescribed marginals; that 5×4 is the smallest
  failing shape.
* The cycle of this report is a saddle (numerical leading multiplier 1.001). A neighbouring
  5×4 cycle on the same family is attracting, with an interval-certified multiplier bound; see
  the [attracting 5×4 report](../attracting_six_cycle/REPORT.md).
* Splitting rows or columns of this example into proportional copies gives a period-six
  failure at every m×n with m ≥ 5 and n ≥ 4, by the argument of the
  [splitting lifts](../../mxn/positive_column_splitting/REPORT.md). The Lean proofs of those
  lifts are for the 7×6 and 8×5 families; the 5×4 family has only the paper argument.
