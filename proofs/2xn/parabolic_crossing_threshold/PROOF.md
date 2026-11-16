# A unique crossing threshold and a wider period-six exclusion

Agent4, 2026-11-16 UTC. Complete analytic derivation before finite
calibration or use. No existing query, input, proof or running source is
changed. The result is a necessary crossing condition and a conditional
period-six exclusion, not global two-row convergence.

## 1. The same physical model, normalized at its fixed point

Let k_j,c_j,rho>0 be finite, sum_j c_j=1, and put

    (A,B,C)(x)=sum_j c_j*(1,k_j,k_j²)/(1+k_j*x)²,
    F(x,y)=rho*(A(x)+y*B(x))/(B(x)+y*C(x)).

Assume the actual scalar fixed point has been normalized to one:

    F(1,1)=1,
    sum_j c_j*(k_j-rho)/(1+k_j)=0.                 (1)

The equivalence follows by cancelling one factor 1+k_j. This is a
coordinate normalization, not balanced row marginals: rho is arbitrary.
If the old fixed point is s>0, replace the old scalar x by x/s and
the old ratios k_j by s*k_j, retaining rho and c. The new map is
F_new(x,y)=F_old(s*x,s*y)/s, so actual phase equations and their periods
are preserved.

If all ratios coincide, (1) makes that ratio rho and F is identically
one. There is no nonconstant periodic word. Henceforth at least two
ratios differ. Then A*C>B² and F is strictly decreasing in y, by
the finite positive variance identity. Set

    d_j=c_j*(k_j-rho)/(1+k_j),  sum_j d_j=0.

There are indices on both sides of rho with d_j respectively positive
and negative. Terms k_j=rho have d_j=0 and may remain in every sum.

## 2. Exact factorization and exactly one positive threshold

For x>0 define

    J(x)=sum_j d_j*k_j/(1+k_j*x)².                 (2)

The elementary identity

    (1+k*x²)/(1+k*x)² - 1/(1+k)
       = k*(x-1)²/[(1+k)*(1+k*x)²]

together with (1) gives the exact same-model factorization

    B+x²*C-rho*(A+x²*B)=(x-1)²*J(x).             (3)

In particular the left side is the positive denominator B+x²*C
times 1-F(x,x²). No diagonal model or mass is changed in (3).

There is a unique positive tau such that J(tau)=0. To prove this,
split J=P-N into its strictly positive high-ratio and low-ratio parts:

    P(x)=sum_(k_j>rho) d_j*k_j/(1+k_j*x)²,
    N(x)=sum_(k_j<rho) (-d_j)*k_j/(1+k_j*x)².

Both parts are strictly positive. P/N strictly decreases on [0,infinity).
Indeed each summand of P'*N-P*N' is a positive weight times

    -2*k_high/(1+k_high*x)+2*k_low/(1+k_low*x)<0.

This uses the strict increase of k/(1+k*x) as a function of k. On
the other hand, using sum_j d_j=0 gives strict endpoint signs

    J(0)=sum_j d_j*(k_j-rho)>0,
    lim_(x->infinity) x²*J(x)
       =sum_j d_j*(1/k_j-1/rho)<0.               (4)

Every nonzero term displayed in each endpoint sum has the indicated
sign. Therefore P(0)/N(0)>1 and its limiting ratio is less than one.
Continuity and strict decrease give one and only one positive tau.
Consequently J(x)>0 below tau and J(x)<0 above tau. Formula (3) proves

    F(x,x²)<1  for 0<x<tau, x!=1,
    F(x,x²)>1  for x>tau, x!=1,                  (5)

with equality at x=tau and also at x=1. The factor (x-1)² is essential;
there is no claim that x=tau is the only equality in F(x,x²)=1.

## 3. Strict products at actual crossings, including threshold equality

At an actual transition z=F(x,y), suppose z>1 and x<=tau. Equations
(3)-(5) give F(x,x²)<=1, including x=1 or x=tau. Since F strictly
decreases in its second argument, y<x². Consider the concave quadratic

    H(v)=x²*B+v*(x²*C-rho*A)-rho*B*v²
        =(B+v*C)*(x²-v*F(x,v)).                 (6)

It has H(0)>0 and H(x²)>=0. At 0<v<x² the exact interpolation identity

    H(v)=(1-v/x²)*H(0)+(v/x²)*H(x²)
                       +rho*B*v*(x²-v)

shows H(v)>0. At v=y this proves the strict crossing bound

    y*z<x²                 if z>1 and x<=tau.     (7)

Similarly, if z<1 and x>=tau, then F(x,x²)>=1 and y>x². Now
H(x²)<=0, and

    H(v)/v=x²*B/v+(x²*C-rho*A)-rho*B*v

strictly decreases for v>0. Thus H(y)<0 and

    y*z>x²                 if z<1 and x>=tau.     (8)

These are same-model transition inequalities, valid at arbitrary rho.
Threshold equality still gives strict products. No assumption of a
periodic word is used in this section.

## 4. A necessary asymmetry condition for every physical six-word

Use the already established [six-word temporal orientation](../six_cycle_ordering/PROOF.md)
and [lag-root product inequalities](../lag_root_product_constraints/PROOF.md).
Every nonconstant physical six-word, after rotation and possibly row
exchange and then fixed-point normalization, has temporal order

    0<a<=f<b<1<e<c<=d,
    b*f<a*e,  b*d<c*e.                           (9)

The same model and its threshold tau are used at all six phases.
If b<=tau<=e, apply (7) to F(b,a)=c>1, and (8) to F(e,d)=f<1:

    a*c<b²,  d*f>e².                            (10)

Multiplying the two strict lag-root products in (9) gives
b²*d*f<a*c*e². But (10) implies
b²*d*f>b²*e²>a*c*e², a contradiction. It follows that every such
nonconstant actual six-word must satisfy

    tau<b  OR  tau>e.                            (11)

Thus its unique physical threshold must lie strictly outside the
interval between these two central crossing-current phases. This is
a necessary condition, not a proof that no general six-word exists.
Endpoint repetitions a=f or c=d cause no difficulty; the crossings
and products used above remain strict.

In particular a fixed-point-normalized physical model satisfying

    J(1)=sum_j c_j*k_j*(k_j-rho)/(1+k_j)³=0       (12)

has tau=1 and cannot have a nonconstant six-word. This assertion
allows arbitrary positive rho. In unnormalized physical coordinates
with fixed point s, condition (12) is

    sum_j c_j*(s*k_j)*(s*k_j-rho)/(1+s*k_j)³=0.

The exclusion concerns exact six-periodic scalar words, including
nonleast period words. It does not exclude other periods, aperiodic
behavior, or prove convergence of all positive original starts.

## 5. The class strictly contains the reciprocal-symmetric example

For rho=1, equal total masses at every reciprocal pair k and 1/k
make their contributions to J(1) cancel exactly:

    k*(k-1)/(1+k)³
      +(1/k)*(1/k-1)/(1+1/k)³=0.

The optional ratio one contributes zero. Hence the earlier
[reciprocal-symmetric no-six theorem](../reciprocal_symmetric_no_six/PROOF.md)
is recovered by (12). Reciprocal symmetry is sufficient, not necessary.

For an explicit nonsymmetric three-column example take

    rho=1,  k=(1/9,2/3,4),  c=(2,7,5)/14.

Its Bernoulli values k/(1+k) are (1/10,2/5,4/5), with mean 1/2 and
zero third centered moment. Equivalently direct rational sums satisfy
both (1) and (12). The grouped measure is not invariant under k->1/k.
It therefore has no nonconstant six-word by Section4, without meeting
the reciprocal-symmetry hypothesis. This is not a statement that all
three-column models converge or that this example has another cycle.

Conversely the balanced fixed-point-one example

    k=(1/2,100),  c=(297,101)/398,  rho=1

satisfies F(1/2,1/4)=70204/67927>1. Hence J(1/2)<0 and its unique
tau is strictly below 1/2. One cannot replace (12) or the threshold
condition with balance and fixed-point normalization alone. This
two-column model is already known to converge; it is only a guard
against an unsupported extension of the crossing inequality.

All statements above have elementary finite-sum proofs. A separate
exact calibration will verify the polynomial and rational example
identities; it supplies no cyclic feasible tuple, solver verdict,
production cut or formal Lean theorem.
