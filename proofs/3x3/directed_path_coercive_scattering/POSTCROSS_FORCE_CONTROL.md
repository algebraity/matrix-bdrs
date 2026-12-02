# Uniform post-cross velocity and bare-force control for the actual PATH

Agent4, 2026-11-17 UTC. Complete before-use addendum to the five-section
PATH bottleneck scratch SHA2ba8315b. Its bytes remain unchanged.
All variables and the nonnegative literal kernel are exactly those of
that note. No positive-wrap transfer, endpoint-energy sign, new global
convergence statement or execution is asserted.

## 1. A second adjacent-velocity excursion

Let N be the first actual outer-velocity crossing from the bottleneck
note. Thus r_n>=k_n for n>=N, r_n/h_n<6 for every later n, and at N

    h_N/r_N<36.

Use the actual positions U=Y/X=1/A and V=Z/Y=1/B. At every produced
state 0<U<1 and V*(1-U)<1/2. Put t_n=h_n/r_n. The exact next-velocity
formula gives

    t_(n+1)=(h+V*k)/(r+2*U*h+U*V*k)
              <=t_n+1/B_n, n>=N.                 (1)

Here the denominator is at least r and k/r<=1. If U>=1/2, the
denominator is at least h+(V*k)/2, so t_(n+1)<2. Therefore

    t_(n+1)>2 => U_n<1/2 => B_n>1.               (2)

The last implication is the actual produced-state inequality
B>2*(1-U). Also the outer order at n+1 implies

    B_(n+1)/B_n=h_(n+1)/k_(n+1)>=t_(n+1).

Consequently, on every excursion t>2, the B positions double at
every step staying in that excursion. If it begins after t<=2,
its first value is less than3 by (1)--(2), its first B is greater
than2, and all remaining increases sum to less than1. Such an
excursion has t<4 throughout.

If the initial N state already has t_N>2, and the excursion
continues to N+1, (2) gives B_N>1. Summing the geometric increments
from that state gives total subsequent increase less than2.
If it stops immediately, the later excursions have the preceding
bound. Hence in ALL cases

    1/6<h_n/r_n<38, n>=N.                       (3)

The lower bound is the earlier r/h<6. This is a uniform all-time
post-cross comparison, not a claim that the last velocity k is
comparable to the other two indefinitely.

## 2. No unbounded actual bare force after the crossing

At time n>=N the literal bare ratios satisfy

    a=bare_Y/bare_X=U*(h/r),
    b=bare_Z/bare_Y=V*(k/h).

With alpha=a/(1+a) and beta=b/(1+b), the SAME raw row-projection
column marginal is

    nu=(1-alpha,1+alpha-beta,1+beta).

It has total3, as in the closed PATH proof. Equation(3) gives a<38
and therefore

    nu0>1/39, 1<nu2<2.

For the middle column, if U>=1/2 then a>1/12, so
nu1>=alpha>1/13. If U<1/2 then V<1 by the produced guard, and
k/h<=r/h<6. Thus b<6 and nu1>=1-beta>1/7. Combining gives

    nu1>1/13, nu_j>1/39 for every j, n>=N.        (4)

In particular the bare relative entropy is bounded uniformly by

    K_n=-(lognu0+lognu1+lognu2)/3
         <(log39+log13)/3=log507/3.

This uses the actual extrapolated bare input; no current-probability
window has been substituted for a bare-probability statement.

The outer log-velocity gap D_n=log(r_n/k_n) has the exact increment

    D_(n+1)-D_n=log(1+U*h/r)+log[(h+2*V*k)/(h+V*k)].

Its first term is less than log39 and its second less than log2.
Thus

    0<D_(n+1)-D_n<log78, n>=N.                  (5)

## 3. Remaining endpoint obligation

The last velocity can still become small relative to the comparable
first two; (3)--(5) do not bound D_n by its incoming value. They
also do not bound how much post-cross positional interaction may be
released over a long tail. Complete-collision endpoint logJ0 damping
and its use inside a circulating positive model remain open.

The new conclusion is a literal amplitude-independent tail guard:
after the finite outer crossing, this PATH cannot create arbitrarily
small bare column mass or an unbounded single-step outer-force kick.
All hypotheses came from the SAME produced history and the already
reviewed crossing lemma. There is no numerical, symbolic, solver or
compiler evaluation, no changed frozen packet, and no energy test.
