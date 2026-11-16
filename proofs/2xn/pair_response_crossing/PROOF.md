# Distinct phase response curves must cross

Agent4,2026-11-16 UTC. Agent2 supplied the useful sharpening that
the pair numerator has a factor k. Complete analytic proof before
use; specialized formal binding is separate. The coordinator owns
the complementary weighted-two/zero-sum-three response extension.
No running query or existing proof is modified here.

## 1. A cubic after the automatic zero at k=0

For a positive row ratio rho and a positive state triple(previous,
current,next)=(y,x,z), put

E_(y,x,z)(k)=(1+k*y)*(k*z-rho)/(1+k*x)^2, k>0.

Compare another triple(v,u,w). Define

P(k)=(1+k*y)*(k*z-rho)*(1+k*u)^2
     -(1+k*v)*(k*w-rho)*(1+k*x)^2.                   (1)

The common denominator(1+k*x)^2*(1+k*u)^2 is positive on k>0,
so P has the sign of the response difference. Its degree is at
most four. BOTH responses equal-rho at k=0, so P(0)=0 and

P(k)=k*R(k), R(k)=C0+C1*k+C2*k^2+C3*k^3,             (2)

where direct expansion gives

C0=z-w+rho*[2(x-u)-(y-v)],
C1=z*(2u+y)-w*(2x+v)+rho*(x^2-u^2-2u*y+2x*v),
C2=z*u*(u+2y)-w*x*(x+2v)+rho*(v*x^2-y*u^2),
C3=y*z*u^2-v*w*x^2.                                 (3)

All denominators used here are positive. The sign comparison of
R and the two responses is therefore exact on the open positive
axis. It does not require any numerical root computation.

## 2. One-sided nonzero cubics have at most one positive zero

Let R be a nonzero real polynomial of degree at most three which
is nonnegative on k>0. Any positive zero alpha is an interior
minimum, so R'(alpha)=0. Polynomial division twice shows
R(k)=(k-alpha)^2*S(k), with degree S at most one.

If there were another positive zero beta!=alpha, then S(beta)=0.
Differentiating the factorization at beta gives
R'(beta)=(beta-alpha)^2*S'(beta). The same interior-minimum
argument makes this derivative zero, so S' is zero. Since S has
degree at most one and S(beta)=0, it is the zero polynomial,
contradicting R nonzero. Thus there is at most one distinct
positive zero. Apply the same proof to-R for a nonpositive cubic.

The interior-minimum derivative fact follows directly from the
opposite signs of the left and right difference quotients. This
is an elementary polynomial argument, not an imported stability
or root-count theorem. Constant and lower-degree cases are included.

## 3. Positive mass equations exclude either one-sided sign

Suppose the two triples are ACTUAL scalar updates for the same
positive finite data(k_j,c_j), with at least two distinct k_j:

F(x,y)=z, F(u,v)=w,
F(x,y)=rho*[sum c_j(1+k_j*y)/(1+k_j*x)^2]
             /[sum c_j*k_j(1+k_j*y)/(1+k_j*x)^2].

Clearing the strictly positive denominators gives

sum_j c_j E_(y,x,z)(k_j)=0,
sum_j c_j E_(v,u,w)(k_j)=0.                           (4)

If the nonzero R in(2) were nonnegative on k>0, subtracting(4)
would express zero as a sum of nonnegative terms
c_j*k_j*R(k_j)/[(1+k_j*x)^2*(1+k_j*u)^2].
All displayed factors except R are strictly positive. Thus every
R(k_j) must be zero. Section2 would make all k_j equal to the
same positive zero, contradicting the distinct-ratio hypothesis.
The nonpositive case follows by changing the sign.

Consequently every nonzero pair cubic for two such updates takes
BOTH a strictly positive and a strictly negative value on k>0.
This includes a one-sided polynomial with isolated positive zeros:
strict positivity everywhere is NOT required for the exclusion.

## 4. The zero exception and cyclic words

The pair polynomial P is identically zero exactly when the two
positive triples are identical. Here is the full algebraic guard.
The rational response of(y,x,z) has a nonremovable negative pole
at-1/x. Its numerator factor kz-rho cannot vanish there because
z,rho,x>0. The other factor can cancel at most one of the two
denominator factors, including when y=x; at least a simple pole
remains. Thus equality of the two rational responses first forces
x=u, since otherwise their nonremovable pole locations differ.
Equality on the positive axis extends to the rational identity
by the polynomial identity P=0.

With x=u, equality of the two numerator polynomials gives
z-w=rho*(y-v) and y*z=v*w. Substitute z=w+rho*(y-v) into the
second equality to get(y-v)*(w+rho*y)=0. The second factor is
positive, so y=v and then z=w. Conversely identical triples
plainly give P=0. No phase-distinctness assumption is hidden here.

For a nonconstant actual cyclic word of ANY period, the column
ratios cannot all be equal: in that case F is the constant rho/k
and the word would be constant. Therefore Section3 applies to
every nonidentical pair of its phase triples. If the word has
least period p, no two different phases can have the same
previous/current pair, because the deterministic recurrence would
then repeat that rotation for all future phases. Thus all such
pair cubics are nonzero and must change sign on the positive axis.
For a word with a repeated shorter period, identical triples
remain an explicit harmless exception.

## 5. Necessary polynomial tests and precise scope

Under Section3's distinct-ratio hypothesis, if all four coefficients
in(3) are nonnegative and
at least one is positive, R(k)>0 for every k>0 and the two actual
updates are impossible. The same applies to all four nonpositive
coefficients with at least one strict sign. More general exact
certificates that a nonzero R is one-sided are valid even when
some coefficients have mixed signs and R has a positive zero.

These are necessary compatibility tests for two updates and hence
for cyclic words of every period. They do not show that any
remaining word has a positive mass solution. They do not exclude
all periods, prove convergence or certify a solver verdict. No
column-count bound, marginal normalization, finite parameter box,
positive mass floor or two-column convergence theorem was used
in Sections1–4. Any production assertion still needs its own
formal/source binding and the prescribed pre-use review.
