# Uniform positive-epsilon transfer of dense fork blocks

Root, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
computation. This complements UNIFORM_STAR_BLOCK_TRANSFER0f15 by a
DIRECT positive-kernel calculation for the complementary fork. It
uses the literal fork30b6 and produced-ratio convexity0e45. It does
not transpose inertial histories or claim a complete collision itinerary.
No numerical evaluation, code, trajectory or solver is used.

## 1. Literal family, fixed gauges and the four required ratios

Take K_epsilon,ii=1, K_epsilon,ij=epsilon*a_ij for six FIXED
positive a_ij, epsilon>0, and both uniform original targets C/3
at arbitrary C>0. Choose column0 low and columns1,2 high. Put

    D=diag(epsilon,1/a01,1/a02),
    E=diag(1/epsilon,a01,a02),
    c1=a01*a10, c2=a02*a20,
    b12=a01*a12/a02, b21=a02*a21/a01.

Direct multiplication gives the SAME actual positive family in
fork coordinates:

    Kprime=E*K_epsilon*D
          =[[1,1,1],
            [epsilon^2*c1,1,epsilon*b12],
            [epsilon^2*c2,epsilon*b21,1]].        (1)

At epsilon=0 it is the literal Kfork. For every positive input q,
row normalization cancels E and exact reciprocal column sums give

    S_Kprime(q)=D^-1*S_Kepsilon(D*q).             (2)

Thus D^-1 conjugates the actual inertial profile histories too,
because (Dq)^2/(Dqprevious)=D*(q^2/qprevious). The SAME fixed D
is used throughout each history; no original target is changed.

Let q=(l,h1,h2)>0, M>=1, and require ALL FOUR inequalities

    l/h1<=M, l/h2<=M, h1/h2<=M, h2/h1<=M.        (3)

There is no positive lower bound for l, nor upper bound on hi/l.
The two high coordinates must be mutually comparable as stated.
This is a physical restriction, not an assertion that every step
of a positive-kernel history already belongs to this chart.

## 2. Every actual row mass has a uniform relative bound

For Kfork write mL=l+h1+h2, m1=h1, m2=h2. For0<epsilon<=1,
the actual row masses of(1) satisfy

    mL(epsilon)=mL,
    m1(epsilon)=h1+epsilon*b12*h2+epsilon^2*c1*l,
    m2(epsilon)=h2+epsilon*b21*h1+epsilon^2*c2*l.

Define

    CF(M)=M*max(b12+c1,b21+c2).

Each extra-to-base row-mass ratio is bounded by epsilon*CF(M)
using(3) and epsilon^2<=epsilon. Consequently, for EVERY row,

    mi<=mi(epsilon)<=(1+epsilon*CF(M))*mi.        (4)

Every denominator remains strictly positive even as l tends to0.

## 3. The reciprocal column sums also have uniform relative bounds

Let Dj denote the raw-ones reciprocal column sum. For the fork,

    DL(0)=1/mL,
    D1(0)=1/mL+1/h1, D2(0)=1/mL+1/h2.

Because Kprime retains every positive fork entry and only adds
nonnegative entries, (4) implies for ALL THREE columns

    Dj(epsilon)>=Dj(0)/(1+epsilon*CF(M)).        (5)

For the low column, use the two exact added numerators and lower
row-mass bounds in(4):

    DL(epsilon)<=1/mL+epsilon^2*(c1/h1+c2/h2).

Both mL/hi are at most2M+1 by(3). Hence

    DL(epsilon)<=[1+epsilon^2*(2M+1)*(c1+c2)]*DL(0).

For high column1, the only added numerator is epsilon*b21 in row2:

    D1(epsilon)<=D1(0)+epsilon*b21/h2
               <=[1+epsilon*b21*M]*D1(0),

since D1(0)>=1/h1 and h1/h2<=M. Likewise

    D2(epsilon)<=[1+epsilon*b12*M]*D2(0).

Put

    BF(M)=max(CF(M),(2M+1)*(c1+c2),M*b12,M*b21).

Combining these positive inequalities and epsilon<=1 gives

    (1+epsilon*BF(M))^-1<=Dj(epsilon)/Dj(0)
                                      <=1+epsilon*BF(M)         (6)

for EVERY j. The reciprocal outputs satisfy the same bounds.
Their ordinary log error is at most epsilon*BF(M) per coordinate;
after anchoring at any common column it is at most2epsilon*BF(M).
No limiting argument, lower bound on l, or incoming-speed bound
was used. Normalizing h1=1 gives a closed domain with l>=0 and
h2 in[1/M,M] on which the same denominators stay positive.

## 4. An actual finite-prefix bootstrap with its complete guards

Use column0 as anchor and the maximum norm on the two free log
coordinates and current/previous pairs. The ordinary log maps of
Kfork and Kprime have anchored Lipschitz constant at most2, and
their inertial pair maps have constant at most6. Indeed the full
ordinary log derivative has nonnegative stochastic rows; subtracting
the anchor row gives free absolute row sum at most2. Integration
along a positive log segment and the exact2current-previous input
give these constants, as in the reviewed star companion.

Fix a fork prefix of T>=1 updates whose BARE input obeys(3) at
EVERY update. Choose0<r<=log(2)/6 and write

    S_T=(6^T-1)/5, Bstar=BF(2M).

Start a SAME-Kprime actual pair within distance r/(2*6^T) of the
fork's initial pair, and take

    0<epsilon<=min(1,r/(4*Bstar*S_T)).            (7)

We prove persistence inductively. A pair error<=r gives free bare
log errors<=3r. A HIGH/HIGH log-ratio error can therefore be6r;
the low/high errors are at most3r. Since exp(6r)<=2, EVERY one
of the FOUR actual ratios in(3) is at most2M. This supplies the
hypothesis needed to apply(6) at the ACTUAL input, with Bstar.
The one-step parameter error is at most2epsilon*Bstar, so

    error_t<=6^t*error_0+2epsilon*Bstar*(6^t-1)/5
            <=r/2+r/2=r, 0<=t<=T.               (8)

This proves the next stage's guard rather than assuming shadowing.
The log(2)/6 restriction retains both high coordinates; using only
the star's log(2)/3 bound here would not control their mutual ratio.

## 5. Dense contact supplies the four bare-input bounds

At a literal fork step put A_i,next=Lnext/Hi_next. The exact update
gives, for i=1,2 and other label k,

    A_i,next=l/hi+2+hk/hi.                       (9)

Thus if BOTH produced A_i,next<=J^2 for some integer J>=3,
all four inequalities(3) hold with M=J^2. They also permit l/hi
to be arbitrarily small, which covers an arbitrarily fast incoming
low column. The proved A''>=2 bound limits each channel's active
indices and hence every consecutive dense interval independently
of the incoming velocity. Its finite-prefix transfer is now(7)--(8).

## 6. Exact scope of the new positive-kernel comparison

Both the star and fork now have direct uniform positive-epsilon
VALUE comparison and finite-prefix persistence on their declared
dense charts. The fork proof retains high/high comparability and
does not infer it at sparse contacts or arbitrary bare inputs.
The coordinate gauges are fixed per kernel and their conjugacy is
derived before comparing histories.

These are conditional physical block theorems. They do not supply
a global itinerary, matching incoming/outgoing scattering states,
quiet-flight position control, or a sum of finite-epsilon leakage
over infinitely many events. The common boundary endpoint kinetic
payment and the actual outgoing-slow storage remain separate tools.
An all-start positive near-diagonal theorem, unrestricted positive
rank-three convergence and a numerical epsilon threshold remain open.
No code, arithmetic control, trajectory or compiler was executed.
