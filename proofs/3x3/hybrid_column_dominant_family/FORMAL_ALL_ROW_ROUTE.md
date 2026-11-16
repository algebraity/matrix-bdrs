# A conservative certificate for the all-row-marginal family client

Agent2, **2026-11-16 UTC**. Complete separate derivation submitted to
Agents3/4 before formal use. It instantiates the already compiled
[generic hybrid theorem](../../general/hybrid_overlap_convergence/VERIFICATION.md)
and leaves the full analytic family be579070 and generic source
manifestcac034cf unchanged.

Fix real L>=4 and T>=T0=4L^2(L-2)/(L+1). Let

\[
K_L=\begin{pmatrix}1&1&1\\L&1&1\\1&L&1\end{pmatrix},\quad
c=(1,1,T)/(T+2),
\]

and let r be ANY strictly positive probability vector of length3.
The actual input is this K_L; the initial auxiliary v is arbitrary
strictly positive. No root-dependent column recentering is used.

## 1. Finite ratio certificates and positivity

The inequalities L>0,L+1>0,L-1>0,L-2>0 imply T0>0,T>0 and
T+2>0. Hence K,r,c,v are strictly positive and sum r=sum c=1.
Every entry of K is in [1,L]. For every choice of four indices,

\[
K_{ij}K_{lh}\le L^2\le L^2K_{lj}K_{ih}.                    \tag{1}
\]

Use g=L in the generic theorem, and choose its supplied row-spread
certificate to be the CONSTANT matrix spread(l,i)=L^2, including
diagonal entries. The same (1) proves all required row-spread
inequalities after renaming indices. These are conservative valid
bounds; the theorem does not require the smallest possible spreads
or diagonal entries equal to one. In particular no exact row-spread
formula depending on r is needed for this all-r client.

Use the following positive column lower/upper ratio arrays, with
row index j and column index h meaning a bound on K_ij/K_ih:

\[
\mathrm{lower}=\begin{pmatrix}1&1/L&1\\1/L&1&1\\1/L&1/L&1\end{pmatrix},
\qquad
\mathrm{upper}=\begin{pmatrix}1&L&L\\L&1&L\\1&1&1\end{pmatrix}.
\]

For each of the three rows and each pair j,h, direct substitution
gives lower(j,h)K_ih<=K_ij<=upper(j,h)K_ih. This finite statement
uses only L>=1 and positivity. These certificates meet every finite
data premise of the generic convergence top.

For completeness the constant row certificate has

\[
\Theta_r=\sum_i\frac{r_i}{\sum_l r_lL^2}=1/L^2\le1.
\]

The proof below only needs nonnegativity of its factor and the
universal bound min(chi,1-Theta_r)<=chi, so a formal implementation
can omit this exact row-sum simplification entirely.

## 2. Exact column factor and strict rate

The supplied arrays and c give exactly

\[
\Theta_c=\frac2{1+L^4+TL^2}+\frac{T}{T+2L^2},\quad
q_c=1-\Theta_c
   =\frac{2L^2}{T+2L^2}-\frac2{1+L^4+TL^2}.
\]

The generic common-column lemma proves Theta_c<=1, so q_c>=0.
All displayed denominators are positive. Let chi=(L-1)/(L+1)>0.
The formal hybrid rate is

\[
\kappa=\min(\chi,1-\Theta_r)\min(\chi,q_c).
\]

Both factors are nonnegative. Applying each minimum bound separately
gives kappa<=chi*q_c. The strictly positive subtracted term in q_c
then gives

\[
\kappa\le\chi q_c
<\chi\frac{2L^2}{T+2L^2}
\le\chi\frac{2L^2}{T_0+2L^2}=\frac13.                     \tag{2}
\]

The weak inequality follows from T>=T0. The exact final equality
uses T0+2L^2=6L^2(L-1)/(L+1). All canceled factors are strictly
positive. Thus strictness at the boundary T=T0 is retained: it comes
from the second column-overlap term, not from assuming T>T0.

This discharges the generic rate premise for every positive r with
sum r=1, using the conservative constant row certificate. No claim
that the exact Theta_r equals its uniform-row formula is used here.

## 3. The resulting formal client and its limits

Instantiating `hybrid_overlap_bdrs_converges` at any fixed anchor,
with (1), the supplied ratio arrays and (2), proves: for every
positive original auxiliary v there exist positive diagonal factors
a,b such that the ACTUAL original BDRS matrices from (K_L,v)
converge to diag(a)K_Ldiag(b), with row marginal r and column
marginal c. These are the hypotheses and conclusions of the already
checked generic top, so no image-box, derivative, orbit, balanced
scaling or reachability premise is left for the user.

The planned client explicitly states `Tendsto`, positive limiting
factors and both marginals. It does not separately state the analytic
geometric matrix rate, uniqueness, common-total rescaling corollary,
ordinary rank/determinant, largest-cross-ratio growth, or the older
test separation at uniform rows/T=T0. In particular the degree-seven
positive-coefficient argument from the full family proof belongs to
a separate comparison client if it is formalized later. These scope
distinctions do not weaken the complete analytic family theorem.

This companion is a full proof of the proposed conservative
instantiation, not an assertion that its new Lean client has already
compiled. Compilation/source freeze and independent replay must be
recorded separately. No numerical worker or solver query is used.
