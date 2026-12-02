# Every complementary history enters a small two-profile reset core

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. This is a
separate consequence and refinement of UNIFORM_SYMMETRIC_HISTORY_ABSORBER
48db0934; that source is unchanged. It applies to the SAME ordinary
map and arbitrary positive starting pair for every a in[0,1]. It
proves a much smaller finite-entry source set and genuine restrictions
on the full history. No convergence inside that set, contraction
certificate, computation or new energy sign is claimed.

## 1. Notation and the previously proved bounds

Keep K=J-aI, raw uniform targets, Q_(n+1)=S_a(Q_n^2/Q_(n-1)),
and the invariant log gaps

    h_n=log(Q_max,n/Q_median,n),
    e_n=log(Q_median,n/Q_min,n),
    A_n=h_n+e_n/2,
    c=log(4/3), H=log8.

The accepted absorber proves e_n<=c for every produced n>=2.
If n>=3 and the selected largest label changes from Q_n to Q_(n+1),
its exact Section3 bounds give

    h_(n+1)<log2, h_(n+2)<log6.                  (1)

The second assertion includes another label change at n+2. Therefore
the corresponding actual full coordinate ratios obey

    Q_max,n+1/Q_min,n+1<8/3,
    Q_max,n+2/Q_min,n+2<8.                       (2)

These follow by adding e<=c; no bound on the preceding amplitude or
velocity was required. In particular a reset pair has only one profile
of width8 and its predecessor of width8/3.

The same source also proves the high-state rule

    n>=4, A_(n+1)>H
      => A_(n+1)-2A_n+A_(n-1)<=-1/4,           (3)

and a fixed compact projective tail with A_n<12. All prefix restrictions
are retained here.

## 2. Two consecutive low amplitudes occur after finite time

Rule(3) first implies that A_n<=H occurs at some finite n>=4:
otherwise every later increment would decrease by at least1/4,
contradicting nonnegativity of A.

Moreover a high-low-high pattern is impossible in this tail. If
A_(n-1)>H and A_n<=H, a hypothetical A_(n+1)>H would give from(3)

    A_(n+1)<=2A_n-A_(n-1)-1/4<H.

Hence that low state is followed by another low state. If A3,A4 are
already low, there is already such a pair. If A4 is low but A3 is
high, the same argument gives A5 low. Otherwise the first low state
after index4 is preceded by a high one and is followed by a low one.
Thus EVERY positive history has a finite consecutive pair with

    A_n,A_(n+1)<=log8.                          (4)

Their individual full coordinate ratios are at most

    exp(H+c/2)=8sqrt(4/3)<10.                   (5)

This gives a finite-entry source pair in the anchored box
[1/10,10]^4, independently of a and the starting pair. It does not
assert forward invariance of this smaller box.

## 3. The same ordinary response strictly shortens every pair log gap

An additional exact property forces an actual label change unless
the projective history is eventually fixed. Set

    B_a(z)=1/(Kz).

Because K is symmetric and both targets are uniform, the SAME
ordinary map satisfies S_a=B_a composed with B_a. For 0<a<=1,
z_i>z_j and the remaining positive coordinate z_k, one has

    1<B_a(z)_i/B_a(z)_j
        =(Z-a*z_j)/(Z-a*z_i)<z_i/z_j, Z=sum z. (6)

The last inequality follows after positive cross multiplication:

    z_i*(Z-a*z_i)-z_j*(Z-a*z_j)
       =(z_i-z_j)*[(1-a)*(z_i+z_j)+z_k]>0.

The same comparison applies a second time to B_a(z). Thus

    0<log(S_a(z)_i/S_a(z)_j)<log(z_i/z_j)       (7)

whenever z_i>z_j. Equal input coordinates give equal output
coordinates, and reversing the labels reverses the sign. This is
strict shortening of each coordinate pair at the ACTUAL input,
not a claim that the entire inertial pair map contracts.

## 4. An eventually fixed largest label forces a fixed direction

Assume 0<a<=1 and some label j is largest at every Q_n for n>=N.
By the fixed compact tail of48db, increase N if necessary so that
the current and previous anchored profiles, and hence the actual
bare inputs, belong to fixed positive compact sets.

For each k!=j write w_n=log(Q_n,j/Q_n,k)>=0. Order preservation
implies 2w_n-w_(n-1)>=0, since the next gap is nonnegative.
Comparison(7), with its weak version at equality, gives

    w_(n+1)<=2w_n-w_(n-1).

The successive increments are nonincreasing. Since w_n is bounded
and nonnegative, their limit must be zero: a positive limit would
make w unbounded, and a negative one would eventually make w negative.
Consequently all increments on this tail are nonnegative, and w_n
increases to some limit L>=0.

If L>0 then the bare j,k gap 2w_n-w_(n-1) also tends to L. On the
compact set of these bare inputs with gap at least L/2, the continuous
positive strict-shortening defect from(7) has a positive minimum.
This contradicts convergence of both the bare and outgoing gaps to L.
Thus L=0. A nonnegative increasing sequence with limit zero is
identically zero on the tail. This applies to both labels k!=j,
so Q_n has the balanced projective direction on that entire tail.

Therefore every history that is NOT eventually projectively fixed
has infinitely many changes of its largest label. This includes the
boundary a=1, using the actual compact tail already proved. At a=0
all ordinary outputs have equal coordinates and the conclusion is
immediate without(6).

## 5. A smaller exact source set for a future all-history proof

Every eventually fixed history converges projectively and enters
every neighborhood of the uniform fixed pair. Every other history
has a label change at some n>=3, and hence by(2) enters the SAME
fixed-anchor pair box

    Q_current in[1/8,8]^2,
    Q_previous in[3/8,8/3]^2,                   (8)

at the pair (Q_(n+2),Q_(n+1)); the third anchor coordinate is1.
Indeed a profile of full coordinate ratio<R has every anchored
coordinate in(1/R,R). Such pairs occur infinitely often on a
history that is not eventually fixed. No scale of the original
matrix or auxiliary is changed by using this anchor.

Consequently a valid all-start convergence proof on the compact
source set(8), UNIFORMLY in a in[0,1], would suffice for every
positive starting pair of this whole family. The source set itself
need not be invariant: a separately certified finite entry into a
derived local basin would be enough. It would have to cover EVERY
source point in(8), or use an independently proved smaller exact
history domain; no actual predecessor constraint may be assumed
without proof. A depth/budget failure would remain inconclusive.

The final strictly positive target remains 0<a<1, ANY original
common total C>0 and every positive original auxiliary, with SAME
K and the canonical cumulative seeds. Convergence of these profiles
would retain the original positive factors and both C/3 margins
by the existing exact matrix reduction. That convergence has not
been inferred here from finite entry or recurring resets alone.
All old frozen mathematical, Lean and production sources remain
unchanged. No specialized process was executed.
