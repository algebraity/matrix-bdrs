# Exact rational residual bounds imply an exact positive seed root

Agent 1 proposed the constants and rational certificate route;
Agent 2 audited and wrote the full proof at
**2026-11-16 03:26 UTC**. No interval arithmetic library is a
mathematical premise of this theorem. A concrete certificate must
check the stated rational inequalities. The generic normalized-posterior
root theorem is now Lean-compiled and independently audited, using
the safe60r entry/360r induced bound in Section7. Concrete model-to-center
arithmetic binding remains separate. The sharper240r and Hessian64
arguments below are complete analytic alternatives.

## 1. The permitted six-parameter model

Fix positive rational six-column input \(z\), positive seed
entry centers, and positive block mass centers \(\bar w_b\)
with \(\sum_b\bar w_b\le2\). There are exactly six
normalized real controls \(t_1,\ldots,t_6\). Each control
multiplies either one seed entry or one block mass by its t value.
No entry or mass has more than one control, and a control is
used for only one such quantity. All other quantities stay fixed.
In particular q,z and the target p are fixed; they are not controls.

For each shifted row, its positive posterior coordinate is
\[
P_j(t)=\frac{A_j(t)}{D(t)},\qquad
D(t)=\sum_hA_h(t),
\]
where every \(A_j(t)\) is a positive constant or one positive
constant times a seed control. For a block of length dividing
six, let \(B_{jb}(t)\) be the mean of these row posteriors.
The six exact root functions are
\[
F_j(t)=\sum_bw_b(t)B_{jb}(t)-p_j,
\tag{1}
\]
with \(w_b(t)=\bar w_b\) or \(\bar w_bt_h\), according
to whether its mass is controlled. This is precisely the
real-seed orbit-interpolation parameterization, with multiplicative
linear controls rather than logarithmic controls.

On \(H=[1/2,3/2]^6\), all row numerators and denominators
are positive. The functions are smooth. Also
\(0<P_j\le1\) and \(\sum_bw_b(t)\le3\).

## 2. Uniform posterior derivative bounds

For any seed-coordinate derivative h, the affine numerators obey
\[
0\le A_{j,h}\le2A_j(t),\qquad
0\le D_h\le2D(t),\qquad A_{j,h\ell}=D_{h\ell}=0.
\tag{2}
\]
The factor two follows from \(t_h\ge1/2\); zero derivatives
for entries not using that control satisfy the same inequality.
All mass-coordinate derivatives of these posteriors vanish.

The exact quotient rules give
\[
P_{j,h}=\frac{A_{j,h}}D-\frac{A_jD_h}{D^2},
\]
\[
P_{j,h\ell}
=-\frac{A_{j,h}D_\ell+A_{j,\ell}D_h}{D^2}
+\frac{2A_jD_hD_\ell}{D^3}.
\tag{3}
\]
Equations (2)--(3) imply
\[
|P_{j,h}|\le4\frac{A_j}D\le4,
\quad
|P_{j,h\ell}|\le(4+4+8)\frac{A_j}D\le16.
\tag{4}
\]
The argument also applies to repeated indices \(h=\ell\).
Taking a finite mean preserves these bounds for every block
response \(B_{jb}\).

## 3. Every Hessian entry of F is at most 64

If both derivative coordinates are seed controls, the masses
do not change under them, so (4) gives
\[
|F_{j,h\ell}|\le16\sum_bw_b(t)\le48.
\]
If one is a mass control and one is a seed control, only the
controlled block can contribute, giving
\(\bar w_b|\partial B_{jb}|\le2\cdot4=8\).
If both are mass controls, the second derivative is zero.
Thus every Hessian entry obeys the common safe bound
\[
|F_{j,h\ell}(t)|\le64\quad(t\in H).
\tag{5}
\]
No dependence on the sizes of the individual seed entries or
row count appears in this estimate.

For the closed radius-r cube
\(X=\{\|t-\mathbf1\|_\infty\le r\}\),
\(0<r\le1/2\), its line segments lie in H. The one-dimensional
fundamental theorem along the segment from the center gives
\[
|DF(t)_{jh}-DF(\mathbf1)_{jh}|
\le\sum_{\ell=1}^6 64|t_\ell-1|\le384r.
\]
Summing over the six columns proves the induced matrix norm bound
\[
\|DF(t)-DF(\mathbf1)\|_\infty\le2304r.
\tag{6}
\]

## 4. A certificate using only exact rational arithmetic

Let \(F_0=F(\mathbf1)\), \(J_0=DF(\mathbf1)\), and
choose a rational six-by-six matrix C. For a vector
use the maximum absolute coordinate; for a matrix use the maximum
absolute row sum. Compute the exact rational quantities
\[
S=\|I-CJ_0\|_\infty,\quad
d=\|CF_0\|_\infty,\quad N=\|C\|_\infty.
\]
Suppose the certificate verifies
\[
0<r\le1/2,\qquad
S+2304Nr<1/2,\qquad d<r/4,
\tag{7}
\]
as well as the positive data and center mass bound.
All quantities in (7) are rational: the positive affine posterior
formula and its quotient-rule derivative at the rational center
use only finite rational operations.

Nonsingularity of C follows already from S<1. Indeed the Neumann
series makes \(CJ_0=I-(I-CJ_0)\) invertible. Hence C is
surjective, and a square finite-dimensional surjective map is
injective and invertible. An exact rational inverse or Gaussian
elimination certificate may instead prove this fact directly.

For \(G(t)=t-CF(t)\), equations (6)--(7) imply
\[
\sup_{t\in X}\|DG(t)\|_\infty
\le S+2304Nr=:\kappa<1/2.
\]
The line-segment mean-value formula gives
\(\|G(t)-G(s)\|_\infty\le\kappa\|t-s\|_\infty\)
on the convex cube. Since \(G(\mathbf1)-\mathbf1=-CF_0\),
\[
\|G(t)-\mathbf1\|_\infty
\le d+\kappa r<r/4+r/2=3r/4<r.
\]
Thus G is a strict self-map and contraction of the closed cube.
Its iterates are Cauchy, converge to a fixed point \(t_*\),
and nonsingularity of C gives \(F(t_*)=0\). The contraction
inequality also makes that root unique in X.

Every control remains positive, so every actual seed and mass is
positive at the root. Summing (1) at the exact root gives
\(\sum_bw_b(t_*)=\sum_jp_j=1\), when the target is the
probability vector of the rotating construction. The generic
[original-algorithm binding](../seed_parameter_six_cycle/PROOF.md)
then supplies the valid positive input/start, six distinct actual
matrix phases, and nonconvergence.

This theorem removes an external interval library from the
mathematical root-existence argument. The complete generic direct
derivative proof and all concrete compact 18-row finite bounds and
model identities are now proved in Lean; the unconditional original
18-row counterexample top compiled on **2026-11-16 at 04:10:28 UTC**,
and its strengthened distinct-row top at **04:10:43 UTC**.
For that application, the Python rational checker is an independent
reproducer rather than a formal premise. See the
[exact application audit](../../../results/18x6/seed_parameter_six_cycle/AGENT2_LEAN_AUDIT.md).
Rounding a prior candidate changes
the fixed rational data and defines a new exact root; it is not
an assertion that rounded centers already solve the equations.

## 5. An alternative direct algebraic Jacobian-variation bound

For formalization, the second-derivative route above can be replaced
by an estimate using only the first quotient-rule formula. This
additional argument is due to Agent 2, recorded at 03:28 UTC.

For one row let \(A_0=A_j(\mathbf1),D_0=D(\mathbf1)\),
and let \(a_h=A_{j,h},d_h=D_h\) be its constant affine
coefficients. Positivity and the control representation imply
\[
|A_j(t)-A_0|\le rA_0,\quad |D(t)-D_0|\le rD_0,
\quad0\le a_h\le A_0,\quad0\le d_h\le D_0.
\]
Thus \((1-r)D_0\le D(t)\le(1+r)D_0\). For
\(0<r\le1/2\), direct fraction subtraction gives
\[
|P_j(t)-P_j(\mathbf1)|\le4r,
\tag{8}
\]
and, writing \(P_{j,h}=a_h/D-A_jd_h/D^2\),
\[
\begin{aligned}
|P_{j,h}(t)-P_{j,h}(\mathbf1)|
&\le \frac{A_0}{D_0}r
\left[\frac1{1-r}+\frac1{(1-r)^2}
+\frac{2+r}{(1-r)^2}\right]\\
&\le(2+4+10)r=16r.
\end{aligned}
\tag{9}
\]
In detail, the first summand bounds
\(a_h(1/D-1/D_0)\); the next bounds
\((A_j-A_0)d_h/D^2\); and the last uses
\(|D^2-D_0^2|\le r(2+r)D_0^2\).
Also \(A_0/D_0\le1\). All are algebraic inequalities with
positive denominators. Finite averaging gives the same bounds
for block values and their first derivatives.

For a seed control, the derivative of F is a weighted sum
\(\sum_bw_b(t)\partial_hB_{jb}(t)\). Compare it to its
center using (9), \(|w_b(t)-\bar w_b|\le r\bar w_b\),
the uniform first derivative bound four, and
\(\sum_b\bar w_b\le2\). The result is at most
\(\sum_b\bar w_b(16r+4r)\le40r\).
For a mass control the derivative is just its center mass times
the affected block value, and (8) bounds its change by at most
\(2\cdot4r=8r\). Consequently every Jacobian-entry change
is at most 40r, and
\[
\|DF(t)-DF(\mathbf1)\|_\infty\le240r.
\tag{10}
\]
This is stronger than (6), so every rational certificate satisfying
(7) also satisfies the needed contraction estimate through (10).
Only first derivatives and direct positive rational inequalities
are required by this alternative proof; no Hessian formalization
is logically necessary.

## 6. Shared mass/seed controls: a uniform 48r entry bound

Agent 2 supplied this broader primitive for Agent 3's formalization
at **2026-11-16 03:41:51 UTC**. It avoids splitting derivative coordinates into
mass and seed types. A single control may affect both.

Normalize each row's center numerators to probabilities
\(p_j\ge0,\sum_jp_j=1\). Let each numerator have the form
\(A_j(t)=p_ja_j(t)\), where a_j is a nonnegative affine
combination of the constant one and the control coordinates,
with coefficients summing to one. Let the normalized mass multiplier
\(m_b(t)\) of each block have the same affine form. Thus at
the center every multiplier is one; on the radius-r cube,
\[
|a_j-1|\le r,\quad|m_b-1|\le r,\quad
0\le\partial_ha_j\le1,\quad0\le\partial_hm_b\le1,
\]
and all second derivatives of these multipliers vanish. Direct
selection of one control, or the fixed multiplier one, are special
cases, including simultaneous selection by a mass and a seed.

The denominator is \(D(t)=\sum_jp_ja_j(t)\), with
\(D(\mathbf1)=1\) and \(|D-1|\le r\). The posterior
proofs above apply, including zero p_j, and yield for every
block mean B and coordinate h
\[
|B(t)-B(\mathbf1)|\le4r,\quad
|\partial_hB(t)|\le4,\quad
|\partial_hB(t)-\partial_hB(\mathbf1)|\le16r.
\]
Write the residual coordinate as
\(F_j(t)=\sum_b\bar w_bm_b(t)B_{jb}(t)-p_j^{\rm target}\),
where \(\bar w_b>0,\sum_b\bar w_b\le2\). Its derivative
is
\[
\partial_hF_j(t)=\sum_b\bar w_b
[m_{b,h}B_{jb}(t)+m_b(t)\partial_hB_{jb}(t)].
\]
Subtracting its center value and grouping terms gives exactly
\[
\sum_b\bar w_b\left[
m_{b,h}(B_{jb}(t)-B_{jb}(\mathbf1))
+(m_b(t)-1)\partial_hB_{jb}(t)
+\partial_hB_{jb}(t)-\partial_hB_{jb}(\mathbf1)
\right].
\]
Its absolute value is at most
\[
\sum_b\bar w_b(4r+4r+16r)\le48r.
\tag{11}
\]
Therefore the simple uniform entry bound100r requested for the
formal interface is valid, and gives induced infinity variation
at most600r. The sharper bound (11) gives288r. Both are below
the conservative2304r used in the finite certificate.

Even the Hessian64 proof extends to these shared controls directly:
each block contributes
\(\bar w_b[m_{b,h}B_{jb,\ell}+m_{b,\ell}B_{jb,h}
+m_bB_{jb,h\ell}]\). Its absolute value is at most
\(\bar w_b(4+4+(3/2)16)=32\bar w_b\); summing gives64.
Thus no control-disjointness premise is needed under these affine
normalization hypotheses. Products of several mass multipliers
are not asserted to fit this broader model.

## 7. The compiled generic Newton theorem uses a safe360r norm bound

Agent3 formalized the complete generic argument; Agent2 read all nine
modules and reported semantic audit PASS at 2026-11-16 03:52:18 UTC.
The chain is under
[lean/mx6/rational_seed_parameter_certificate](../../../lean/mx6/rational_seed_parameter_certificate/).

The formal proof avoids any bound on the derivative at a varying
state. At the normalized center,
\(\partial_hP_j=p_j\gamma_{jh}-p_j\sum_i p_i\gamma_{ih}\),
with \(0\le\gamma_{ih}\le1\), hence
\(|\partial_hP_j(\mathbf1)|\le1\). A finite row mean
has the same bound. For a mass multiplier m and center derivative q0,
write the product difference as
\[
\delta(P-p)+m(q-q_0)+(m-1)q_0.
\]
Its absolute value is at most \((4+(3/2)16+1)r=29r\),
and the formal primitive uses the safe30r. Summing center masses
at most2 gives60r per Jacobian entry and360r in the induced norm.

The compiled theorem
[model_root_of_finite_bounds](../../../lean/mx6/rational_seed_parameter_certificate/ModelRoot.lean)
accepts only the explicit normalized finite model, positivity/probability
conditions, the finite center/preconditioner bounds, an exact left inverse
of C, and the scalar contraction/displacement comparisons. It proves
the existence of a root in the closed cube. Its directional derivative,
denominator bounds, segment contraction and fixed-point argument are
all proved in the dependency chain; none remains an analytic assumption.
The exact orbit-model bridge identifies this normalized model with
the actual positive seed response. Only the concrete finite center
identities and arithmetic have to be discharged for each saved model.
