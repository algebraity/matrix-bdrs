# An all-start positive convergence neighborhood of the cyclic boundary

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This derives a genuine neighborhood of the nonnegative boundary
K0=I+P, with positive nearby kernels and nearby prescribed targets.
The boundary attraction is an existing fully reviewed analytic theorem;
the local basin and uniform actual-tail mechanism required to transfer
it are derived here. No finite/infinite-time limit is interchanged.
No code, parameter evaluation, specialized Lean or computation is used.
Promotion requires all independent full mathematical/history gates.

## 1. Exact statement and physical parameters

Let P01=P12=P20=1 on three cyclic labels, and K0=I+P. Put one=(1,1,1).
There exists an OPEN set U in the finite-dimensional space

    (3-by-3 real kernels) x (three real row targets)
                              x (three real column targets),
    (K0,one,one) in U,

such that EVERY triple (K,r,c) in U with K>0,r>0,c>0 and
sum r=sum c has the following conclusion: every positive cumulative
starting pair is attracted in direction to ONE positive fixed column,
and the SAME original matrix iteration from every positive auxiliary
converges with positive factors and BOTH prescribed marginals.

The set U may contain nonpositive matrices; the theorem makes no
global physical claim for those triples. Its positive intersection
is a genuine one-sided neighborhood of K0, not a positive base point
whose radius is allowed to collapse with a reverse coefficient.
The input and prescribed targets may break all cyclic symmetry.

The original common total is arbitrary. More precisely, for ANY C>0
and positive original targets r,c with total C, it is sufficient that

    (K,3r/C,3c/C) in U.                         (1)

Both target vectors are rescaled by the SAME factor; this leaves
the ordinary column response unchanged. Original matrix completion
below uses r,c themselves and restores no fictitious normalized input.

Use the actual physical recurrence and current-first anchored state

    S_(K,r,c)(z)=c/[K^T(r/(Kz))],
    Q_(n+1)=S_(K,r,c)(Q_n^2/Q_(n-1)), n>=1,
    x_n=(log(Q_n,0/Q_n,2),log(Q_n,1/Q_n,2)),
    F_(K,r,c)(x,y)=(L_(K,r,c)(2x-y),x),

where L is the SAME response in these anchored logs. No positive
initial pair is declared already produced. At a canonical original
start, Q0=1/v_initial,Q1=one, with the original auxiliary unchanged.

## 2. The literal boundary map attracts EVERY positive pair

This is not supplied as a new unproved boundary premise. The complete
analytic source

    proofs/3x3/symmetric_complement_convergence/PROOF.md,
    SHA52b6b36b8a8f8ab72dfac0c9177b77d6b9488b5161022d61d916d5b66908dbdd

proves all positive cumulative-pair attraction for J-aI at EVERY
a in[0,1], explicitly including a=1. Its exact inverse domains,
axis scalar completion and full-history argument include that endpoint.
Root, Agent2, Agent3 and Agent4 reviewed that complete analytic source.
The later specialized Lean top's a<1 scope is NOT used to extend it.

The fixed row permutation gives

    P K0=P+P^2=J-I.

With raw uniform row targets, permuting the rows leaves the ordinary
column response EXACTLY unchanged: its row denominators and their
reciprocal row factors are permuted together inside the column sum.
The column targets are unchanged as well. Hence the K0 and J-I
ordinary maps are identical at EVERY positive input. Their entire
actual cumulative histories and arbitrary positive starting pairs
are therefore identical, without a new initial auxiliary or restart.

The existing analytic theorem consequently gives

    F0^[n](x,y)->(0,0), EVERY real anchored pair (x,y), (2)
    F0=F_(K0,one,one).

The fixed boundary column is one, since K0 has all row/column sums2.
All denominators of this boundary map are positive for every positive
input, despite its three zero entries. This is an exact analytic
prerequisite, not an inference from positive-parameter convergence.

## 3. A robust local basin is derived directly at the zero-entry base

At any real log input near zero, and parameters near (K0,one,one),
all row and column denominators remain positive. At the base they
are finite sums of positive terms with two nonzero entries per row
and column. Continuity and finiteness give an open joint neighborhood
with the same strict signs. Log, exp and division therefore make
the ACTUAL anchored pair map jointly C1 there. No theorem requiring
every entry of the base K to be positive is invoked.

Differentiate the literal response at its fixed column one. The
unanchored ordinary log derivative is

    A0=K0^T K0/4=(2I+P+P^2)/4=(I+J)/4.

For example each base row denominator is2; differentiating the
reciprocal column denominator gives -K0^T K0/4, and the final negative
log gives the displayed positive derivative. Anchoring subtracts
the constant J term, so the actual anchored ordinary derivative is
EXACTLY I/4. The current-first pair derivative is thus

    DF0(0,0)(x,y)=(x/2-y/4,x).

Use the fixed complete norm

    N(x,y)=max(||x||_infty,(2/3)||y||_infty).

The first component is bounded by
(1/2)N+(1/4)(3/2)N=(7/8)N; the second weighted component is
at most(2/3)N. Therefore ||DF0(0)||_N<=7/8<1. This computation
derives a physical local contraction without a rank, Gram, spectrum
or local-basin premise at the zero-entry kernel.

By joint derivative continuity choose a>0 and an open parameter
neighborhood Vlocal of the base so that on the ENTIRE closed N-ball

    B={z:N(z)<=a}, ||DF_p(z)||_N<=q=15/16.

Choose a smaller closed ball inside the initial open state neighborhood
before applying this bound. The ball is convex, so the ordinary
mean-value theorem gives Lipschitz constant q on B for every such p.
Shrink Vlocal also to have

    N(F_p(0))<=a/64=(1-q)*a/4.

This uses the actual F0(0)=0 and parameter continuity. Then for z in B,

    N(F_p(z))<=q*a+a/64=61a/64<a.

Thus B is a self-map and q-contraction. Completeness and Banach give
ONE zstar(p) in B, with N(zstar)<=a/4, attracting EVERY point of B.
This fixed point and its basin are derived; no moving equilibrium,
implicit-function theorem or future-entry field is supplied.

For a physical positive triple with equal target totals, the pair
fixed point has equal current and previous components. Its exponential
column b>0 is fixed projectively by S. If S(b)=lambda*b, the exact
mass identity sum_j b_j*colDen_j=sum_i r_i gives
sum c/lambda=sum r. Equal totals force lambda=1. Hence zstar is an
actual positive scaling fixed direction of the SAME physical data.

## 4. Every nearby physical history has a COMMON actual-tail box

This step needs a history absorber, not an assertion that the boundary's
all-input output image is bounded. Use the complete unequal-reverse
and target-robust companion

    .work/agent4-unequal-reverse-cycle-history-absorber.md,
    SHAa3871fd2db069a5a51fefd4fdcce698c4a855c80bdef9f04e48c4d17b82eea65.

It derives its physical inverse cone, high-label shortening, both
actual switch cases and concavity for the literal unequal model.
Here is the full normalization/parameter guard needed to apply it.

First row-normalize a nearby K to Ktilde_ij=Kij/Kii. Its diagonal
is one; row gauges cancel from S without changing either target.
Let f0=Ktilde01,f1=Ktilde12,f2=Ktilde20. Choose an OPEN preliminary
parameter neighborhood V0 of (K0,one,one) so that

    Kii>0, 1/2<fi<2,
    abs(Ktilde02),abs(Ktilde10),abs(Ktilde21)<1/2048,
    63/64<r_i,c_j<65/64.                       (3)

For positive K all these reverse coefficients are positive. Put

    t=(f0*f1*f2)^(1/3) in(1/2,2),
    E=diag(1,t/f0,t^2/(f0*f1)),
    H=E^(-1)Ktilde E=I+tP+diag(s0,s1,s2)P^2.

All diagonal entries of E lie between1/16 and16, so their ratio is
at most256. Every si is therefore at most256/2048=1/8. Both targets
are unchanged, and Qhat=E^(-1)Q is the EXACT actual history. No
transformed original seed is reset to one.

If t<=1, then t>=1/2 and si<=1/8<=t^2/2, so the companion applies
directly. If t>=1 an additional EXACT physical transformation is
needed; it cannot be omitted from a full neighborhood of t=1.
Let Jreverse permute cyclic labels by i->-i, so Jreverse P Jreverse=P^2.
Define

    Hprime=Jreverse P^2 H Jreverse/t,
    rprime=Jreverse P^2 r, cprime=Jreverse c,
    Qprime=Jreverse Qhat.

The overall kernel scale cancels from S. Row permutation is accompanied
by the SAME permutation of r, and column permutation by that of c.
Thus these are the literal conjugate histories, with unchanged
target total and target component ranges. Direct multiplication gives

    Hprime=I+(1/t)P+diag(sprime)P^2,
    sprime is a permutation of(s0,s1,s2)/t.

Now tprime=1/t in[1/2,1] and
sprime_i<=1/(8t)<=1/(2t^2)=tprime^2/2, since t<=2<4.
The companion therefore applies in BOTH t cases, including nearby
nonuniform targets. No uniform-row permutation assertion is being
used for those nonuniform targets; they were explicitly permuted.

Its bound Brobust(tprime) is at most Brobust(1/2): every defining
logarithmic constant increases as tprime decreases on[1/2,1], and
the remaining positive operations preserve the order. Define the
fixed finite constant

    Bstar=Brobust(1/2)+log256+1.

The fixed diagonal change adds at most log256 to the ORIGINAL
logarithmic range; a permutation changes no range. Therefore for
EVERY positive parameter triple p in V0, and EVERY positive starting
pair, there is a finite k(p,start) such that

    osc(log Q_n)<Bstar for ALL n>=k.            (4)

The box is independent of p and the start. Entry times are not
assumed uniform. In the original fixed anchor, its compact pair box

    D=[-Bstar,Bstar]^2 x [-Bstar,Bstar]^2         (5)

eventually contains each entire actual tail. This is not a claim
that every arbitrary pair in D maps into D. Only actual eventual
entry, which has just been proved, will be used.

## 5. Compact finite-cover transfer, with actual entry derived

For every x in the fixed compact D, boundary attraction(2) supplies
some FINITE integer Nx with

    N(F0^[Nx](x))<a/4.

Each finite iterate is jointly continuous at (p0,x), where
p0=(K0,one,one). This follows by induction: at every base intermediate
state its positive exponential profile has positive row and column
denominators, and those strict signs hold on a joint neighborhood.
No statement that negative kernels define a global physical map
is needed to obtain this finite local continuity.

Consequently there are open Vx about p0 and open Wx about x such that

    p in Vx,y in Wx ==> N(F_p^[Nx](y))<a/2.      (6)

Take finitely many Wx covering D and intersect the associated Vx.
With Vcover that finite open intersection put

    U=V0 intersection Vlocal intersection Vcover.

This U is open and contains p0. For a physical positive p in U,
take ANY actual initial pair. By(4),(5), at some finite k its actual
state belongs to D and therefore to one chosen Wx. Equation(6) then
puts the SAME actual state after a further Nx steps inside B. Section3
proves whole future convergence to zstar(p). There is no restart,
approximate orbit or supplied local-entry time in this argument.

The covering uses only finitely many finite iterates. It does not
infer an infinite-time assertion from pointwise continuity, assume
uniform boundary convergence on an unbounded image, or assume D
is a self-map for the perturbed kernels. Uniform actual-tail absorption
and the derived robust local contraction provide precisely the two
missing ingredients in that invalid shortcut.

## 6. SAME original matrix, targets, auxiliaries and arbitrary total

Every real anchored pair is the exponential representative of a
positive cumulative pair. Thus Section5 proves ALL-pair attraction
for the actual fixed positive K,r,c to the common zstar(p).
The canonical original auxiliary has its exact Q0=1/v_initial,
Q1=one and is covered without changing the input or its seed.

Let b=exp of the limiting anchored column, so b2=1. Whole anchored
convergence gives normalize(Q_n)->b>0. The exact original recurrence
and mass completion in ProjectiveReduction, or its complete analytic
counterpart, now give the SAME original matrix limit

    left_i=r_i/(Kb)_i>0, right_j=b_j>0,
    Mstar_ij=left_i*Kij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

In particular both ORIGINAL marginals and their common total are
retained. This conclusion follows from the original constructed
history, not merely from convergence of an unrelated projective pair.

For arbitrary original total C, apply the profile argument to the
normalized targets3r/C,3c/C in(1). The original response is exactly
the same, because their common scale cancels. Apply the original
matrix-completion identity directly with r,c to obtain the displayed
Mstar at the ORIGINAL total. No input matrix is normalized away.

## 7. Genuine positive consequences and exact limitations

The positive intersection of U contains a fixed one-sided neighborhood
of K0 with independent diagonal/forward/reverse perturbations and
nearby target shapes. In particular by continuity there is eta>0
such that the positive circulants

    K=I+tP+sP^2, |t-1|<eta, 0<s<eta

with both uniform targets C/3 have all-start original convergence.
The width eta does NOT depend on s. This is a new consequence of
the boundary/history argument, not the union of unspecified radii
about positive points t=1,s>0. It includes genuinely chiral nearby
parameters, as well as noncirculant inputs and nonuniform targets
in the full U. The radius is qualitative and is not evaluated.

Positive diagonal row/column gauges of a covered K also inherit the
all-pair result via S_(DKE)(z)=E^(-1)S_K(Ez), at the SAME targets.
Their OWN canonical positive auxiliary is retained, since this
derived history is an arbitrary positive pair already covered.
Original completion then supplies positive factors of DKE and both
of its prescribed marginals. No transposition of the dynamics is used.

This theorem does not prove convergence for all t,s, all positive
chiral kernels or unrestricted positive3x3/3xn/mx3 data. It does not
pay arbitrary active episodes or the general signed mass transport.
The nonnegative base is used only through the existing exact analytic
all-pair result and the directly derived local basin. Specialized
Lean, a numerical neighborhood radius, periodic witness or solver
claim is absent. No earlier proof, frozen packet, source or README
is changed by this before-use analytic derivation.
