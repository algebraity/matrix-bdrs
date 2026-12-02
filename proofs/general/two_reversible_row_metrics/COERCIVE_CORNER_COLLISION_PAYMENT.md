# Coercive endpoint payment through a complete physical corner collision

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. The storage
and impulse identities below concern the displayed literal nonnegative
boundary kernels, with raw uniform targets. They are not an assertion
that an arbitrary positive-kernel tail decomposes into these events.
No code, orbit, arithmetic control or numerical value is evaluated.

## 1. One common projective endpoint storage

For a positive three-coordinate multiplicative velocity R set

    T(R)=R0+R1+R2, P(R)=R0*R1*R2,
    J0(R)=T(R)/P(R)^(1/3)>=3.

J0 is unchanged by permuting coordinates or multiplying them all by
one positive scalar. Its logarithmic diameter is

    d(R)=max_j log Rj-min_j log Rj.

Consider a COMPLETE two-sided star or fork scattering history as in
COUPLED_STAR_BOUNDARY_STORAGE and COUPLED_FORK_BOUNDARY_STORAGE:
the positive finite incoming/outgoing velocity limits exist and all
the stated position ratios escape to infinity at both ends. Their
interaction storage C tends to zero there. The exact pair laws then
give the SAME endpoint conclusions for both literal maps:

    Tout<=Tin, Pout>=Pin,
    log[J0(Rin)/J0(Rout)]
       =log(Tin/Tout)+(1/3)*log(Pout/Pin)>0.         (1)

Strictness follows from retaining any finite positive storage/KL
loss. No backward continuation of an arbitrary pair is asserted.
In particular we may lower-bound the complete normalized loss by
ONE THIRD of any proved logarithmic product gain, keeping the
nonnegative trace term rather than needing a diameter contraction.

## 2. The star pays its entire large incoming spread

Use the actual star with low coordinates0,1 and common high H.
Write incoming velocities (l0,l1,h), outgoing ones (L0,L1,H), and

    I=log(h/H), 0<=I<=21.

The uniform impulse bound is independent of incoming phase/speed.
Incoming escape proves li<=h, while forward outgoing escape proves
Li>=H. Thus the incoming diameter and its two nonnegative gaps are

    di=log(h/li)>=0, d=max(d0,d1)=d(Rin).

The exact high ratio and the two outgoing orderings give

    Pout=L0*L1*H>=H^3=exp(-3I)*h^3,
    Pout/Pin>=exp(d0+d1-3I).                       (2)

Using (1),

    log[J0(Rin)/J0(Rout)]
       >=(d0+d1)/3-I
       >=d(Rin)/3-21=(d(Rin)-63)/3.               (3)

In fact the trace term in (1) makes the first inequality strict.
Both (1) and (3) hold, so a negative right side in (3) does not
assert a negative loss. A large incoming log-velocity diameter
therefore pays a linearly large normalized storage loss, with a
constant independent of the collision duration or its overlap.

## 3. The fork pays the full diameter despite its spectator spread

Use the actual fork with one low coordinate and two separate high
coordinates. Write incoming velocities (r,h0,h1), outgoing ones
(R,H0,H1), and high impulses

    Ii=log(hi/Hi), 0<=Ii<=7.

Incoming escape proves r<=h0,h1. Choose a label k with
hk=hmax=max(h0,h1). The full incoming diameter is consequently

    d(Rin)=log(hmax/r).

Forward outgoing escape proves R>=H0,H1. In particular R>=Hk,
so a direct product comparison, with no ordering of the two high
outputs assumed, gives

    Pout=R*H0*H1>=Hk*H0*H1,
    Pout/Pin>=(hk/r)*exp(-Ik-I0-I1).               (4)

Combining (1), (4) and Ik+I0+I1<=21 proves

    log[J0(Rin)/J0(Rout)]
       >=[d(Rin)-Ik-I0-I1]/3
       >=[d(Rin)-21]/3.                           (5)

The two-high spectator gap may remain large at the output; nothing
in (5) drops it from an output-diameter estimate. Instead the low
velocity catches the fast high, paying a corresponding PRODUCT
gain. Together with the nonincreasing raw sum this pays the same
common J0 storage. This is why a max/min output contraction is not
needed for the endpoint budget.

## 4. The isolated wall and finite concatenations

For completeness the one-wall support, with an untouched spectator,
has literal kernel and map

    Kwall=[[1,0,1],[0,1,0],[0,0,1]],
    Lplus=zL+zH, Splus=zS,
    Hplus=1/[1/zH+1/(zL+zH)].

For A=L/H and B=zL/zH=A_n^2/A_(n-1), direct multiplication gives
A_next=B+2>2. The uniform reciprocal bound of the impulse paper
is sum 1/A<=7/2. The high posterior weight is
p=zH/(zL+zH)=(1+p)/A_next<2/A_next, so the total high log impulse
I is <=7. The pair trace Lvelocity+Hvelocity_previous, plus the
unchanged spectator velocity, has exactly the negative square
loss from the star with the other interaction deleted. Its endpoint
raw sum decreases; the actual marginal
(1-p,1,1+p) gives the increasing product and (1).

For a complete wall collision let l,h be the incoming affected
low/high velocities. Incoming/outgoing escape gives l<=h and
Lout>=Hout=exp(-I)h. The spectator is exactly unchanged, hence

    Pout/Pin>=exp(-2I)*h/l,
    log[J0(Rin)/J0(Rout)]
                         >=[log(h/l)-14]/3.        (6)

This pays the AFFECTED gap; a spectator outside that gap is not
silently included.

These three collision types share exactly the same J0 endpoint
function. Therefore any finite sequence of such complete events,
whose adjacent outgoing/incoming velocity vectors agree up to a
common positive scale and coordinate permutation, has a telescoping
budget. Set

    kb=(d(Rin_b)-63)_+/3       for a star,
    kb=(d(Rin_b)-21)_+/3       for a fork,
    kb=(log(h_b/l_b)-14)_+/3   for a wall.

Equations (1),(3),(5),(6), and J0>=3 give

    sum_b kb<=log[J0(initial)/J0(final)]
                              <=log[J0(initial)/3].             (7)

For example, in an infinite concatenation with these exact matching
conditions, there can be only finitely many stars with incoming
diameter>=63+eta, or forks with diameter>=21+eta, or walls with
affected gap>=14+eta, for any fixed eta>0. Their number is at most
3log[J0(initial)/3]/eta. This is an exact endpoint consequence,
not a claim that a positive-kernel itinerary has been so partitioned.

## 5. What is now paid and what remains to transfer

The complete physical boundary collision has a COERCIVE common
endpoint payment, uniform even for arbitrarily large incoming
logarithmic velocities. It complements the finite active-index,
quiet-tail impulse and positive-epsilon dense-star block estimates.
It supplies an explicit loss size to compare with future actual
transition errors; it does not assume that those errors are summable.

The produced-state posterior bounds show that current and previous
positive-kernel states have uniformly retained diagonals near the
identity, but their extrapolated bare inputs can still be fast.
To use (7) for a strictly positive kernel one must prove an actual
block decomposition and correctly match its endpoint velocities,
pay long flights and changes of layer, and retain every finite-
positive-epsilon correction. None of those is inferred merely from
finite-prefix convergence or a nonempty limiting support. The
remaining small diameter bound is also not the outgoing-slow
threshold1/72. No unrestricted positive rank-three or new positive-
epsilon family convergence theorem is asserted. No computation ran.
