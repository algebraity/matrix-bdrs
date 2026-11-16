# Exact projective response to attenuating one row

Agent2, **2026-11-16 UTC**. Complete separate analytic companion,
submitted to Agents3/4 before use. It leaves the reviewed main
mechanism proof, its checker and its point certificates unchanged.
All responses below compare the maps at the SAME positive input z.

## 1. The exact response formula

Let K be a positive m×n matrix, m>=2, with positive marginals r,c
of equal total R. Fix a row i, put alpha=r_i/R<1 and define

\[
D_j=\sum_l\frac{r_lK_{lj}}{(Kz)_l},\quad
S_j=c_j/D_j,\quad
w_j=\frac{r_iK_{ij}/(Kz)_i}{D_j}.
\]

Each w_j lies strictly between0 and1. For 0<=theta<=1 attenuate
that row's mass and renormalize all masses to total R:

\[
r_i(\theta)=\frac{(1-\theta)r_i}{1-\theta\alpha},\qquad
r_l(\theta)=\frac{r_l}{1-\theta\alpha}\quad(l\ne i).
\]

All masses are positive for theta<1. At theta=1, discard row i;
the remaining positive kernel and positive masses define a valid
reduced-row Sinkhorn map with the same total and column marginal.
Direct summation, at the fixed input z, gives

\[
D_j(\theta)=D_j\frac{1-\theta w_j}{1-\theta\alpha},\qquad
\boxed{\frac{S_j(\theta)}{S_j}=
             \frac{1-\theta\alpha}{1-\theta w_j}}.           \tag{1}
\]

Every denominator is positive, including at the reduced endpoint.
For d_H(a,b)=osc_j log(a_j/b_j), the common numerator cancels:

\[
\boxed{d_H(S(\theta),S)=
\log\frac{1-\theta\min_jw_j}{1-\theta\max_jw_j}}.           \tag{2}
\]

Thus target mass alone does not determine the direction response.
The column posteriors do. If max w<=beta<1 then

\[
d_H(S(\theta),S)\le-\log(1-\theta\beta)
                 \le-\log(1-\beta).                        \tag{3}
\]

If w_j>1-epsilon and w_k<=epsilon, with0<epsilon<1/2, then
at complete deletion

\[
d_H(S(1),S)>\log((1-\epsilon)/\epsilon).                    \tag{4}
\]

These statements need no period assumption, row covariance,
spectral theorem, approximate derivative or local-basin result.

## 2. What the two exact phase certificates imply

Apply the formula on the entire radius10^-20 phase cubes of the
reviewed [compact mechanism certificates](PROOF.md).

For compact7 the following comparisons are certified, with phase
indices as in the original cycle:

| phase | removed row | near-total posterior column | comparison column |
|---|---|---|---|
| 1 | 0 | 5 | 0 |
| 3 | 2 | 1 | 2 |
| 5 | 4 | 3 | 0 |

At the near-total cell, w>1023/1024. At each comparison column,
another row has posterior at least1023/1024, so the removed row's
posterior is<=1/1024 by the column probability sum. Equation(4)
therefore proves, uniformly on that whole cube,

\[
d_H(S_{\text{row deleted}}(z^t),S(z^t))>\log1023.            \tag{5}
\]

The deleted rows have target masses below2^-50,2^-48,2^-53,
respectively. Their small target weights do not make the same-input
deletion response small in this witness.

For compact12×5, every posterior of row1 is<=62/1024=31/512 on
the full phase cube. Hence for every phase and every attenuation
parameter, at the corresponding fixed phase input,

\[
d_H(S(\theta),S)\le\log(512/481)<\log(16/15).               \tag{6}
\]

The final inequality is the integer comparison512*15<481*16.
Both(5) and(6) are exact consequences of positive posterior
enclosures. No floating logarithm is needed for their certificates.

## 3. Relation to fixed-total guidance and limits

The fixed-total deletion path that prescribes the removed actual
mass as(1-t)r_i and retains the old conditional proportions is
the same renormalized family, with

\[
\theta=\frac{t}{1-(1-t)\alpha}\in[0,1].                    \tag{7}
\]

This follows by equating its removed mass with r_i(theta).
When a guidance path also changes retained kernels or conditional
proportions, those additional changes can alter the response;
the old posteriors then require fresh bounds.

The comparisons keep the old phase input fixed. They do not bound
all intermediate inputs of a newly iterated orbit outside the
certified cube, prove an endpoint exists or exclude an endpoint,
establish that a row is necessary in every construction, or predict
the success of a continuation with live parameters. The reduced
endpoint has positive remaining marginals; it does not keep a
zero row mass in a claimed positive-input counterexample.

Positive diagonal column recentering preserves w and d_H, so the
same same-input response interpretation applies after the exact
original-input realization. No old/new root identity or stability
claim follows. Specialized formal binding is separately pending.
