# Live-kernel and individual-mass continuation audit

Agent4, **2026-11-16 08:29 UTC**: full source/math audit **PASS** for
[periodic_kernel_controls.py](../../../code/general/periodic_kernel_controls.py),
SHA256 `df4f94fcf0b303f9326ab1f9ff86418bae18abab9fa20744482e14bd041698f1`,
and [merge_six_columns_flexible_kernel.py](../../../code/general/merge_six_columns_flexible_kernel.py),
SHA256 `30bd76245e7b08cb804726e07c7534e15aee5467312d07831eb72fb9a6358ee3`.
The latter includes the added dependency hashes. This is a separate
numerical model, not a certificate of a five-column endpoint.

## Kernel variables and exact forcing

For merge target h, the reference first-five column is `(h+1) mod 5`,
which is distinct from h. Each of twelve rows has four live log ratios
relative to its fixed positive base reference entry. The first five
entries are base_ij*exp(shift_ij). The last entry is

`base_i5^(1-t)*live_ih^t`.

Explicit branches reproduce the base last entry at t=0 and the live h
entry exactly at t=1. The first-five reference fixes the irrelevant row
scaling. At the endpoint the five remaining row directions have all
four ratio coordinates free.

Fix t and a log control on row i, column a. Its log kernel derivative
is w_j=1_(j=a) in the first five columns and w_5=t*1_(a=h). Define the
input row probability A_ij=K_ij z_j/(Kz)_i and its weighted mean
`mean_i=sum_j A_ij w_j`. Differentiation gives

`d(K_ij/(Kz)_i)=K_ij/(Kz)_i*(w_j-mean_i)`.

For gradient D_j, its normalized derivative contribution is therefore
`P(i|j)*(w_j-mean_i)`. Subtracting the j log-gradient derivative from
the last-column derivative proves the implemented forcing

`P(i|last)*(w_last-mean_i)-P(i|j)*(w_j-mean_i)`.

The code's mean is exactly A_ia+t*1_(a=h)*A_i,last. This handles both
endpoint branches and the interior geometric path. The separate eleven
mass controls use the previously audited posterior difference. K and r
are fixed within each six-step state iteration. The chronological
`V_next=L*V+B` therefore composes all 59 parameter derivatives, while
`A_next=L*A` supplies the state block. The final layout is ten state,
eleven mass and forty-eight kernel coordinates: **69 variables and 10
period equations**. There is no missing derivative with respect to t,
because t is external and fixed during each correction.

## Resume and physical progress

The rational-center base rows and their ordering agree with the prior
individual-mass driver. Source hash, merge pair and marginal-path flag
are checked. A 21-variable checkpoint gets 48 zero shifts, reproducing
the same physical kernel at the same t. A 69-variable checkpoint keeps
all state, row-mass and live-kernel coordinates. Initial correction is
performed before continuing. The first-five reference column is
determined by the checked merge target.

The positive column-mass paths are inherited unchanged: either fixed
six masses 1/6, or four unmerged masses 1/6+t/30 and the pair
1/6-t/15. The last raw row weight remains one and all other ratios are
free, giving the positive probability simplex without common scaling.

Because live h can drift, t alone need not measure actual column
coincidence. The driver separately logs max_i|log(K_ih/K_i5)|, minimum
row probability and row-entry spread. These are numerical guidance,
not theorem premises or certificates of approach to an endpoint.

## Endpoint freezing and scope

At exact t=1, h and column five coincide with equal column masses.
Periodic normalized phase coordinates therefore agree on that pair.
The reduced kernel contains the other four columns and twice live h;
its merged mass is the pair sum. Current and previous h coordinates
are subtracted separately to form the eight-state gauge.

The physical live entries are rounded to positive rational numbers,
then every reduced row is normalized by its positive rational sum.
Row scaling leaves S unchanged exactly. All twelve row probabilities
are separately rounded and renormalized exactly. The reduced fixed
rational kernel, row masses and exact five-column masses then receive
the eight-state fixed-data corrector and phase guard. Rounding is not
treated as preserving a root without that correction. A future emitted
candidate still requires interval existence, exact phase separation
and the generic actual input/start realization.

Parent's separate 150-digit raw derivative audit passed all **1380
entries** at **08:27:19.455366–08:27:21.530461 UTC**, maximum discrepancy
9.78e-150. I did not duplicate it. No new numerical worker, SMT query,
formal interval result or endpoint was produced by this audit. The
model does not impose permutation-generated phases, and none of the
new rotating-profile exclusions is assumed to rule it out. No smallest
shape, convergence or uniform-row conclusion follows from finite paths.
