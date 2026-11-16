# Independent physical-column merging search audit

Agent 4. Complete source read **2026-11-16 07:27–07:31 UTC**; source
model, chain-rule and endpoint audit **PASS**. This is a numerical
guidance audit, not a certified five-column example or exclusion.
No numerical continuation or solver was launched by Agent 4.

The saved source and archived runtime both have SHA256
`c315427fb9f7b9a590a15c52623bfe7ed716541409c0b77b8bd283b3d1b18833`:
[merge_six_columns.py](../../../code/general/merge_six_columns.py).
The inspected five initial trace headers all pin this same runtime
and the original interval12 source `17e282...`, with 140 decimal digits,
ten variables and ten equations. These are model dimensions, not an
SMT query count. No endpoint was inferred from inspecting headers.

## 1. Fixed model and preparation

Two positive six-row seed blocks supply twelve physical rows. Each
row is normalized by its positive sum; this leaves the Sinkhorn map
unchanged. Positive mass centers are divided by their exact total,
giving rational positive probability row masses. Uniform six-column
masses are fixed. These **fixed rational center data** define the
search kernel; they are not identified with the unknown physical root
inside the old interval certificate. The initial corrector is therefore
necessary. The source q only initializes current/previous log directions.

For the selected h in `{0,...,4}`, only column five changes, via positive
geometric interpolation from its source value to column h. Other entries
and marginals stay fixed. The endpoints are implemented directly, so
at parameter one the two selected columns agree exactly in the numerical
model. The free state can leave all rotation/permutation profile classes.

## 2. Log step and periodic derivative

State order is current then previous, with the last column logarithm
fixed to zero. The input is `exp(2 current-previous)` with last coordinate
one. Raw positive row denominators and gradients give the correct
normalized following direction. For nonlast h the derivative is

`T_jh=z_h/D_j sum_i r_i K_ij K_ih/(Kz)_i²`,

and subtracting the last output row gives J. Thus the exact one-step
state derivative is `[[2J,-J],[I,0]]`. Six chronological left products
give the derivative of the sixth iterate; subtracting identity gives
the derivative of `Phi^6(state)-state`. No path-parameter derivative
is needed for Newton correction at a fixed continuation parameter.

The six phase directions recorded before each step equal the six
outputs up to a cyclic shift at an exact periodic point. Their pairwise
gap guard rejects every exact proper-divisor period one, two or three,
not only fixed points. At finite tolerance it remains guidance, and it
can also reject legitimate cycles with a phase pair closer than `10^-5`.
An eventual certificate must prove exact root existence and strict phase
separation independently. No interval proof follows from this guard.

## 3. Exact endpoint compression and marginals

At an exact endpoint periodic point, identical columns h and five with
equal masses force equal image coordinates. Periodicity therefore makes
both current and previous coordinates equal on those columns. The
compressed kernel keeps the other four columns and uses `2 Kh` as its
last column, with column masses `(1/6,1/6,1/6,1/6,1/3)`. All old row
denominators are unchanged on these phase vectors. The merged gradient
is twice the old gradient, so the same normalized phase relation holds.

Subtracting log coordinate h from the four retained current coordinates
and separately from the four previous coordinates gives precisely the
new last-coordinate-zero gauge. The endpoint code then refines this
eight-state periodic system afresh and applies the same phase guard.
It does not presume that a finite-tolerance ten-state point is already
an exact compressed orbit. Kernel entries and both marginal totals
remain positive/correct.

The printed endpoint kernel is K, not the original input. The audited
[general realization](../../../proofs/general/projective_cycle_realization/PROOF.md)
would turn a separately certified positive nonconstant state cycle into
the actual input `M=K diag(current)` and valid start `current/previous`.
Those directions can be real. No rational-input or rational-start claim
is inferred from the rational printed kernel alone.

The source contains no SAT/UNSAT certificate (zero solver assertions).
Its ten-state and eight-state systems both ask for period six. Neither
failure along a finite path nor an approximate endpoint settles general
five-column convergence or the necessity of six columns.
