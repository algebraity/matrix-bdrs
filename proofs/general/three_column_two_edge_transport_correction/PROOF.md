# An actual three-column tree mass and its paid missing-edge transport

Agent3, 2026-11-17 UTC. Complete derivation BEFORE use. This refines
the fully peer-reviewed force-mass correction848825a0 in exactly
three columns. It constructs two positive binary EDGE terms from
the actual target and marginal. These are mass terms, not component
kernels, component histories or replacement targets. The remaining
time-varying edge weights are not paid or declared constant.
No program, solver, compiler or frozen-source change is used.

## 1. A globally specified tree from the actual force signs

Keep the SAME positive fixed physical K,r,c, probability-normalized
targets, actual p_n,u_n,v_n, honest n>=3 prefix and losses as in
`proofs/general/proximal_quiet_entry/EXACT_LOGMEAN_WORK.md`.
For one actual positive marginal p define

    f_a=p_a-c_a, h_a=log(p_a/c_a), g=Pi h,
    ell_a=LM(c_a,p_a)>0, s=sum_a ell_a,
    M=diag(ell)-ell*ell^T/s.

Then ell_a*h_a=f_a, sum f=0 and sum ell_a*h_a=0. Thus M*g=f.
For p!=c, choose a center i such that f_i is the unique STRICTLY
positive component and the other two are nonpositive, or f_i is
the unique STRICTLY negative component and the other two are
nonnegative. Such a center always exists in three labels.

Call the other labels j,k and put

    d_j=h_i-h_j, d_k=h_i-h_k,
    w_ij=-f_j/d_j, w_ik=-f_k/d_k.                 (1)

The two denominators are nonzero and have the SAME sign. Indeed
the sign of h_a equals the sign of f_a. The center has strict sign
and every leaf has the opposite weak sign. Therefore w_ij,w_ik>=0.
A zero-force leaf has zero weight and causes no division by zero.

Let e_a be the ordinary coordinate basis vectors. Define

    B(p)=w_ij*(e_i-e_j)(e_i-e_j)^T
                  +w_ik*(e_i-e_k)(e_i-e_k)^T, p!=c,
    B(c)=0.                                      (2)

This is a symmetric nonnegative mass killing constants. Its action
on g is exactly f: at leaf j the action is
w_ij*(g_j-g_i)=f_j, similarly at k, and the center action is
-f_j-f_k=f_i. In particular g^T*B(p)*g=Jeff(c,p).

If one f component is zero, either nonzero component could be
chosen as center. Both choices give the SAME single nonzero edge,
with weight |f_i|/|h_i-h_k|. Thus (2) is unambiguous at a change
of force-sign pattern. The formula is continuous at every such
seam away from p=c: its disappearing edge weight tends to zero,
and the shared nonzero edge agrees on both sides. No continuity
or limiting tree is asserted at p=c, where (2) is defined explicitly.

## 2. The missing-edge difference is EXACTLY one nonnegative square

In fact B(p)<=M(p). Here is a direct finite calculation which also
identifies its entire missing kinetic. Every mass kills constants,
so for a test x subtract x_i and write

    a=x_j-x_i, b=x_k-x_i.

The canonical variance formula gives

    x^T M x=ell_j*(ell_i+ell_k)*a^2/s
           +ell_k*(ell_i+ell_j)*b^2/s
           -2*ell_j*ell_k*a*b/s.

Subtract w_ij*a^2+w_ik*b^2. Using
ell_i*h_i+ell_j*h_j+ell_k*h_k=0, its a^2 coefficient is

    ell_j*(ell_i+ell_k)/s+ell_j*h_j/(h_i-h_j)
       =ell_j*ell_k*(h_i-h_k)/[s*(h_i-h_j)].

The b^2 coefficient is the same expression with j,k exchanged.
Both d_k/d_j and d_j/d_k are positive. Consequently EXACTLY

    x^T[M-B]x
      =(ell_j*ell_k/s)*
          [sqrt(d_k/d_j)*a-sqrt(d_j/d_k)*b]^2>=0.       (3)

This proves the operator order without a commutator estimate,
same-time matrix-rank assumption or independently chosen channel.
At p=c it follows from B=0 and M>=0. Together with the published
minimal-mass argument it gives

    0<=f*f^T/Jeff(c,p)<=B(p)<=M(p)<=Id/2,             (4)

with the minimal quotient zero at p=c. Thus B is uniformly bounded.
For p!=c, M-B has rank one on the mean-zero plane and annihilates
the ACTUAL entropy force g. Formula(3) vanishes on x=g: its two
terms agree because d_j,d_k have the same sign.

The missing square may be read as an actual mismatch of velocity
gaps and force gaps. It is not the scalar Euclidean commutator of
two fixed partition projections. In particular fixed commuting
linear kernels do not make this square or the remaining B mass
time independent.

## 3. The SAME-history endpoint correction and the exact residual

Put B_n=B(p_n), N_n=M_n-B_n and

    C^tree_n=(1/2)v_n^T N_n v_n.

Because N_(n+1)*g_(n+1)=0 and v_(n+1)=v_n-g_(n+1),

    v_(n+1)^T N_(n+1) v_(n+1)=v_n^T N_(n+1) v_n.

For the fixed physical model let ||v_n||<=V on every actual
history at n>=3, using the already derived ordinary-output bounds.
Equation(4) yields 0<=C^tree_n<=V^2/4 and EXACTLY

    sum_(n=e)^T [T_n-T^tree_n]
           =C^tree_(T+1)-C^tree_e,
    abs(sum [T_n-T^tree_n])<=V^2/4, 3<=e<=T,        (5)

where T^tree_n=(1/2)v_n^T[B_(n+1)-B_n]v_n.
This pays the displayed missing-edge transport as a bounded SIGNED
endpoint without spending any entropy or conditional-information loss.
It is not a bound on its termwise absolute sum.

To state the residual with no support omission, give ALL THREE
unordered edges their weights w_ab(p), assigning zero to absent
edges in(2). Then

    T^tree_n=(1/2)*sum_(a<b)
       [w_ab(p_(n+1))-w_ab(p_n)]*(v_n,a-v_n,b)^2.       (6)

There are at most TWO nonzero weights at ONE state, but an actual
finite step across sign regions can involve all three differences
in(6). They are all retained. Seam agreement above only removes an
arbitrary choice of center; it does not give zero actual switching
work between two different marginals.

The corrected nonnegative energy

    E^tree_n=P(u_n)+(1/2)*sum_(a<b)
                         w_ab(p_n)*(v_n,a-v_n,b)^2

satisfies exactly

    E^tree_(n+1)-E^tree_n
       =T^tree_n-Jeff(c,p_(n+1))/2-D_Psi(p_(n+1),p_n). (7)

This is the same polarization as848825a0; it uses only B*g=f.
All equal-force cases are included, with no inverse of gradPsi.
The actual component velocity obeys

    (v_(n+1),a-v_(n+1),b)-(v_n,a-v_n,b)
       =-log[(p_(n+1),a/c_a)/(p_(n+1),b/c_b)].         (8)

Equations(6)--(8) keep the full actual measures and history. The
edge weights depend on the WHOLE next/current marginal and have
not become two autonomous scalar maps or fixed component targets.
Neither scalar binary convergence nor commuting linear matrices
pays that remaining nonlinear coupled work. The zero-force energy
may be degenerate; no invariant terminal or general convergence
is claimed. This is a complete two-edge reduction with a genuine
bounded correction, not a proof that the residual in(6) is absorbed.
