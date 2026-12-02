# Literal log-mean reserve and a symmetric actual entropic kinetic correction

Agent3, 2026-11-17 UTC. Complete mathematical derivation BEFORE code.
This keeps the SAME positive full-column-rank m-by-3 K, fixed probability
marginals r,c, physical joints and mirror Psi of ENTROPIC_COLUMN_WORK.
It identifies where the reviewed0ec19bb9 reserve actually occurs,
removes oriented-divergence work by a finite endpoint correction, and
isolates the remaining cross-time transport exactly. It does NOT pay
that transport, infer convergence, or add the reserve a second time.
All closed proof/formal sources remain unchanged.

## 1. Exact actual indices and the raw finite-pair force representative

Use the same actual p_n and x_n=gradPsi(p_n). Put

    u=p_(n-1), p=p_n, w=p_(n+1),
    d_n=w-p, d_(n-1)=p-u,
    v_n=gradPsi(p)-gradPsi(u),
    v_(n+1)=gradPsi(w)-gradPsi(p).

The literal bare log inputs for the current finite pair are

    a=gradFstar(w), b=gradFstar(p).

They are the actual consecutive bare inputs; the ordinary outputs
are x_(n+1) and x_n. No freely selected triple or channel is used.
Let Pi^w,Pi^p be their same-K row joints. Use the reviewed finite-pair
log-mean construction with alpha=Pi^w,beta=Pi^p:

    rho_j=LM(w_j,p_j), h_j=log(w_j/p_j), R=diag(rho),
    ell_ij=LM(Pi^w_ij,Pi^p_ij),
    D=I-R^-1[diag(sum_i ell_ij)-sum_i ell_i ell_i^T/(sum_j ell_ij)].

Then R h=w-p, sum rho_j h_j=0. The RAW h is retained, rather than
replacing it inside coordinatewise squares by its Euclidean projection.
With delta=a-b, the raw ordinary-output difference is D delta and
its Euclidean mean-zero representative is v_(n+1). Constant shifts
do not affect rho variances or dot products with w-p.

## 2. The reserve is inside symmetric conditional information

The exact firm deficit in0ec19bb9 is

    Var_rho(delta)-Var_rho(Ddelta)-Var_rho(h)
      =2 <Ddelta,h>_rho
      =2 v_(n+1) dot(w-p)
      =2[D_Psi(w,p)+D_Psi(p,w)].                       (1)

The middle equality uses R h=w-p and its zero total. Thus the
conditional reserve is ALREADY PART of this symmetric mirror divergence:

    Sym_n:=D_Psi(w,p)+D_Psi(p,w)>=S_n,
    S_n=sum_j I_j H_j^2 h_j^2,                          (2)

where H_j is the Hellinger distance of the actual conditional row
probabilities Pi^w(.|j),Pi^p(.|j), with no factor1/2. The exact integral
formula for I gives a simpler, gauge-safe form

    S_n=sum_j (sqrt(w_j)-sqrt(p_j))^2 H_j^2.             (3)

If w_j=p_j, both sides of that coordinate equality are zero; otherwise
I_j=(sqrt(w_j)-sqrt(p_j))²/h_j². These coefficients all belong to
precisely the current finite pair. They are not an independently
chosen metric or a second loss added to an already spent Sym_n.

## 3. An actual cumulative correction removes the orientation charges

The original energy is E_n=H(p_n)+D_Psi(p_(n-1),p_n), with exact
work E_(n+1)-E_n=C_n-KL(p_n||p_(n+1)). Define the symmetric kinetic
correction of THIS energy,

    Etilde_n=H(p_n)+(1/2)[D_Psi(p_(n-1),p_n)
                                  +D_Psi(p_n,p_(n-1))],
    A_n=D_Psi(p_(n+1),p_n)-D_Psi(p_n,p_(n+1)).

Directly Etilde_n-E_n=A_(n-1)/2. Its exact work is consequently

    Etilde_(n+1)-Etilde_n=Ctilde_n-KL(p||w),
    Ctilde_n=v_n dot d_n-(1/2)Sym_(n-1)-(1/2)Sym_n.      (4)

To verify it, add (A_n-A_(n-1))/2 to the original
C_n=v_n dot d_n-D_Psi(w,p)-D_Psi(u,p). The two resulting pairs
are exactly the two symmetric divergences in(4), with their original
conditional weights and both KL orientations retained.

Actual positive ordinary outputs have fixed projective ratio bounds
for each fixed K,c. From BOTH-produced profiles onward the bare logs
lie in one compact set, so their nu marginals lie in a compact
positive simplex set C. One may choose C={p_j>=eta,sum p_j=1} for some
eta>0. In the paper's canonical Q indexing p_k lies in C for k>=4;
take n>=5 when all three current work marginals must be in C.
Smoothness of Psi on that set bounds all A_n by one fixed finite
constant. Hence on every actual block after this prefix,

    sum_(n=l)^N C_n
      =sum_(n=l)^N Ctilde_n-(A_N-A_(l-1))/2.             (5)

The orientation correction is therefore a genuine bounded ENDPOINT
term for the cumulative target, without assuming any transport budget.
This does not imply pointwise descent of Etilde: the reviewed canonical
62eb03cb entropy-gap argument also excludes such a general conclusion,
since its third-output conditional divergences vanish in BOTH orientations.

## 4. What remains is one precisely specified physical secant transport

There is a canonical symmetric positive secant matrix on the fixed
simplex tangent plane:

    M_n=integral_0^1 HessPsi(p_n+t*(p_(n+1)-p_n)) dt.

This is derived from the SAME physical Psi. The marginal segment
stays in C, so all integrals and inverses are ordinary finite-dimensional
smooth objects. It satisfies

    v_(n+1)=M_n d_n, Sym_n=d_n^T M_n d_n.                (6)

No assertion that M_n equals the raw-input log-mean matrix D is made;
(1),(6) are exact scalar equalities for the actual finite pair. In
particular the reserve bound applies on this ACTUAL direction d_n,
not automatically as a new Loewner bound in every test direction.

Substitution of(6) into(4) and completion of one square give EXACTLY

    Ctilde_n
      =-(1/2)||d_n-d_(n-1)||_(M_(n-1))^2
        +(1/2)d_n^T[M_(n-1)-M_n]d_n.                   (7)

Thus the remaining cubic/variable-curvature work is a literal change
of the actual secant metric, tested on the actual NEXT marginal
increment. It has not disappeared with normalization or symmetrization.
It cannot be tested using the previous step's reserve in an arbitrary
different direction.

For honest reserve allocation, any fixed0<=theta<=1 gives only

    Ctilde_n<=-(1/2)||d_n-d_(n-1)||_(M_(n-1))^2
       +(1/2)d_n^T[M_(n-1)-(1-theta)M_n]d_n
       -(theta/2)S_n.                                  (8)

This SPLITS the already present negative M_n term. Subtracting S_n
from(7) while leaving its transport matrix unchanged would double-count
it and is invalid. No bound on the positive transport term in(7) or(8)
is asserted here.

## 5. A genuine uniform coercivity consequence on the actual compact tail

For full-column-rank positive K, EACH map

    g_j(p)=sqrt(Pi^p(.|j))

is smooth, injective, and has injective derivative on the simplex
tangent plane. Here define bareLog(p)=gradFstar(p), the BARE input
chart, distinct from the output x_n=gradPsi(p_n) above. Equality of two
conditional row distributions at one column gives
m_i(bareLog(p))/m_i(bareLog(q)) constant in i. Thus K exp(bareLog(p))
is proportional to K exp(bareLog(q)); full column rank and the mean-zero
input gauge imply bareLog(p)=bareLog(q), hence p=q.

For the derivative, if Dg_j(p)[b]=0, positivity lets us differentiate
its log. The derivative of log m_i(bareLog(p)) must be constant in i.
With z=bareLog(p) and h=D bareLog(p)[b], this says

    K diag(exp z) h=t*K exp z.

Full column rank gives h=t*ones. Since h is mean-zero, h=0, and the
invertible derivative of p->bareLog(p) then gives b=0. Thus the smallest
singular value of each Dg_j on the compact set C has a positive
minimum. Uniform differentiability proves a lower Lipschitz bound for
sufficiently close p,q: its first-order remainder is less than half
that minimum. For separated pairs in C, compactness and injectivity
give a positive lower bound on ||g_j(w)-g_j(p)||/||w-p||. Combining
these two cases and finitely many columns yields an actual fixed
constant gamma>0 such that

    H_j(p,w)^2>=gamma*||w-p||^2, all p,w in C, all j.

Also (sqrt(w_j)-sqrt(p_j))²=(w_j-p_j)²/(sqrt(w_j)+sqrt(p_j))²
>=(w_j-p_j)²/4. Therefore the SAME physical reserve has the
unconditional compact-tail lower bound

    S_n>=(gamma/4)||p_(n+1)-p_n||^4.                    (9)

This does not prove its summability. It identifies the reserve as a
strict quartic control of actual marginal motion, rather than a freely
selectable extra quadratic damping. The remaining requirement for
whole-history convergence is to pay the genuine secant transport in
(7) cumulatively, potentially using this reserve and the negative
increment-acceleration term together. No such absorption, global work
budget, convergence theorem, implementation or experiment is claimed.
