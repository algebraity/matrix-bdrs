# Global synchronization for two equal retentions at unequal matching targets

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This is a new concrete client of the fully reviewed ALL-input sector
theorem. The actual transpose, nonuniform targets and both possible
half-map reversals are retained. No pointwise delayed-storage sign,
computation, specialized Lean result or unrestricted theorem is assumed.

## 1. Exact positive data and theorem

Let w=(w0,w1,w2) have strictly positive entries. Choose real b,d with

    b>-min(w0,w1), d>-w2,
    H_ij=w_j+b_i*delta_ij, (b0,b1,b2)=(b,b,d).          (1)

Thus H is a STRICTLY positive three-by-three matrix, even when some
retentions are negative. Fix ANY lambda>0. The ORIGINAL prescribed
row and column targets are the same vector

    r=c=lambda*w, total C=lambda*(w0+w1+w2)>0.          (2)

Set

    A=(w0+b)*(w1+b)>0, B=w0*w1>0,
    chi=abs(sqrt(A)-sqrt(B))/(sqrt(A)+sqrt(B)) in[0,1).

Assume only the additional coefficient condition

    chi^2<=11/16.                                     (3)

Then EVERY positive cumulative starting pair for the ACTUAL response
at(1),(2) converges in direction to ONE fixed column. The original
matrix algorithm for this SAME H and EVERY positive original auxiliary
converges with positive factors and BOTH ORIGINAL individual margins.
The third retention d has no further bound, and w0,w1 need not agree.
The same statement holds for arbitrary positive row/column gauges of H.

Sections 2--3 derive every sector premise, including exact ties and
the decreasing-half case. Section4 identifies the fixed column and
original limit explicitly. Section5 gives the literal heterogeneous
diagonal-enhancement interpretation and its scope.

## 2. An elementary absolute log bound for a positive two-by-two half

For positive numbers a0,a1,a2,a3 define

    f(R)=(a0*R+a1)/(a2*R+a3), R>0,
    psi(t)=log f(exp t), t real.

The derivative is exactly

    psi'(t)=(a0*a3-a1*a2)/
         [a0*a2*exp(t)+a1*a3*exp(-t)+a0*a3+a1*a2].

AMGM of the first two positive denominator terms gives the lower bound
(sqrt(a0*a3)+sqrt(a1*a2))^2. Consequently the global magnitude bound is

    abs(psi'(t))<=abs(sqrt(a0*a3)-sqrt(a1*a2)) /
                         (sqrt(a0*a3)+sqrt(a1*a2)).   (4)

All logarithms, divisions and square roots have strictly positive
arguments. If a0+a1=a2+a3 then psi(0)=0, so the scalar mean-value theorem
on the WHOLE real line bounds abs(log f(R)) by the coefficient in(4)
times abs(log R). The determinant may have either sign or vanish;
no half-map is presumed increasing.

We will also use the elementary fact that adding the SAME nonnegative
number to a positive numerator and denominator moves their ratio toward1.
It therefore cannot increase the absolute log ratio, regardless of which
ratio lies above1. This fact is applied at the actual input, not by
freezing a background between times or between the two halves.

## 3. The SAME actual response has two halves, one common chi and restored sign

For any positive z put u=w0+w1, v=w2, and

    m0=(w0+b)*z0+w1*z1+w2*z2,
    m1=w0*z0+(w1+b)*z1+w2*z2,
    m2=w0*z0+w1*z1+(w2+d)*z2,
    V=sum_i w_i/m_i>0.

These are the literal row denominators Hz. The column denominator at
the ORIGINAL row targets is

    [H^T(r/m)]_j=lambda*w_j*[V+b_j/m_j].

Its bracket is strictly positive, because H and r are strictly positive.
The ACTUAL ordinary response is therefore, exactly,

    S_H(z)_j=1/[V+b_j/m_j].                          (5)

This formula follows from the TRANSPOSE and cancels the prescribed
lambda*w_j. It is not the unweighted transpose of a symmetric kernel,
nor a replacement of the target by a uniform vector.

Let R=z0/z1 and t=log R. Before the common positive background w2*z2
is added, the first half ratio is

    f_in(R)=[(w0+b)*R+w1]/[w0*R+w1+b].

Its numerator and denominator agree at R=1. Their cross products in(4)
are exactly A,B, so the first half has global absolute-log coefficient
chi. Adding the ACTUAL background gives

    abs(log(m0/m1))<=chi*abs(t).                     (6)

For the second half put

    U0=(w0+b)/m0+w1/m1>0,
    U1=w0/m0+(w1+b)/m1>0,
    h=w2/m2>0.

Equation(5) gives S0/S1=(U1+h)/(U0+h). Before this second common
background is added, its ratio has the exact expression

    U1/U0=f_out(m0/m1),
    f_out(s)=[(w1+b)*s+w0]/[w1*s+w0+b].

Again its value at1 is1 and its two cross products are the SAME A,B.
Thus (4),(6), followed by common-background damping, give

    abs(log(S0/S1))<=chi^2*abs(log(z0/z1)).           (7)

The correct output sign is independent of both half-map signs:

    (U1+h)-(U0+h)
          =b*(1/m1-1/m0)=b^2*(z0-z1)/(m0*m1).       (8)

Hence log(S0/S1) has the same weak sign as log(z0/z1), and is exactly
zero when z0=z1. If b<0 both individual halves decrease, but (7),(8)
still hold. If b=0 the output pair is identically tied.

Combining (3),(7),(8) yields the literal ALL-positive-input sector

    log(S0/S1)=ell(z)*log(z0/z1), 0<=ell(z)<=11/16,   (9)

with ell(z)=0 on the zero input gap. No produced-profile constraint or
assumed attraction field occurs in(9). The entire third row participates
in the positive background h, with its actual possibly negative d.

Apply the reviewed generic SECTOR_CRITERION.md acc8ddfe to these exact
positive H,r,c. Its real pairStorage contracts EVERY actual gap pair by
99/100; its tied-column m-by-2 bridge and derived physical local basin
then prove WHOLE-history all-pair attraction. No rank/PSD, entry time,
work, future velocity or one-step energy hypothesis is left unproved.

## 4. Exact common fixed column and SAME-original matrix limit

Continue u=w0+w1>0,v=w2>0. There is a unique positive root R of

    (v+d)*R^2+(u-v)*R-(u+b)=0.                      (10)

Indeed v+d>0 and u+b>0, so this quadratic has one positive and one
negative root. Equivalently use the positive square root of its strictly
positive discriminant. Define

    q=(1,1,R), h0=u+b+v*R>0.

Then (Hq)_0=(Hq)_1=h0, while (10) gives R*(Hq)_2=h0.
Thus q_i*(Hq)_i=h0 at EVERY coordinate. Moreover H is self-adjoint
for the fixed w-inner product, since

    w_i*H_ij=w_i*w_j+w_i*b_i*delta_ij=w_j*H_ji.

With the original targets lambda*w this proves S_H(q)=q exactly:
its column denominator is lambda*w_j*(Hq)_j/h0, and division of
lambda*w_j gives h0/(Hq)_j=q_j. Applying the common all-pair attraction
theorem to this stationary pair identifies its common normalized fixed
column with q/q2. There is no dependence on the starting pair.

For the SAME original H and arbitrary positive auxiliary, the literal
constructor Q0=1/v_initial,Q1=ones is covered. Projective R1 gives

    left_i=lambda*w_i*q_i/h0>0, right_j=q_j>0,
    Mstar_ij=(lambda/h0)*w_i*q_i*H_ij*q_j.            (11)

Its row sums are lambda*w_i because q_i*(Hq)_i=h0. By the displayed
w-self-adjointness, its column sums are lambda*w_j for the SAME reason.
Thus BOTH ORIGINAL individual margins and arbitrary original total C
are literal. All entries of Mstar are positive even in a mixed signed
retention case, since positivity concerns H itself.

For Hprime_ij=A_i*H_ij*B_j with arbitrary positive A_i,B_j, the exact
response relation is S_Hprime(z)=B^(-1)*S_H(B*z). The transformed cumulative
pair is (B*Q0,B*Q1), hence remains arbitrary positive; its current vector
is not reset to ones. At a canonical original Hprime seed it is
(B/v_initial,B). The positive factors of Hprime are exactly

    left'_i=lambda*w_i*q_i/(h0*A_i), right'_j=q_j/B_j.

They produce the same numerical Mstar and BOTH same prescribed margins.
Finite row/column relabeling carries the data, targets and factors along.

## 5. Heterogeneous matching-target interpretation and exact limitations

For the literal positive symmetric enhancement

    K=J+diag(beta0,beta1,beta2), beta_i>-1,

at matching targets lambda*w, suppose

    beta0*w0=beta1*w1=b, beta2*w2=d.

Then K*diag(w)=H exactly, so the positive column-gauge conclusion above
applies. Condition(3) can be written without the target scale as

    [abs(sqrt((1+beta0)*(1+beta1))-1) /
            (sqrt((1+beta0)*(1+beta1))+1)]^2<=11/16. (12)

There is NO analogous condition on beta2, except beta2>-1. Its retention
d may differ from b and may have the opposite sign. When w0=w1, the
first two beta values agree and this reduces to the reviewed uniform
pair-symmetric coefficient formula. For general w0!=w1 this is a genuine
unequal-target, unequal-diagonal client, with the actual transpose/targets
already proved above. It extends the common-retention matching family
when d differs, without claiming three arbitrary retention clocks.

No matrix-rank or positive-semidefinite hypothesis appears. Rank loss
and indefinite strictly positive inputs are covered wherever (1)--(3)
hold. The conclusion does not follow from ordinary Sinkhorn convergence,
commuting linear projections, a delayed trace sign, or a new normalizing
gauge. It follows from the fully derived ALL-input sector and the existing
whole-history theorem. The case of three unrelated retentions, generic
positive chiral kernels and unrestricted small shapes remains OPEN.
No numerical choice, experiment, specialized Lean/code scope expansion,
or frozen-source mutation is introduced by this before-use derivation.
