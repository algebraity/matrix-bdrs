# Independent exact replay of a complete vertex-entry trace

Root, 2026-11-17 UTC. Complete derivation BEFORE a separate replay
implementation. This uses the unchanged signed physical chart400d26,
vertex enclosure213c79, terminal-entry proof046ad536 and local basinbd63.
It does not use the separately derived analytic320-step entry bound.
The production dyadic graph is untrusted input to this replay.

## 1. Literal target and the meaning of an untrusted trace

Fix K0=[[1,11/2,10],[11/2,11/2,11/2],[10,11/2,1]],
Kd=K0+diag(d), with THREE independent d_i in [0,delta],
delta=2^(-k), integer k>=15. Both original targets are constant C/3
for arbitrary C>0. The exact signed physical map is

    s=(x+1)/2+e, t=(y+1)/2+f,
    z=(y/x^2,t/s^2,1), mi=sum_j Kd_ij*zj,
    Dj=sum_i Kd_ij/mi,
    eta=(-d0/2,d1,-d2/2),
    Gd(x,e,y,f)=(D0/D2,(sum_i eta_i/mi)/D2,x,e).

Every positive pair enters Bdelta=([1/10,10]x[-delta,delta])^2
after two updates. Every positive chart input has output X in
[1/10,10] and E in [-delta,delta]. These are proved global ranges.
The fixed local box is I^4 in the four profile coordinates x,s,y,t,
where T=10001/10000 and I=[1/T,T]. Reciprocation preserves I.
The local theorem applies throughout this parameter range.

An untrusted candidate supplies integers p>=1, N>=0, j in [0,N],
and j+1 four-coordinate boxes Y0,...,Yj. A coordinate [l,u]
represents the CLOSED real interval [l/2^p,u/2^p], with integer
l<=u. No printed PASS, claimed endpoint, digest or tested point
implies acceptance. The replay must establish every implication below.

## 2. An independent interval arithmetic and physical value graph

Use rational endpoint intervals [a,b] with exact fractions only.
Addition/subtraction use the extreme endpoint sums/differences;
multiplication takes min/max of all four endpoint products;
reciprocal requires 0<a<=b and gives [1/b,1/a]. Division is
multiplication by that positive reciprocal. Intersection takes the
maximum lower and minimum upper endpoint and rejects emptiness.
Every operation contains all real results on its input intervals.
There is NO intermediate rounding or reused production arithmetic.

On a whole state rectangle Y and the exact independent parameter
intervals [0,delta]^3, construct the literal graph in section1 using
these rational interval operations. Require the ENTIRE interval
lower bounds of x,y,s,t to be strictly positive. Then all row masses
and D2 have strictly positive lower bounds. Clip only the resulting
X/E outputs by their exact proved global ranges. Call the two
resulting intervals NX(P,Y) and NE(P,Y). By interval induction they
contain the corresponding actual outputs for EVERY fixed d in P
and every a in Y. Treating repeated d/state occurrences independently
inside interval operations enlarges their ranges and is sound.

The replayer constructs its own physical graph and exact fractions.
It must not import dyadic.py, signed_graph.py, vertex_graph.py,
production terminal predicates or any other production evaluator.

## 3. Independent reference extrema and the final image enclosure

Require also e_L,f_L>=-1/2. By213c79, X0 is increasing in x,
decreasing in y, and monotone in each residual at fixed x/y with
sign determined only by y/x^2-1. Therefore its extrema over Y
are among ALL SIXTEEN ordinary state vertices. Evaluate the literal
positive scalar K0 quotient at each vertex using exact fractions,
not an interval approximation, state centers or production endpoints.
Let A and B be the exact minimum and maximum of these values.

For kappa=1+delta, the entrywise K0<=Kd<=kappa*K0 comparison gives

    A/kappa^2 <= Xd(a) <= kappa^2*B

for every a in Y and every independent d in P. Define

    VX(P,Y)=NX(P,Y) intersect [A/kappa^2,kappa^2*B],
    V(P,Y)=(VX(P,Y),NE(P,Y),Y_x,Y_e).

Reject any failed positivity, residual or empty-intersection guard.
Both X bounds contain the SAME actual Xd; intersection is valid.
Actual E retains the complete uncertain small-eta computation.
The next previous state is the OLD current state. Thus

    Gd(Y) subset V(P,Y)  for EVERY fixed d in P.       (1)

This independent enclosure need not duplicate production rounding
or yield byte-identical endpoints. Its required relation to each
claimed next box is the exact set inclusion V(P,Yi) subset Yi+1.
If containment fails, the certificate is not accepted; no sampled
subpath, larger tolerance or production PASS substitutes for it.

## 4. Full input validation, root coverage and each chain link

Reject floating/nonfinite JSON numbers, duplicate keys, booleans
where integers are required, malformed boxes and reversed endpoints.
Validate the literal recipe method/version/shape3x3/anchor2/uniform
original targets, p>=1, k>=15 and N>=0. The source dimension is7,
there is one entire root leaf, and subdivision/derivative-product
counts are zero. Require j<=N, length(states)=j+1 and the reported
safe global entry bound j+2. These metadata checks identify the
target; they are not the mathematical evidence for acceptance.

Independently reconstruct the exact outward dyadic root recipe:
floor(2^p/10), 10*2^p, floor(-delta*2^p), ceil(delta*2^p),
repeated for current/previous coordinates. Require Y0 equals that
recipe, hence contains ALL of Bdelta. Require the encoded three
parameter intervals are exactly the outward dyadic enclosures of
[0,delta], while replay evaluates the exact smaller source [0,delta].
This retains independent parameters even if their interval tuples
are identical. Validate the exact root/parameter-bound strings and
scale/delta fields against the reconstructed recipe as well.

For EVERY i=0,...,j-1, compute V(P,Yi) independently as in sections2--3
and check rational endpoint inclusion in Yi+1 in every coordinate.
Require the saved next lag equals the saved OLD current coordinate
boxes, as specified by this trace format. Acceptance of one link
never substitutes for any other link. Exact arithmetic and induction
on i prove that every actual state starting in Bdelta, with its SAME
fixed d throughout, belongs to Yi at each index i.

## 5. Literal terminal test and original all-history consequence

From the last box Yj independently compute intervals x,s,y,t using
exact rational affine expressions. Require all their lower endpoints
are >=10000/10001 and all upper endpoints are <=10001/10000.
These are inward comparisons with the exact local basin, with no
dyadic enlargement of that basin. All actual states are consequently
in I^4 at index j. The reviewed local invariant-box/F^2-contraction
theorem proves convergence of their ENTIRE subsequent histories.

Combine with the two-update global absorption to obtain entry by
j+2 from every positive initial pair, and use the unchanged physical
chart/cumulative-profile bridge with Q0=1/v0,Q1=1. This proves original
matrix convergence for the SAME Kd and BOTH original uniform margins
C/3, for every original positive start and arbitrary C>0. The indices
are safe entry bounds, not times of exact convergence, period bounds,
or first hitting times for each individual orbit. No claim about
unrestricted positive3x3 or all3xn/mx3 follows.

## 6. Execution, independence and formal status

Before use, the full replay implementation must receive independent
source gates. Authenticate its source and the supplied recipe/trace
before and after the run, and record precision/target/hash/112-or-other
link count, start/stop times, actual exit status and the exact terminal
inequalities. A trace digest identifies input bytes and is never an
axiom implying their validity. All calculations use integer/fraction
arithmetic; binary64 and numerical trajectories are unnecessary.

Meaningful failure controls must cover malformed/root-omitting data,
an omitted coordinate, a narrowed intermediate enclosure that breaks
one exact link, a lag mismatch, a false terminal claim and an exhausted
horizon. A full replay checks the supplied physical enclosures; a
control suite alone is not an accepted global certificate.

Successful replay plus the reviewed mathematical soundness proof is
an independently checked analytic/interval result. A complete Lean
client must still derive/import the actual physical map, exact interval
operations, all links and literal terminal theorem before it can be
called a machine-checked original global convergence theorem. Neither
a Python PASS nor a hash may be introduced as a logical axiom.
