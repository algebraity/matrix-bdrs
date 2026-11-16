# Ground-state covariance and cross-state resolvent geometry

Agent4, 2026-11-16 UTC. Complete analytic companion before finite
calibration or use. The [main operator proof](PROOF.md) supplies the
actual physical definitions and its unique positive fixed point. This
companion proves exact static identities, not a Lyapunov theorem or a
global convergence claim. Independent review and specialized formal
binding remain separate.

## 1. Positive normalization by the fixed-point resolvent

Keep positive poles s_j, masses c_j, total R, rho>0 and the weighted
inner product with mu_j=c_j*s_j. Let A=diag(s_j),
alpha=(1+rho)/R and

    C=A-alpha*|one><one|_mu,
    e_x=(A+xI)^-1 one,
    L=C+x_star I,  e_star=e_(x_star).

The main proof gives alpha*sum_j mu_j*e_star,j=1 and L*e_star=0.
Define

    nu_j=alpha*mu_j*e_star,j.

Every nu_j is positive and sum_j nu_j=1. These are a probability
measure, even when the original column masses do not sum to one.
Repeated pole values are allowed throughout; let d be the number of
distinct pole values after grouping their positive masses.

For real functions U,V on this finite support, use

    Cov_nu(U,V)=sum_j nu_j*U_j*V_j
                       -(sum_j nu_j*U_j)*(sum_j nu_j*V_j).

## 2. The entire operator form is a covariance

For arbitrary real vectors u,v, put U_j=u_j/e_star,j and
V_j=v_j/e_star,j. Then

    <u,Lv>_mu = (1/alpha)*Cov_nu(U,V).                (1)

Indeed the left side is

    sum_j mu_j*(s_j+x_star)*u_j*v_j
       -alpha*(sum_j mu_j*u_j)*(sum_j mu_j*v_j).

Substituting u=e_star*U and v=e_star*V changes the first term
to (sum nu_j U_j V_j)/alpha and the second to
(sum nu_j U_j)(sum nu_j V_j)/alpha. This proves (1) for signed
as well as positive vectors. In particular it proves the positive
semidefiniteness and kernel of this form directly: covariance on the
diagonal is a variance, zero exactly when U is constant. Since all
nu_j>0, the kernel is exactly the line spanned by e_star. No matrix
square root or approximate eigenvector enters this identity.

## 3. A cross-state sign identity

For x,y>0 define K(x,y)=<e_x,L e_y>_mu. Coordinatewise,

    e_x/e_star = 1-(x-x_star)*e_x.

Constants have zero covariance with every vector. Therefore (1) gives

    K(x,y) = ((x-x_star)*(y-x_star)/alpha)
                         *Cov_nu(e_x,e_y).           (2)

The elementary finite covariance identity is

    Cov_nu(U,V)=sum_(i<j) nu_i*nu_j*(U_i-U_j)*(V_i-V_j).

To verify it, expand the right side as one half of the ordered double
sum and use sum nu=1. For the two resolvents it yields

    Cov_nu(e_x,e_y)
      =sum_(i<j) nu_i*nu_j*(s_i-s_j)^2
        /[(s_i+x)*(s_j+x)*(s_i+y)*(s_j+y)].           (3)

Every denominator is positive. If d>=2, at least one numerator is
strictly positive, so the covariance in (3) is strictly positive
for EVERY x,y>0. Consequently

    sign K(x,y)=sign[(x-x_star)*(y-x_star)],           (4)

and its only zeros are x=x_star or y=x_star. When d=1 all these
forms vanish, exactly as the separate constant-map case requires.
The diagonal case is the main proof's positive static error.

## 4. Equality, strict correlation and rank

Finite weighted Cauchy gives

    K(x,y)^2 <= K(x,x)*K(y,y).                       (5)

For example apply nonnegativity of
sum nu_j[(U_j-E_nu U)-t*(V_j-E_nu V)]^2 for every real t;
its discriminant proves the covariance inequality. Equality for
two nonconstant vectors means their centered vectors are linearly
dependent, equivalently U_j=a*V_j+b on the whole support.

Assume x,y are both different from x_star and d>=2. By (2), equality
in (5) is precisely affine dependence of e_x and e_y on the pole
support. If d=2, the mean-zero space has dimension one, so equality
always holds. If d>=3 and x!=y, it is STRICT. Otherwise an affine
identity

    1/(s+x) = a/(s+y)+b

at three distinct positive support points would, after clearing
the positive denominators, make a polynomial of degree at most two
have three distinct zeros. It would be the zero polynomial. Its
quadratic coefficient gives b=0, its linear coefficient gives a=1,
and the constant coefficient then gives y=x, a contradiction.
When x=y equality is immediate. Thus all equality cases of (5)
are explicit, including the root cases where both sides are zero.

More generally take m distinct positive shifts x_1,...,x_m, none
equal to x_star. Their matrix [K(x_i,x_j)] has rank

    min(m,d-1).                                      (6)

It is congruent by an invertible diagonal matrix to the covariance
Gram matrix of e_(x_i), so its rank is at most d-1. If m<=d-1,
zero variance of a linear combination would mean

    sum_i a_i/(s+x_i) = b

at d>=m+1 distinct support points. Clearing the m distinct negative
poles gives a polynomial of degree at most m with at least m+1
zeros. It is identically zero; evaluating at each negative pole
gives every a_i=0, followed by b=0. This proves positive definiteness
and rank m. For m>d-1 choose d-1 shifts and apply the just-proved
case, obtaining the lower bound d-1. The case d=1 is zero rank.

These are ranks of static resolvent error vectors, not the rank
of the actual two-row physical kernel or a lower bound on rows.

## 5. Scope and finite verification

Equations (1)-(6) describe exact cross-state geometry in one common
positive operator model. With two distinct pole values every error
vector is collinear after applying this positive form; with three
or more distinct values, distinct nonroot shifts have strict
correlation inequality and the indicated higher static span.
This helps distinguish a one-dimensional error representation from
a curved resolvent family. It does not obstruct a different scalar
coordinate or prove a counterexample to convergence.

No decrease along an actual update follows from covariance positivity,
the sign in (4), or rank (6). In particular the main proof's example
with current exactly x_star and previous different from x_star still
prevents interpreting K(x,x) as a one-state Lyapunov function. Any
global argument must separately control the coupled states or a
multistep trapping construction.

The [standalone exact checker](../../../code/2xn/secular_operator_form/check_covariance.py)
compares the direct weighted operator, arbitrary signed-vector
covariance, positive pair expansion, equality cases and ranks on
finite rational noncyclic fixtures. It uses neither a numerical
eigensolver nor an outside convergence theorem. No query, production
assertion or earlier frozen artifact is changed.
