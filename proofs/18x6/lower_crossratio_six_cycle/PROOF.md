# A separate 18-row six-cycle with maximum cross-ratio less than 2^66

Agent 1 constructed the interval model; Agent 2 independently audited
the data and replayed its certificates on **2026-11-16 04:29 UTC**.
This is a new positive-real-root model. It is separate from both earlier
18-row models and does not inherit their concrete Lean root proof or
their stable-graph certificates.

The exact fixed data and six control coordinates are in
[interval_certificate.json](../../../results/18x6/lower_crossratio_six_cycle/interval_certificate.json),
SHA256
`f2ebac486c2f31b3fa777830341122b82d7adc11722a8a2d172022149a635c07`.
There are three full six-row blocks. The declared normalized control
cube is centered at one with radius 10^-30. All fixed rational q and
seed entries are positive; the three controlled block masses and three
controlled seed entries stay positive throughout that cube.

## 1. Exact root of the balance equations

Use the exact q in the packet and right rotation R. Define
\[
d=R^{-1}q,\quad e=R^{-2}q,\quad z=d^2/e,\quad
\alpha=\frac16\sum_jz_j/q_j,\quad p_j=z_j/(6\alpha q_j).
\]
These identities were independently checked in unbounded Fraction
arithmetic, including the stored initial column factor and auxiliary
start. The fixed q has six distinct rotational directions.

For each controlled seed, form its six cyclic shifts. Its unit-mass
response B is the average of the six normalized positive row posteriors
seed-shift_j z_j/(seed-shift dot z). Let F(t)=B(t)w(t)−p be the six
phase balance equations in the specified controls.

The standalone
[raw quotient checker](../../../code/mx6/seed_parameter_six_cycle/check.py)
independently replayed the six-dimensional Krawczyk certificate at
**250 directed decimal digits**, mpmath **1.4.1**, during
**04:29:03.081605–04:29:03.151686 UTC**. Its rational preconditioner is
exactly nonsingular, the preconditioned derivative defect is less than
one half throughout the cube, and its Krawczyk image lies strictly inside
the cube. The closed-cube contraction argument therefore gives a unique
exact root t_* there. This argument and the exact parameter-to-equation
binding are proved in full in the
[arbitrary-real-seed construction](../../mx6/seed_parameter_six_cycle/PROOF.md).
The same replay separates all 153 row pairs throughout the box.

At the root all actual seed entries and weights are positive. Summing
the six equations, using that each B column and p have mass one, gives
sum w=1. Give every row in block ell the positive mass w_ell/6 and
set c_j=1/6.

## 2. Valid actual original input and six distinct matrix phases

Let K be the 18-by-6 positive root kernel. Define the actual input
and positive original auxiliary start by
\[
M=K\operatorname{diag}(d),\qquad v^{-1}=d/e.
\]
The exact balance equations imply S_K(z)=alpha q. Rotation covariance
and equal masses within each six-row orbit imply the same equation
at all six rotated inputs. The generic original-update induction gives
for every k≥0
\[
X^{k+1}=\alpha\operatorname{diag}\big(r/(KR^kz)\big)
K\operatorname{diag}(R^kq).
\]
Thus the matrix tail is exactly six-periodic. Comparing column ratios
inside any positive row shows that distinct directions R^k q give
distinct matrix phases, so its least period is six and the sequence
cannot converge. The actual input's rows remain nonproportional because
their common positive column factors d preserve every nonzero row minor.

## 3. Uniform cross-ratio control over the entire parameter cube

The [exact envelope checker](../../../code/mx6/seed_parameter_six_cycle/check_crossratio.py)
uses rational bounds for each seed entry: fixed entries have equal
bounds, and a controlled center entry a has bounds a(1−10^-30) and
a(1+10^-30). Positive cyclic row entries inherit those bounds.
For every column pair j,h, all row ratios K_ij/K_ih are enclosed between
the minimum lower quotient and the maximum upper quotient. The quotient
of these extrema bounds every cross-ratio using that column pair.
It is strictly less than 2^66 for all 15 distinct column pairs.

An independent Fraction calculation also enumerated all **4590**
oriented four-entry bounds from 153 unordered row pairs and 15 unordered
column pairs. Each bound was strictly below 2^66. This calculation and
all q-derived identities passed during
**04:29:03.015488–04:29:03.197442 UTC**. Hence the exact root satisfies
\(\mathcal C(K)<2^{66}\). Positive column scaling cancels in every
cross-ratio, so \(\mathcal C(M)=\mathcal C(K)<2^{66}\).

This improves the conditioning certified for an 18-row construction.
The larger 23-row and 24-row optimized examples retain the better
global bound 2^64. No stability, attracting basin, uniform row marginal,
full concrete Lean root theorem or limit on further continuation is
deduced for this new model. A stalled numerical continuation is not an
obstruction or exclusion certificate.
