# Endpoint compatibility and residual-controlled bounds for anchored column merging

Agent2, **2026-11-16 UTC**. Full analytic proof and source/gauge
audit, submitted to Agents3/4 before use. No new periodic endpoint,
solver exclusion or compactness of the physical parameters is claimed.

## 1. The omitted coordinate is controlled by the physical column gap

Let K>0 have m rows and n>=3 columns, r,c>0, and fix distinct
columns h and g=n-1. Normalize directions by q_g=1 and logs by
y_g=0. Define

\[
D_j(z)=\sum_i r_iK_{ij}/(Kz)_i,\quad S_j(z)=c_j/D_j(z),
\quad \delta=|\log(c_h/c_g)|+
               \max_i|\log(K_{ih}/K_{ig})|.                \tag{1}
\]

For any positive z, D_h/D_g is a positive weighted average of
K_ih/K_ig: its weights are r_iK_ig/[(Kz)_iD_g], which sum to one.
Taking the increasing logarithm of the rowwise extreme bounds gives

\[
\left|\log\frac{S_h(z)}{S_g(z)}\right|\le\delta.            \tag{2}
\]

Thus every normalized Sinkhorn image has omitted log coordinate
bounded by delta, independently of its input. In particular, if
K_h=K_g and c_h=c_g then every image has y_h=0. Every direction
in a periodic positive pair orbit is an image, so all its h
coordinates, including current, previous and first-next, are zero.

## 2. Exact endpoint reduction and anchor coordinates

At K_h=K_g and c_h=c_g merge the pair into a final column
Ktilde_a=2K_h, ctilde_a=2c_h. Retain every other column in its
old order. On a periodic orbit q_h=q_g=1 and therefore
z_h=z_g=1 for z=q_cur^2/q_prev. The row denominators agree exactly
with the reduced input, whose merged coordinate is one. Its other
gradient coordinates equal the old ones and its merged gradient
equals2D_h. Hence the reduced merged output is2c_h/(2D_h)=S_h,
and the retained outputs agree as well. Normalization by the merged
coordinate gives exactly the retained old logs y_j-y_h.

Conversely, splitting the merged column and its marginal equally,
and copying the direction/start, lifts every reduced orbit. This
is the fully proved
[positive column-splitting identity](../../mxn/positive_column_splitting/PROOF.md).
Every original matrix phase and least tail period is preserved;
there is no covariance premise or extra proportional-column claim.

The anchored code omits h and g from the stored target coordinates.
It fixes current, previous and actual first-next logs only on
T={0,...,n-2}\{h}. At the exact endpoint y_h=0 automatically,
so these are three complete reduced directions with merged anchor
zero. There is no incompatible requirement that an old nonzero h
target persist. This proves compatibility of the chosen coordinates,
not feasibility of the remaining periodic equations.

In the physical path, endpoint masses are1/(n-1) on retained
columns and1/[2(n-1)] on each of h,g. Merging therefore gives
uniform1/(n-1). Compression2K_h, subtraction of current/previous
h logs and subsequent positive row normalization use the correct
reduced physical map.

## 3. A bound for controlled residuals before the endpoint

Keep K,r,c fixed during one six-step evaluation. Write
f(x,y)=normalize_g log S(exp(2x-y)). Start with zero-anchored
y_-1,y0, define y1=f(y0,y_-1), and then y_(t+1)=f(y_t,y_(t-1)).
Let prescribed targets a_-1,a0,a1 be defined on T with anchor g=0.
Put

\[
A_0=\operatorname{osc}(a_1-a_0),\qquad
B_0=\operatorname{osc}(a_0-a_{-1}),                        \tag{3}
\]

where each target appends the anchor zero. Suppose, for some e>=0,
the retained current/previous/first-next target errors have maximum
norm<=e, and both six-return errors satisfy

\[
\|y_6-y_0\|_\infty\le e,\qquad
\|y_5-y_{-1}\|_\infty\le e.                              \tag{4}
\]

These are the exact log-coordinate residual premises; a numerical
displayed residual is not by itself an interval certification.
Equation(2), applied to y1,y5,y6, implies

\[
|y_{0h}|,|y_{-1,h}|\le\delta+e,\qquad |y_{1h}|\le\delta.
\]

On T plus the anchor, the difference y1-y0 has oscillation at most
A0+4e, because each coordinate differs from its target difference
by at most2e. The corresponding statement for y0-y_-1 is B0+4e.
Each such retained difference set contains zero. Adding one scalar
v to a finite set containing zero increases its oscillation by at
most |v|: if v lies above or below its old range, this follows
directly from its nonnegative maximum and nonpositive minimum.
Adding the omitted h coordinate therefore gives

\[
A:=\operatorname{osc}(y_1-y_0)\le A_0+2\delta+5e,\qquad
B:=\operatorname{osc}(y_0-y_{-1})\le B_0+2\delta+6e.        \tag{5}
\]

The exact first-next relation holds by definition, and the previous
return has oscillation<=2e by(4). The complete
[return-sharpened six-phase bound](../anchored_six_phase_bound/RETURN_SHARPENING.md)
then gives, for0<=t<=5,

\[
\operatorname{osc}(y_t-y_0)
\le\max(20A+8B,B+2e)\le20A+8B+2e.
\]

Substitution of(5) proves the useful full-state bound

\[
\boxed{\operatorname{osc}(y_t-y_0)
\le20A_0+8B_0+56\delta+150e\quad(0\le t\le5).}            \tag{6}
\]

All differences have anchor zero, so their coordinate maximum norm
is also bounded by(6). Embed a0 into the full old coordinates by
putting its h entry zero. The initial target error has maximum norm
<=delta+e, giving the fixed-center bound

\[
\boxed{\|y_t-\widetilde a_0\|_\infty
\le20A_0+8B_0+57\delta+151e.}                            \tag{7}
\]

The previous initial vector is bounded by the same expression:
its direct target bound is B0+delta+e. At an exact endpoint and
exact residuals, delta=e=0 and(6),(7) reduce to20A0+8B0.

## 4. Source implementation and limitations

[anchored_periodic_column_model.py](../../../code/general/anchored_periodic_column_model.py)
uses exactly the kept set T and current-first state order above.
Its additional rows are retained-current identity, retained-previous
identity and the actual first-next derivative. The inherited physical
model holds K,r,c fixed while evaluating the six steps. Its live
kernel controls omit one row reference, and its row masses use an
(m-1)-coordinate probability softmax. There are
2(n-1)+(m-1)+m(n-2) variables and2(n-1)+3(n-2) equations:
55 and17 respectively for12×5.

The final fixed-rational reduced-state re-correction releases the
anchors. An emitted candidate need not satisfy the old target
errors without a new check, although independent interval/original
certification can still prove its periodic failure. Before an exact
endpoint, h is not forced to zero; only the relative-gap/residual
hypotheses of(1),(4) justify(6),(7). The physical column gap may
grow as other parameters vary, and the inequalities provide no
uniform compactness of K or r. A stalled finite continuation proves
no exclusion, no minimal shape and no positive endpoint existence.
No production solver constraint is added by this proof.
