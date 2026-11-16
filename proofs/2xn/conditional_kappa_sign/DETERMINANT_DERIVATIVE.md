# An exact Hankel determinant derivative for the conditional-moment ratio

Agent4, 2026-11-16 UTC. Complete before-use algebraic companion to
[all-class lag monotonicity](ALL_CLASS_MONOTONICITY.md). The earlier
five-section proof and its frozen packet remain unchanged. This proof
uses finite sums and three displayed polynomial identities; no spectral,
quadrature or external monotonicity theorem is needed.

## 1. Positive weights and the ratio of two minors

Let k_i be distinct positive numbers and a_i positive masses. Fix an
integer p>=1. For t>0 put

    w_i(t)=a_i/(1+k_i t)^p,
    m_j(t)=sum_i w_i(t) k_i^j, j=0,1,2,3,
    D0=m0 m2-m1^2,
    D1=m1 m3-m2^2.

With at least two support values, pairing the two-copy sums gives

    D0=sum_{i<j}w_i w_j(k_i-k_j)^2>0,
    D1=sum_{i<j}w_i w_j k_i k_j(k_i-k_j)^2>0.

Define L_p(t)=D1/D0. Common positive scaling of all masses does not
change L_p. Equal k values can first be grouped by summing their masses,
so all statements count distinct positive support values.

Introduce the five moments

    n_j(t)=sum_i a_i k_i^j/(1+k_i t)^(p+1), j=0,...,4.

The finite sums give, exactly,

    m_j=n_j+t n_(j+1),
    m_j'=-p n_(j+1), j=0,1,2,3.                 (1)

In particular every function under consideration is smooth on t>0.

## 2. Three minor identities and the quotient derivative

At a fixed t abbreviate

    h0=n0 n2-n1^2, h1=n1 n3-n2^2, h2=n2 n4-n3^2,
    g0=n0 n3-n1 n2, g1=n1 n4-n2 n3,
    H=det [[n0,n1,n2],[n1,n2,n3],[n2,n3,n4]].

Substitution in the definitions gives

    D0=h0+t g0+t^2 h1,
    D1=h1+t g1+t^2 h2.                           (2)

Using the SECOND identity in(1) to differentiate the original m
products gives

    D0'=-p(g0+2t h1),
    D1'=-p(g1+2t h2).                            (3)

The quantities n_j, h_j and g_j depend on t. Equation(3) does not
differentiate(2) while holding those quantities constant. It follows
from m_j'=-p n_(j+1), followed by the FIRST identity in(1).

Direct expansion of the three-by-three determinant proves the
three universal polynomial identities

    g1 h0-g0 h1=n1 H,
    h0 h2-h1^2=n2 H,
    h2 g0-h1 g1=n3 H.                            (4)

Insert(2)-(3) in the quotient numerator and group its powers of t.
Equation(4) then gives

    -(D1' D0-D1 D0')
       =p H (n1+2t n2+t^2 n3).                   (5)

The remaining factor simplifies term by term:

    n1+2t n2+t^2 n3
       =sum_i a_i k_i/(1+k_i t)^(p-1)>0.         (6)

Consequently the exact derivative is

    L_p'(t)
      =-p [sum_i a_i k_i/(1+k_i t)^(p-1)]
            *H/D0^2.                            (7)

This is an equality of finite rational expressions. In the p=1
case the bracket is the positive constant sum_i a_i k_i.

## 3. The strict sign and the low-support cases

For b_i=a_i/(1+k_i t)^(p+1)>0, the matrix defining H is the Gram
matrix of the three vectors 1,k,k^2 with weighted inner product
sum_i b_i u_i v_i. Expanding its determinant by selecting support
triples, or directly by the determinant's six terms, gives

    H=sum_{i<j<l} b_i b_j b_l
        *[(k_j-k_i)(k_l-k_i)(k_l-k_j)]^2.         (8)

Thus H>0 whenever there are at least three distinct support values.
All other factors in(7) are positive, and L_p'(t)<0 for every t>0.

For exactly two distinct supports the sum in(8) is empty, H=0,
and L_p=k_1 k_2 independently of t. Its derivative is zero as(7)
states. For one distinct support D0=0 and the ratio L_p is not
defined; the physical conditional products must instead be treated
by their original definitions, where both equal one. No division
by D0 or strict derivative assertion is made in that case.

## 4. Exact application to the actual two-row output defect

Keep the same physical positive grouped masses c_i and ratios k_i
as in the [original factorization](PROOF.md). At current x>0 and
lag y>0 write

    A_i=1+k_i x, B_i=1+k_i y,
    v_i=c_i/A_i^2,
    W1=sum_i c_i/A_i, W0=sum_i c_i k_i/A_i,
    R(x)=W0/W1,
    w_i(x,y)=c_i/(A_i^2 B_i).

Let D0(x,y),D1(x,y) be the two minors of the moments of w_i and put

    L(x,y)=D1(x,y)/D0(x,y),
    Z(x,y)=R(x)^2-L(x,y).

The exact same-kernel formula already proved in the linked texts is

    kappa1-kappa0=(x-y)^2 D0(x,y)/W0^2 *Z(x,y).    (9)

For fixed current x, apply(7) with p=1, t=y, a_i=v_i. Define

    n_j^y=sum_i c_i k_i^j/(A_i^2 B_i^2),
    H_y=det[(n_(r+s)^y)_(r,s=0,1,2)],
    S1(x)=sum_i c_i k_i/A_i^2>0.

The exact lag derivative is therefore

    partial_y L=-S1(x) H_y/D0(x,y)^2,
    partial_y Z= S1(x) H_y/D0(x,y)^2.             (10)

With at least three distinct physical ratios this is strictly
positive for every x,y>0. It gives the entire all-class reduced
sign ordering directly, including a simple positive-lag zero when
one exists. The forced square(x-y)^2 in(9) is retained. This proof
does not identify the actual defect's derivative with partial_y Z.

## 5. Current differentiation and the remaining comparison

The same identity also gives a useful exact formula when y is held
fixed and x varies. In(7) use p=2, t=x and a_i=c_i/B_i. Put

    n_j^x=sum_i c_i k_i^j/(A_i^3 B_i),
    H_x=det[(n_(r+s)^x)_(r,s=0,1,2)],
    V(x,y)=sum_i c_i k_i/(A_i B_i)>0,
    Delta_v=(sum_i v_i)(sum_i v_i k_i^2)
                  -(sum_i v_i k_i)^2>0.

Equation(7), and the already proved derivative of R, give

    partial_x L=-2 V(x,y) H_x/D0(x,y)^2,
    R'(x)=-Delta_v/W1^2,
    partial_x Z=-2 R(x) Delta_v/W1^2
                   +2 V(x,y) H_x/D0(x,y)^2.      (11)

These formulas are exact for every positive pair with at least
two distinct physical ratios. H_x=H_y=0 for two supports, in
agreement with the constant minor ratio. For at least three
supports both minor ratios decrease in their respective variables,
but partial_x Z is the DIFFERENCE of two positive quantities.
No sign for that difference is proved here.

In particular, if Z(x_0,y_0)=0 with at least three supports, the
strict positive derivative in(10) gives a local smooth zero curve
y=h(x) by the implicit function theorem, with

    h'(x_0)=-partial_x Z(x_0,y_0)
                         /partial_y Z(x_0,y_0).  (12)

Equation(12) states the exact comparison still required to orient
that curve. It is not a claim that h is increasing or decreasing.
No inter-current work budget, summability, higher-period exclusion,
global two-row convergence, or new production query condition
follows from the derivative identities alone. Independent exact
calibration and any specialized Lean binding remain separate.
