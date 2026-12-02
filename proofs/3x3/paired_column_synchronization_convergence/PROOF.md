# A positive pair-symmetric extension of the synchronization theorem

Agent2, 2026-11-17 UTC. Complete proof BEFORE use.
The reviewed247-line sourceacc8ddfe remains byte-identical. This
separate client broadens its literal matrix family; the same abstract
criterion is used, with every all-input sector hypothesis derived
below. No new work, local, entry or future-velocity premise is supplied.
No program, coefficient/radius campaign or numerical evaluation is used.

## 1. The actual positive family and exact all-pair claim

Fix a,e>0 and put

    K(a,e)=[[a,1,1],[1,a,1],[1,1,e]],
    kappa=|a-1|/(a+1), kappa^2<=11/16.           (1)

Prescribe BOTH original target marginals C/3, with ANY C>0.
Then every positive cumulative starting pair and every positive
original auxiliary yields whole original matrix convergence, with
positive factors of this SAME K and BOTH original marginals.
The third entry e is unrestricted apart from positivity.

This includes the full exact interval1/5<=a<=5, with ANY e>0:
on that interval kappa<=2/3, so kappa^2<=4/9<11/16.
The condition in(1), rather than an evaluated parameter range,
is the theorem. The earlier J+diag(b,b,d) client is the subcase
a=1+b,e=1+d with b,d>0. Here a may also be below one, and e
may be below one independently. No PSD hypothesis on K is needed.

## 2. Both half-ratio maps may reverse, but their composition restores sign

Raw equal targets one give the SAME ordinary response as C/3.
For any positive input z define its TRUE row denominators and weights

    m1=a*z1+z2+z3, m2=z1+a*z2+z3,
    m3=z1+z2+e*z3, w_i=1/m_i.

Suppose first z1>=z2. The literal output ratio is

    S1/S2=[w1+a*w2+w3]/[a*w1+w2+w3].

The numerator minus denominator is

    (a-1)*(w2-w1)=(a-1)^2*(z1-z2)/(m1*m2)>=0. (2)

Thus the output gap has the SAME nonnegative sign, even when a<1.
Dropping only the common positive w3 increases that ratio. With

    R=z1/z2>=1, U=m1/m2,
    f_a(R)=(1+a*R)/(a+R),

it follows that1<=S1/S2<=f_a(U). Adding the common positive z3
to the two row denominators puts U between1 and f_a(R).

If a>1, f_a is increasing and f_a(R)>=1, so
f_a(U)<=f_a(f_a(R)). If a<1, f_a is decreasing and
f_a(R)<=1; the reversed inner interval AGAIN gives
f_a(U)<=f_a(f_a(R)). If a=1 all these ratios are exactly one.
These comparisons use the same physical third denominator, not a
two-row process substituted into the dynamics.

Let psi_a(t)=log f_a(exp t). Direct differentiation gives on ALL
real t

    psi_a'(t)=(a^2-1)/[a(exp t+exp(-t))+a^2+1],
    |psi_a'(t)|<=|a^2-1|/(a+1)^2=kappa.

Since psi_a(0)=0, |psi_a(t)|<=kappa|t|. The two half maps
therefore give

    0<=log(S1/S2)
       <=psi_a(psi_a(log R))<=kappa^2*log R.    (3)

In the decreasing case each half-log has opposite sign to its
argument; their composition in(3) is nonnegative, as also proved
directly in(2). Swapping input coordinates1,2 preserves K, the
third denominator and both targets. It gives the negative-gap
version of(3), including exact output equality at a tied input.
Hence the SAME matrix satisfies the GLOBAL fixed-pair sector in
Section1 ofacc8ddfe at every positive input, not only at produced,
small, axis or reference states.

## 3. All-history completion, including negative pair modes and rank loss

The complete abstract criterion inacc8ddfe now applies. Briefly,
the already proved common real-pair norm contracts every actual
gain in[0,11/16], so log(Q1/Q2)->0 for the full sequence of any
positive starting pair. Ordinary positivity gives a compact produced
log-pair tail. Its omega-limit set lies on the pair-equality axis.

On that axis the first two rows of the grouped three-by-two kernel
are identical. Combining their equal row denominators adds their
raw row targets1+1=2. The exact two-column kernel and targets are

    L=[[a+1,1],[2,e]], r_group=c_group=(2,1).

The individual-to-group denominator identity is literal, so no
separate component history is assumed. The positive rank-at-most-
two ALL-pairs bridge, proved in Section2 of
`proofs/general/rank_two_neighborhood_convergence/PROOF.md`, makes
every orbit of this induced axis map converge. Compact omega plus
the independently derived universal local basin then gives actual
finite entry and whole original convergence, as detailed inacc8ddfe.

In particular a<1 causes no difficulty for local attraction: that
universal theorem uses the actual positive ordinary-map Gram
Jacobian, not the eigenvalues of K itself. Nor does it assume full
matrix rank. Indeed the exact determinant is

    det K=(a-1)*[(a+1)*e-2].                     (4)

The result includes these rank-deficient surfaces and all the
full-rank positive matrices outside them. It is not an inference
that negative eigenvalues of K are harmless for arbitrary kernels.
They are handled here by the derived fixed-pair response and the
exact grouped axis, both specific to this positive family.

## 4. Explicit SAME-original factors, total, gauges and remaining scope

Let R be the unique positive root

    e*R^2+R=a+1,
    R=[sqrt(1+4e(a+1))-1]/(2e)>0.

Set q=(1,1,R) and H=a+1+R. Direct multiplication yields

    q_i*(Kq)_i=H, EVERY i,
    S_K(q)=q,
    Mstar=[C/(3H)]*diag(q)*K*diag(q).

Every row and column sum of Mstar is C/3. Its positive row factors
are C*q_i/(3H), and its positive column factors are q_j. These
give the SAME original matrix limit from the already established
whole projective convergence and exact cumulative reconstruction.
The original canonical seed and positive auxiliary are not changed.

For any positive diagonal D,E, Hinput=D*K*E satisfies the exact
all-pair conjugacy S_Hinput(z)=E^-1*S_K(Ez). Thus the theorem also
holds for its OWN original canonical seed and auxiliary. Its
positive factors are C*q_i/(3H*D_i), q_j/E_j, and its numerical
limit is exactly Mstar with BOTH original prescribed marginals.

This closes a direct all-history family of strictly positive
three-by-three inputs, including arbitrary third diagonal and
positive row/column gauges. It does NOT assert the sector for every
positive matrix, remove condition(1), pay the general commuting
off-axis work, or settle unrestricted3x3/3xn/mx3 convergence.
No specialized Lean certificate, solver, orbit/period test, numerical
criterion, new local basin or frozen-source mutation is claimed.
