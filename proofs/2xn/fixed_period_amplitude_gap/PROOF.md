# A uniform amplitude gap at every fixed two-row period

Coordinator, 2026-11-16 UTC. Complete analytic proof before use and
before the supporting finite checker. Independent reviews and a
specialized Lean binding remain separate. No production query changes.

## 1. Statement and physical hypotheses

Let p>=2 be an integer. Fix ANY positive finite-column two-row matrix,
positive column masses, and positive row-mass ratio rho. Suppose its
actual scalar history recurrence has a positive p-periodic word x_i,
with indices modulo p. The word need not have least period p and may
repeat phase values. If it is nonconstant, let

    t_i=log(x_i), D=max_i t_i-min_i t_i>0.

Then

    D^2 >= 32768/(81*p^7),                            (1)
    max_i x_i/min_i x_i > 1+20/p^4.                  (2)

The constants are uniform over all finite column counts, all positive
column ratios and masses, and all rho>0. They are restrictions on the
amplitude of a hypothetical periodic STATE word. They are not bounds
on the physical input matrix's contrast and do not prove convergence.
The sharper [six-period theorem](../six_cycle_amplitude_gap/PROOF.md)
gives D^2>=64/243 and max/min>5/3 when p=6.

## 2. Exact recurrence and a uniform Taylor remainder

Sections1–3 of the six-period proof apply without change to arbitrary
cyclic length. For completeness their precise physical content is as
follows. The actual two-row Bernoulli-mixture identity gives smooth
functions sigma and R_t on real arguments such that

    t_(i+1)=sigma(t_i)+R_(t_i)(t_i-t_(i-1)),
    R_t(0)=0, partial_v R_t(0)=mu(t), sigma'(t)=mu(t),
    0<=mu(t)<1, |mu'(t)|<=1/4, |partial_v^2 R_t(v)|<=1/4.

These functions come from the SAME fixed finite physical matrix and
marginals. They are not independently selected nonlinearities. The
bounds follow from the [entropy elasticity proof](../bernoulli_entropy_control/PROOF.md)
and the difference of two positive softplus second derivatives, each
in[0,1/4]. No derivative bound in the current state for R_t away from
v=0 is being assumed.

Set m=(max t_i+min t_i)/2 and mu0=mu(m)>=0. Since |t_i-m|<=D/2
and |t_i-t_(i-1)|<=D, Taylor expansion first in sigma's argument and
then in R_t's velocity argument gives

    t_(i+1)=sigma(m)+2*mu0*(t_i-m)-mu0*(t_(i-1)-m)+e_i,
    |e_i| <= (|t_i-m|+|t_i-t_(i-1)|)^2/8
           <= 9*D^2/32.                             (3)

In detail the three bounds are (t_i-m)^2/8,
|t_i-m|*|t_i-t_(i-1)|/4, and (t_i-t_(i-1))^2/8.
There is no fixed-point assumption on m. Subtracting the cyclic mean
with z_i=t_i-mean(t) and ebar=mean(e) yields

    L_mu0 z=e-ebar*one, sum z_i=0,
    L_mu=S-2*mu*I+mu*S^-1,
    ||L_mu0 z||_2^2 <= p*(9*D^2/32)^2.               (4)

Here (Sz)_i=z_(i+1). Subtracting the mean contracts squared Euclidean
norm, since sum(e_i-ebar)^2=sum e_i^2-p*ebar^2.

## 3. A universal real polynomial bound for the Fourier symbol

For any real angle theta let c=cos(theta), and take ANY mu>=0.
The eigenvalue associated with cyclic frequency theta is

    lambda=exp(i*theta)-2*mu+mu*exp(-i*theta).

Its squared modulus is the exact real polynomial

    q(c,mu)=(5-4*c)*mu^2-2*(1+2*c-2*c^2)*mu+1.       (5)

We prove, for all -1<=c<=1,

    q(c,mu)>=(1-c)^3/8=sin(theta/2)^6.               (6)

Let a=5-4*c>0, A=1+2*c-2*c^2, and b=(1-c)^3/8.
Direct polynomial expansion gives

    a*(q-b)=(a*mu-A)^2+(27+36*c)*(1-c)^3/8.         (7)

If c>=-1/2, both terms on the right are nonnegative, because
27+36*c>=9 and 1-c>=0. Division by a>0 proves(6).
If c<-1/2, then 1+2*c<0 and hence A<0. In this case (5) gives
q>=1 using mu>=0 and a>0. Also 0<=1-c<=2 implies b<=1.
This proves(6) in the remaining case, including c=-1.

In particular the alternating mode is covered. It must not be bounded
by an unconstrained quadratic minimum at a negative mu: at c=-1 the
actual q is (1+3*mu)^2>=1, whereas that unconstrained minimum is zero.
Equation(7) and the case split avoid that error.

## 4. Coercivity for every cyclic length

The finite Fourier calculation is included to specify exactly what is
used. Let omega=exp(2*pi*i/p). The vectors

    v^(j)_k=omega^(j*k), j,k=0,...,p-1,

are an orthogonal complex basis: the inner product of two distinct
vectors is a geometric sum of a nontrivial pth root of unity and equals
zero; each squared norm is p. Also S*v^(j)=omega^j*v^(j), so
L_mu has eigenvalue lambda_j=omega^j-2*mu+mu*omega^(-j).
A real vector can be expanded in this complex orthogonal basis with
conjugate-paired coefficients, and squared norms satisfy Parseval by
finite orthogonal expansion. A zero coordinate sum is exactly a zero
coefficient at j=0.

For 1<=j<=p-1, symmetry and monotonicity of sine on[0,pi/2] give

    sin(pi*j/p)>=sin(pi/p)>=2/p.                    (8)

The second inequality is the chord bound sin u>=2*u/pi on
0<=u<=pi/2, which follows from concavity (sin''=-sin<=0).
It applies for every p>=2, including the endpoint p=2.
By(6), every nonconstant mode has |lambda_j|^2>=64/p^6.
Finite orthogonal expansion consequently proves

    ||L_mu z||_2^2 >= (64/p^6)*||z||_2^2
    for every real zero-mean p-vector z and every mu>=0.       (9)

No continuous Fourier convergence theorem or external iteration result
is used: only this p-dimensional geometric-sum calculation.

## 5. Amplitude and rational ratio consequences

The range of z remains D. Its two distinct extreme coordinates satisfy

    D^2 <=2*((max z)^2+(min z)^2)<=2*||z||_2^2.

Using(4) and(9) therefore gives

    32*D^2/p^6 <= ||L_mu0 z||_2^2
                <=81*p*D^4/1024.

Divide by D^2>0 and rearrange to obtain(1). Moreover, for every
integer p>=2,

    32768/(81*p^7) > 400/p^8,

because 32768*p>32400. Thus D>20/p^4. Since exp(D)>1+D for
D>0, and exp(D)=max x_i/min x_i, equation(2) follows.

For a fixed integer P>=2, if a nonconstant periodic word has squared
log amplitude strictly less than32768/(81*P^7), it cannot have any
period p with2<=p<=P. Equivalently every putative period must satisfy
p^7>=32768/(81*D^2). These are finite-period restrictions, not a
statement about an aperiodic orbit or a uniform bound over all p.

## 6. Verification scope

The full proof consists of the universal physical Taylor estimates,
the polynomial identity(7), the finite Fourier calculation, and the
range argument. A standalone exact checker verifies the polynomial
identities coefficientwise, rational constant algebra, and finite
cyclic-operator controls. Finite controls supplement this proof; they
cannot replace the all-period argument. No floating-point trigonometric
estimate or numerical eigenvalue supplies a claimed sign.

The original scalar/projective realization interfaces retain their
existing scope. This theorem restricts a physical scalar periodic word;
it neither finds a periodic word nor proves that every orbit converges.
No solver answer is used, and no frozen live input is edited.
