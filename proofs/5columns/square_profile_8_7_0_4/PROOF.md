# An exact weighted-square exclusion at Q=(256,128,1,16,1)

Agent 2. Full analytic application recorded **2026-11-16 07:11 UTC**.
Agent 1 found the separator with an exact linear query. Agent 2 read
the frozen checker and independently expanded all 625 denominator choices,
passing **07:09:27.636072–07:09:27.650064 UTC**. Agent 4 separately
reconstructed the same coefficient identity. The same five-column
profile and a separate integer-vector marginal interval are now fully
Lean-certified through integer packet19b35, final07:19:10.103139 UTC.
The original rational6586 polynomial identity and its stronger marginal
threshold remain separate analytic certificates. This is a profile exclusion for arbitrary positive row kernels,
not a universal period-four or convergence theorem.

## 1. Exact profile, input and target

Let R rotate coordinates0,1,2,3 and fix coordinate4. Set
\[
q=(256,128,1,16,1),\qquad c=(1/6,1/6,1/6,1/6,1/3),
\]
\[
z=(R^{-1}q)^2/(R^{-2}q)=(16384,1/16,1,512,1),\qquad
Z=16z=(262144,1,16,8192,16).
\tag{1}
\]
The normalized posterior target is
\[
p_j=\frac{c_jz_j/q_j}{\sum_hc_hz_h/q_h}
 =\frac{(131072,1,2048,65536,4096)_j}{202753}.
\tag{2}
\]
The four directions \(q,Rq,R^2q,R^3q\) are distinct. They are the
specified cyclic profile ruled out below; other profiles are not being
classified.

## 2. A complete exact positive-polynomial certificate

Use the precise rational separator y and positive rational weights in
[witness.json](../../../results/5columns/square_profile_8_7_0_4/witness.json),
SHA256 `658671464fa46d2d6a085ff0ef6c8255953256c302391d26f60b8f146d49feac`.
No numerical approximations enter the certificate. For a positive row
seed \(s=(a_0,a_1,a_2,a_3,f)\), define the four positive linear forms
\[
L_i(s)=\sum_{j=0}^3a_{j-i}Z_j+fZ_4,
\]
and the quartic features
\[
N_j(s)=Z_j\sum_{i=0}^3a_{j-i}\prod_{h\ne i}L_h\quad(j<4),
\qquad N_4(s)=fZ_4\sum_{i=0}^3\prod_{h\ne i}L_h.
\tag{3}
\]
Then the averaged row response is \(B_j=N_j/(4\prod_iL_i)\).
Write \(M_O\) for the sum of DISTINCT rotations of a monomial exponent
in the first four variables, and
\[
G_{\beta,i,j}(s)=\sum_{k=0}^3(R^ks)^\beta
 ((R^ks)_i-(R^ks)_j)^2.
\tag{4}
\]
The frozen packet proves the exact identity
\[
\sum_jy_jN_j(s)=\sum_{\ell=1}^9 A_\ell M_{O_\ell}(s)
 +\sum_{h=1}^7\frac{W_h}{d_h}G_{\beta_h,i_h,j_h}(s),
\qquad A_\ell,W_h,d_h>0.
\tag{5}
\]
Its nine orbit representatives are
\[
\begin{gathered}
(0,0,0,3,1),(0,0,1,1,2),(0,0,2,1,1),\
(0,1,0,1,2),(0,1,0,2,1),(0,1,1,1,1),\
(0,2,0,2,0),(0,2,1,1,0),(1,1,1,1,0).
\end{gathered}
\]
The seven square labels \((\beta,(i,j),d)\) are
\[
\begin{gathered}
((0,1,0,1,0),(1,3),2),\quad((0,0,1,1,0),(1,2),1),\
((0,0,0,2,0),(0,2),2),\quad((0,0,0,2,0),(2,3),1),\
((0,0,0,0,2),(0,2),2),\quad((0,0,0,1,1),(2,4),1),\
((0,0,0,0,2),(0,4),1).
\end{gathered}
\]
All weights are specified exactly in the packet. The
[standalone checker](../../../code/5columns/square_profile_8_7_0_4/check.py)
constructs every quartic feature by sparse convolution and reconstructs
every term of (5) without importing the solver or generator catalogue.
Agent2's [different checker](../../../code/5columns/square_profile_8_7_0_4/audit.py)
uses all 625 choices of one column from each denominator: the contribution
is the product of the four chosen Z entries times the sum of their four
y entries, with the corresponding seed exponents. Both methods check
all 70 monomial coefficients exactly, including zero coefficients.
The quartic itself has52 positive,8 zero and10 negative coefficients;
its nonnegativity comes from (5), not coefficient signs alone.

Each squared-difference term in (4) is nonnegative on nonnegative seeds.
Each monomial-orbit term is positive on positive seeds. The last orbit
in (5) is \(a_0a_1a_2a_3\) with a strictly positive weight. Therefore
\[
\sum_jy_jN_j(s)>0,\qquad y\cdot B(s)>0\quad(s>0).
\tag{6}
\]
The exact target check gives
\[
y\cdot p=-1.
\tag{7}
\]
The [generic weighted-square theorem](../cyclic_quartic_square_cone/PROOF.md)
proves the positivity and actual-kernel implication in full; no optional
cyclic-center deficit generator is used in this literal certificate.

## 3. Why no positive kernel can realize the profile

For completeness, take any positive m-by5 kernel K and positive row
masses r. Let \(R_0=\sum_i r_i\), \(D_K(x)=K^T(r/(Kx))\),
\(S_K(x)=c/D_K(x)\). Suppose all actual cyclic direction equations hold:
\[
S_K(R^kz)=\lambda_kR^kq,\qquad k=0,1,2,3,\quad\lambda_k>0.
\tag{8}
\]
Euler summation \(\sum_jx_jD_K(x)_j=R_0\), and R-invariance of c,
force every \(\lambda_k=(\sum_jc_jz_j/q_j)/R_0\). At each phase, the
weighted sum of the positive normalized row posteriors is \(R^kp\).
Rotating each phase back and averaging the four phases gives
\[
p=\sum_i\frac{r_i}{R_0}B(K_i),\qquad
r_i/R_0>0,\quad\sum_i r_i/R_0=1.
\tag{9}
\]
This finite averaging uses no covariance assumption on K. By (6), its
y pairing is strictly positive, contradicting (7). Hence no positive
kernel, with any positive row count or row masses, realizes this profile.
An initialization converse is unnecessary for an exclusion: every actual
periodic original trajectory with this direction profile would give (8).

## 4. A larger exact marginal interval, including uniform five columns

The response identity (5) depends on q and Z but not on c. Put
\[
S=\sum_{j<4}z_j/q_j=198657/2048,\qquad
M=\sum_{j<4}y_jz_j/q_j,\qquad Y=y_4>0.
\]
Equation (7) is exactly
\[
M+2Y=-(S+2),\qquad M<0.
\tag{10}
\]
For column masses \(c(a)=(a,a,a,a,1-4a)\), \(0<a<1/4\), the target
pairing has the sign of
\[
aM+(1-4a)Y=Y-a(4Y-M).
\tag{11}
\]
Since \(4Y-M=6Y+S+2>0\), this is nonpositive for
\[
a\ge a_*:=\frac{Y}{6Y+S+2}
=\frac{1407681347597528885155966496600023131609572758980608}
{33132512370557308595142303156224745698125646601404895}.
\tag{12}
\]
Strict row-response positivity (6) also excludes equality at a_*.
Thus the SAME certificate excludes the profile for every
\(a\in[a_*,1/4)\). Exact rational comparison gives
\(1/24<a_*<1/23\); in particular the simple interval
**1/23≤a<1/4** is covered, including the original a=1/6 and uniform
five-column masses a=1/5. No claim follows below a_* from this pairing.

## 5. A fresh uniform-four-column problem

Restrict (5) to f=0. All seven square expressions remain nonnegative,
and three positive monomial-orbit terms survive, including
\(a_0a_1a_2a_3\). Thus the restricted quartic is strictly positive for
all four positive moving seed coordinates.

Now start a NEW four-column problem with profile
\(q^{(4)}=(256,128,1,16)\), uniform c=1/4, actual positive kernel K4,
and fresh target
\[
p^{(4)}=\frac{(131072,1,2048,65536)}{198657}.
\tag{13}
\]
Its input z and scaled Z are the first four entries of (1). The positive
four-column row-response numerator is precisely the restricted quartic
and its denominator is \(4\prod_i\sum_{j<4}a_{j-i}Z_j\).
A fresh Euler and four-phase average, exactly as in (8)--(9) with only
four coordinates, gives the target mixture for this actual problem.
The target pairing by the first four y entries is \(M/S<0\), by (10).
This contradicts the strict positive row-response pairing. No positive
four-column kernel realizes the profile. This is not a zero-marginal
limit of the five-column problem.

## 6. Six columns with two arbitrary positive fixed masses

Take six directions with moving profile (256,128,1,16) and both fixed
entries equal to1. Let their two fixed column masses be any positive
numbers summing to1−4a, with a in (12). If a positive six-column kernel
realized all four phase equations, merge its two fixed columns by
adding their matrix entries and adding their masses. At each input the
two fixed coordinates are both1, so every row denominator is unchanged.
Moving gradients are unchanged and the merged fixed gradient is their
sum, \((c_4+c_5)/\lambda_k\). Thus the merged five-column kernel would
realize the excluded profile at c(a), a contradiction. The original two
fixed columns need not be proportional. Uniform six-column masses are
the special case a=1/6 with fixed masses1/6 each.

## 7. A local open set of excluded direction profiles

No new solver or finite packet is needed for this qualitative corollary.
Set \(\widehat y=y+\tfrac12\mathbf1\). Euler's polynomial identity
\(\sum_jN_j=4\prod_iL_i\) gives
\[
P_{\widehat y}=P_y+2\prod_iL_i,\qquad
\widehat y\cdot p=-1/2.
\tag{14}
\]
Every coefficient of \(\prod_iL_i\) is strictly positive: each linear
form contains every seed variable with a positive coefficient. Keep the
seven weighted-square coefficients fixed in (5), and move the new
positive product term into its monomial remainder. All20 invariant
monomial coefficients of that remainder are now STRICTLY positive.

Those coefficients depend continuously on positive q via
\(Z=16(R^{-1}q)^2/(R^{-2}q)\). The target pairing is continuous in q
and in positive R-invariant column masses. Hence in some full relative
neighborhood of this profile and c, all20 remainder coefficients stay
positive and the target stays negative. The same seven nonnegative
square terms then exclude all those nearby direction profiles for every
positive row kernel. No width is claimed, and this is profile-exclusion
openness, not an open convergence theorem for actual input matrices.

The literal identity, marginal extension, fresh four-column bridge,
fixed-column merge and qualitative openness are complete analytic
arguments submitted for independent reviews. The alternative integer
point and closed marginal interval are now fully formalized; the original
rational-vector identity/stronger interval, fresh-four, merged-six and
profile-openness corollaries retain separate analytic status. See
[the exact formal scope](../../../results/5columns/square_profile_8_7_0_4/AGENT2_LEAN_AUDIT.md).

A separate small-integer alternative is proved in
[INTEGER_SEPARATOR.md](INTEGER_SEPARATOR.md): exact ceilings give
(7,184767,5,−19,6), target−108097/202753, and all20strict monomial
remainders with the same seven square weights. Agent2 independently
audited that proof. Its elementary1/6≤a<1/4 marginal consequence is
separate from the stronger rational-vector interval (12) above.
