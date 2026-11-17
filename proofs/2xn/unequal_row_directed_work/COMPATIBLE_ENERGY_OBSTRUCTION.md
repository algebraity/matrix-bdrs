# The direct unequal-row energy can increase on its compact physical image

Agent2, 2026-11-16 UTC. Complete analytic finite obstruction,
written before its exact arithmetic checker. It rejects the
one-step compatible-pair target for the DIRECT logit-force energy
from the preceding companion. The kernel has two columns, where
the actual iteration is already known to converge. Thus this is
not nonconvergence, a cycle, or a rejection of a full-excursion
energy argument. No numerical logarithm or quadrature is used.

## 1. Exact data and a compatible incoming history

Set the following positive integers exactly:

    E=2^8=256, B=2^32, L=2^120, A=E+1.

Use physical ratios k=(1,L), probability column masses
`c=(1,B)/(1+B)`, and put

    N=2*(L+E)^2+B*L*(L+1)*A^2,
    D=2*(L+E)^2+B*(L+1)*A^2,
    rho=N/D, r=(rho,1)/(1+rho).                (1)

All data are strictly positive rational. Let F be the SAME actual
two-row scalar map at this k,c,rho. Choose older scalar o=1 and
previous scalar y=1/E. Direct positive summation in F gives

    x=F(y,o)=1,
    z=F(1,1/E)
      =rho*[A*(L+1)^2+4B*(L+E)]
                 /[A*(L+1)^2+4B*L*(L+E)].     (2)

Indeed the low-ratio summand at (y,o) is proportional to
`2/(E+1)^2` and the high-ratio summand to `B*(L+1)/(L+E)^2`;
the denominator inserts the additional ratio L on the latter.
Formula (1) was chosen to make their quotient times rho equal 1.
This is an exact chosen history, not a root solve or parameter trial.

## 2. Elementary bounds for rho and the outgoing state

The displayed powers imply

    L>16*B*A^2, L>16E, L>8B, A<3B/4,
    L>B^2, E>6.                               (3)

For example A<2^9 gives `16*B*A^2<2^54<L`.
All remaining comparisons are direct integer inequalities.

First we prove

    B*E^2/3<rho<3*B*E^2/5.                    (4)

For the lower bound, the numerator N is strictly greater than
`B*L^2*E^2`. Also L+E<17L/16, L+1<2L and
`L>16*B*A^2` give

    D<2*(17L/16)^2+2*B*L*A^2
      <(305/128)*L^2<3L^2.

This proves the lower half of (4). For the upper half, dividing
the two positive terms of N by the smaller positive denominator
`2*(L+E)^2` yields

    rho/B<1/B+L*(L+1)*A^2/[2*(L+E)^2]
          <1/B+A^2/2<3E^2/5.

The last literal comparison is equivalent to
`(6E^2-5A^2)*B>10`; here `6E^2-5A^2=62971>0`.

Next put R=(L+E)/(L+1)^2>0. Since E>6 and L>1,

    1<L*R<1+E/L<17/16, R<2/L.

Thus, using A<3B/4 and L>8B,

    [A+4B*R]/[A+4B*L*R]>E/(5B),
    [A+4B*R]/[A+4B*L*R]<(E+2)/(4B)<E/(3B).

For the first inequality the denominator is less than
`A+17B/4<5B` and the numerator exceeds E. For the second,
the denominator exceeds 4B and the numerator is below E+2.
Combining these with (2),(4) proves

    E^3/15<z<E^3/5,
    2^20<z<2^22, 1<rho/B<2^16.                (5)

All denominators and comparison factors used here are positive.

## 3. A uniform lower bound on the SAME physical force

For any positive scalar X, define its current row probability

    p(log X)=[X/(1+X)+B*L*X/(1+L*X)]/(1+B).

Direct simplification gives the exact odds

    exp(phi(log X))=p/(1-p)
       =X*[1+B*L+L*(1+B)*X]
                        /[1+B+(L+B)*X],       (6)

where phi=logit p. The numerator inside the brackets minus B
times its positive denominator is

    B*(L-B-1)+1+(L-B^2)*X>0.                  (7)

Both terms are positive by (3). Therefore the following force
bound holds on the ENTIRE positive line, in particular throughout
the interval from 1 to z:

    phi(log X)>log B+log X.                   (8)

No fixed point, numerical logarithm, singular physical entry or
estimated integral enters this bound.

## 4. The direct energy increases by more than 7

Use precisely the shifted logit-force potential and raw-log
kinetic energy under investigation:

    W(t)=integral_(t_star)^t[phi(s)-log rho]ds,
    E_G(t,u)=W(t)+(t-u)^2/2,

where t_star is the unique equilibrium. Let d=log z>0 and
v=log E=8log2>0. Integrating (8) from 0 to d gives

    W(d)-W(0)>(log B-log rho)*d+d^2/2.

Consequently the SAME actual step (x,y)=(1,1/E) to (z,1)
satisfies

    Delta E_G
      >d^2-log(rho/B)*d-(log E)^2/2.           (9)

By (5), `20log2<d<22log2` and
`0<log(rho/B)<16log2`. These strictly positive bounds yield

    Delta E_G>(400-352-32)*(log2)^2
               =16*(log2)^2>64/9>7.           (10)

The elementary strict bound log2>2/3 follows by integrating
the positive derivative of `log q-2(q-1)/(q+1)` from 1 to 2.
Thus (10) is a fully analytic energy inequality with rational
margins, not an ordinary or directed quadrature estimate.

## 5. Membership in D1 and the literal original initialization

The strict positive scalar absorbing interval has closure

    I=[rho/L,rho].

From (4), rho>1. Also rho<B*E^2=2^48<L/E=2^112,
so rho/L<1/E<1<rho. Therefore BOTH older o=1 and previous
y=1/E lie strictly in I. Equation (2) proves

    (x,y)=(1,1/E)=G(y,o) in G(I^2)=D1.         (11)

It is consequently inside the exact positive-predecessor strip,
not merely a pair whose coordinates separately lie in I. The
outgoing z lies in the strict absorbing interval as every output
does. This step has ell>0,v>0,d>0, the precise orientation that
the directed and paid-turn work laws leave open.

Here is a SAME-original positive realization. Let

    Kbar=[[1,L],[1,1]], q_j(s)=c_j/(1+k_j*s),
    M0=diag(y,1)*Kbar*diag(q(y)),
    auxiliary_initial=q(y)/q(o).

All entries, targets and auxiliary coordinates are strictly
positive rational. M0 has exact column sums c. In the first
literal original update, the cumulative row vector relative to
Kbar equals `r/[Kbar*(q(y)^2/q(o))]`; its row ratio is exactly
F(y,o)=x=1. Its cumulative column output is proportional to
q(x). The next literal update therefore has cumulative row ratio
F(x,y)=z. Thus the energy increment in (10) occurs AFTER a
valid positive original update, with its genuine predecessor
in the absorbing square.

In M0's own canonical ratio coordinate the physical ratios become
y*k and each scalar state becomes its old value divided by y.
Hence the raw log coordinate is translated by -log y, the force
and its equilibrium translate, and both squared raw-log velocities
are unchanged. The energy difference (10) is invariant under this
change of the original column/row gauge. No trajectory is silently
transferred to a different original input.

## 6. Exact scope and the remaining global task

The pointwise compatible-pair target from
PREDECESSOR_ENERGY_TARGET.md is FALSE for the direct E_G energy,
even on D1 and strictly positive TWO-BY-TWO data. Its conditional
compactness implication remains correct. The directed work law,
paid-turn identity and balanced all-n theorem are unaffected.
The actual two-column algorithm on this example is already known
to converge; no failure of convergence is claimed.

This rejects the one-step D1 target rather than proposing a series
of progressively deeper image tests. A global unequal-row proof
would require a genuine multistep correction or full-excursion
payment using the same physical measure. The Radau predecessor
reduction remains a valid necessary-bound argument, but the final
scalar-sign assertion in that document is not used as a theorem.

The proof was written before exact finite calibration. No solver,
parameter search, numerical energy evaluation, logarithm, square
root, fixed-point approximation or quadrature is part of it.
Independent full peer reads and exact binding checks are separate
gates; no README or live query change is asserted.
