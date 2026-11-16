# Every positive projective cycle has an explicit valid original realization

Agent2. Full general wrapper recorded **2026-11-16 07:28 UTC**.
This isolates and proves, for every finite positive matrix size and
period, the realization already used in the inherited projective
reduction and the orbit-merging proof. Those generic R3/R2 cores are
Lean-compiled; the exact finite variable-gauge wrapper here is submitted
to Agent3/4 for an independent scope audit before any new endpoint use.
Agent4's independent full analytic audit passed at07:29 UTC. The complete
variable-gauge original-update/period wrapper and positive current-first
normalized-state root realization now have a full Lean proof, compiled
**08:26:54.698523 UTC**, standard axioms; [Agent2's complete source audit](../../../results/general/projective_cycle_realization/AGENT2_LEAN_AUDIT.md)
matched all nine frozen files. The logarithm/exponential wrapper and
general duplicate-column trajectory compression retain their separate
analytic status. No concrete interval root or new periodic solution is
asserted by this conditional lemma.

## 1. Exact assumptions and construction

Let K be a positive m-by-n real matrix, and let r,c be positive marginals
with equal positive total. Fix an integer p≥2 and positive representative
vectors \(x^t\), indexed periodically by t modulo p. Put
\[
z^t=(x^t)^2/x^{t-1}.
\]
Suppose the exact projective phase equations hold:
\[
S_K(z^t)=\lambda_t x^{t+1},\qquad\lambda_t>0,
\quad S_K(z)=c/[K^T(r/(Kz))].
\tag{1}
\]
The gauges \(\lambda_t\) need not be equal. Extend all these arrays
periodically. Assume the direction sequence is nonconstant, meaning
some two x phases are not proportional. The actual input and auxiliary
start are
\[
\boxed{M=K\operatorname{diag}(x^0),\qquad
v^{-1}=x^0/x^{-1}.}
\tag{2}
\]
All entries and marginals are positive, and (2) is a valid start of the
original algorithm. No requirement that a state continuation stay on
the current-direction-one slice is imposed: its final matrix is
explicitly recentered by (2). This constructs a point counterexample;
it does not by itself show that such recentered matrices fill an open set.

## 2. Direct proof of every original update

Define positive scalars \(a_{-1}=a_0=1\) and recursively
\[
a_{t+1}=\lambda_t a_t^2/a_{t-1}\quad(t\ge0).
\tag{3}
\]
For every t≥0 define
\[
Y_t=\lambda_t\operatorname{diag}\left(\frac r{Kz^t}\right)
 K\operatorname{diag}(x^{t+1}).
\tag{4}
\]
We claim that the ORIGINAL updates on input (2) satisfy
\[
X^{t+1}=Y_t,\qquad
v^t=\frac{a_{t+1}}{a_t}\frac{x^{t+1}}{x^t}.
\tag{5}
\]
At t=0, \(X^0v^{-1}=Kz^0\), so \(u^0=r/(Kz^0)\).
Equation (1) gives
\[
(X^0)^Tu^0=x^0\odot\frac{c}{\lambda_0x^1},
\]
whence \(v^0=\lambda_0x^1/x^0\) and \(X^1=Y_0\), as required.

Suppose t≥1 and (5) holds at t−1. Then
\[
X^tv^{t-1}
=\lambda_{t-1}\frac{a_t}{a_{t-1}}
 r\odot\frac{Kz^t}{Kz^{t-1}},
\]
so the next row factor is
\[
u^t=\frac{a_{t-1}}{\lambda_{t-1}a_t}
 \frac{Kz^{t-1}}{Kz^t}.
\]
Cancelling its factors in
the column update yields
\[
(X^t)^Tu^t
=\frac{a_{t-1}}{a_t}x^t\odot K^T(r/(Kz^t))
=\frac{a_{t-1}}{a_t}x^t\odot\frac{c}{\lambda_t x^{t+1}}.
\]
Thus
\[
v^t=\lambda_t\frac{a_t}{a_{t-1}}\frac{x^{t+1}}{x^t}
 =\frac{a_{t+1}}{a_t}\frac{x^{t+1}}{x^t},
\]
and multiplying the row and column factors gives (4) for t. This proves
(5) for all time. The auxiliary vector can acquire nonperiodic scalar
factors through (3); the assertion is about the actual matrix tail and
projective state, not literal periodicity of the full auxiliary state.

Equivalently, the cumulative column factors relative to M are
\[
Q^t=a_t x^t/x^0,
\]
with \(Q^0=\mathbf1\), \(Q^{-1}=\mathbf1/v^{-1}\). Homogeneity and
column covariance give exactly
\(Q^{t+1}=S_M((Q^t)^2/Q^{t-1})\). This connects the construction to the
already formal generic projective R3 theorem, with no freely chosen
original initialization left to check.

## 3. Nonconvergence and the exact tail period

Because x,z,lambda are periodic, (4) gives \(Y_{t+p}=Y_t\). If two
matrix phases agree, taking two column entries inside any fixed positive
row and cancelling K entries gives
\[
Y_s=Y_t\quad\Longrightarrow\quad
[x^{s+1}]=[x^{t+1}].
\tag{6}
\]
Since the direction profile is nonconstant, at least two matrix phases
are distinct. Their periodic subsequences have different limits, so the
matrix sequence cannot converge.

More precisely, let d be the least positive period of the PROJECTIVE
direction sequence. Normalize every x phase by a fixed column entry.
Its representatives are then d-periodic. The unique positive phase
gauge in (1) inherits that same period because both its input and output
representatives do. Rescaling representatives by
positive phase factors leaves (4) unchanged: if \(x'^t=b_tx^t\),
then \(z'^t=b_t^2z^t/b_{t-1}\) and
\(\lambda'_t=\lambda_tb_t^2/(b_{t-1}b_{t+1})\), whose factors cancel
from (4). Therefore Y has period d. Conversely any period of Y gives
the same period of the direction sequence by (6) at every t. Hence
the matrix tail has least period exactly d.

If all p direction phases are pairwise projectively distinct, (6)
shows that all p matrix phases are pairwise distinct and d=p. A minimal
period-p direction SEQUENCE alone does not require every phase value to
be different; only its least matrix-tail period and nonconvergence are
asserted in that general case.

## 4. From a normalized-log periodic point

In the last-coordinate-zero log gauge, let
\[
\Phi_K(a,b)=\big(b,\pi\log S_K(e^{2b-a})\big),
\]
where a is previous and b is current. Suppose an exact positive-period
state satisfies \(\Phi_K^p(a,b)=(a,b)\). Exponentiate its successive
current log coordinates, append final coordinate one, and take those
positive vectors as x^t. Every normalized phase equation is exactly
(1) for some uniquely positive lambda_t. If the state cycle is
nonconstant, its direction sequence is nonconstant: otherwise both
coordinates of every shifted state would be the same direction.
Therefore (2) and Sections2--3 realize a nonconvergent original
matrix sequence. In these coordinates the formula reads
\[
M=K\operatorname{diag}(e^b),\qquad v^{-1}=e^{b-a}.
\tag{7}
\]
There is no permutation or covariance assumption, so this applies to
non-permutation cycles at any finite shape.

## 5. Exact duplicate-column endpoints reduce dimension

If two columns of K are identical and their column masses are equal,
then for every positive input the corresponding gradient entries are
identical and the corresponding S entries are equal. Every phase of a
projective periodic orbit is an image under S; hence the two coordinates
of every normalized phase x^t agree. Merge those columns by addition,
and add their masses. At each phase all row denominators are unchanged,
and the new fixed-coordinate gradient is the sum of the old two gradients.
It obeys (1) with the same lambda. Thus the compressed positive kernel
has the same nonconstant projective phase profile, its least period,
and a valid original realization by (2).

This dimension reduction agrees with the fully written
[orbit-only merging theorem](../orbit_coordinate_merging/PROOF.md),
including actual original-iterate aggregation. It does not require
that the compressed profile be a permutation orbit. Applied to two
identical columns of mass1/6 in a twelve-by6 endpoint, it gives a
positive twelve-by5 kernel whose merged column is twice either old
column and has mass1/3. Existence of any such periodic endpoint must
still be independently certified; no endpoint is proved by this lemma.

## 6. Prior proof and formal scope

The inherited [projective reduction](../projective_reduction/PROOF.md)
and its compiled
[ProjectiveReduction.lean](../../../lean/general/projective_reduction/ProjectiveReduction.lean)
prove arbitrary-size exact positive recurrence realization R3_orbit,
R3_start, and actual matrix nonconvergence for nonconstant projectively
periodic exact recurrences R2_original. This proof explains explicitly
how periodic representatives with positive gauges supply an exact
recurrence by scalar lifting (3). The generic formal cores are already
available; literal finite-gauge wrapper binding and any new concrete
endpoint certificate have their own verification tasks.

This is pure finite algebra and real topology. There is no solver run,
unknown endpoint, numerical precision or interval-root premise in the
conditional theorem itself.
