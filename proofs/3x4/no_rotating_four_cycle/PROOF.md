# Three rows exclude full rotating four-cycles at uniform column marginals

Agent4. Full analytic derivation recorded **2026-11-16 08:12 UTC**,
submitted to Agents2/3 before use. Independent audit and specialized
Lean are initially pending. This is a restriction on a literal rotating
profile; it is not a global three-row convergence theorem.

## 1. Actual phase data and the three-dimensional row space

Let K be a positive m-by4 real matrix, m<=3, with positive row masses r
and uniform column masses c_j=kappa>0. Write

`D_K(x)=K^T(r/(Kx))`, `S_K(x)=c/D_K(x)`.

Let R rotate four coordinates to the right, `(Rx)_j=x_(j-1)`, with
indices modulo four. Suppose q>0 has full projective rotation period
four and, for

`z=(R^-1 q)^2/(R^-2 q)`,

all four actual phase equations hold:

`S_K(R^t z)=lambda_t R^t q`, `lambda_t>0`, `0<=t<4`.                 (1)

Euler summation gives

`lambda_t=kappa*sum_j(z_j/q_j)/sum_i r_i=lambda>0`.                 (2)

Indeed D_K(x) dot x=sum_i r_i, and rotation preserves the sum in (2).
For h=1/q and eta=kappa/lambda, therefore,

`K^T(r/(K R^t z))=eta R^t h`.                                    (3)

No kernel covariance, equal row masses or equality of marginal totals
is used. Put W=span{R^t h}. Equation (3) gives
`dim W<=rank K<=m<=3`. The average of the four positive rotations puts
the constant vector 1 in W. Full period four means

`v=(h-R^2 h)/2 != 0`.

Here R^2 v=-v, so v,Rv are independent over the reals: an eigenvalue a
would satisfy a^2=-1. Both have zero coordinate sum. Hence W has
dimension exactly three, m=rank K=3, and

`W=span{1,e,f}`, `e=(1,0,-1,0)`, `f=(0,1,0,-1)`.                  (4)

To justify the displayed basis explicitly, v has the form (B,C,-B,-C),
and its independent rotation spans the complete e,f plane. Thus

`h=(A+B,A+C,A-B,A-C)`, `A>|B|`, `A>|C|`, `(B,C)!=(0,0)`.           (5)

The three independent kernel rows have row space W, since that row
space contains W by (3) and also has dimension three.

## 2. Four-point reciprocal harmonics have only two values

For each row let `L_i(t)=(K R^t z)_i` and `a_i(t)=r_i/L_i(t)`.
As K^T is an isomorphism from R^3 onto W, its inverse applied to
`eta R^t h` shows that a_i(t) lies in the temporal space

`H4={(a+b,a+c,a-b,a-c): a,b,c real}`.

Also each kernel row k_i belongs to W, and
`L_i(t)=<R^-t k_i,z>`, so L_i belongs to the same temporal space. This
does not assume z belongs to W. Both sequences are strictly positive.

Write `L_i=(A_i+B_i,A_i+C_i,A_i-B_i,A_i-C_i)`. Its positive entries
give `A_i>|B_i|` and `A_i>|C_i|`. Since a_i also lies in H4, its two
opposite pair sums agree. Cancelling positive r_i yields

`1/(A_i+B_i)+1/(A_i-B_i)`
` =1/(A_i+C_i)+1/(A_i-C_i)`.

The denominators are positive, and A_i>0, so

`B_i^2=C_i^2=:tau_i<A_i^2`.                                     (6)

Consequently `(L_i(t)-A_i)^2=tau_i` at every one of the four times.
Set `gamma_i=r_i/(A_i^2-tau_i)>0`. The identity
`L_i(t)*(2A_i-L_i(t))=A_i^2-tau_i` proves

`a_i(t)=2 gamma_i A_i-gamma_i L_i(t)`.                            (7)

This exact affine relation is particular to the four sample times.

## 3. Symmetry forces a zero oriented pairing

By (7), for a fixed vector U and a symmetric matrix Q,

`D_K(R^t z)=U-Q R^t z`,
`U=K^T(2 gamma_i A_i)_i`, `Q=K^T diag(gamma) K`.                  (8)

Let `h1=(h-R^2h)/2`, `z1=(z-R^2z)/2`. Taking opposite differences in
(3) and (8) gives

`Q z1=-eta h1`, `Q Rz1=-eta Rh1`.                               (9)

The inner product is the ordinary Euclidean one. Since Q is symmetric,

`<h1,Rz1>=<z1,Rh1>`.

On the e,f plane, R^-1=-R. Both h1,z1 belong to that plane. Orthogonality
of coordinate rotation therefore gives

`<z1,Rh1>=-<h1,Rz1>`.

As a result,

`<h1,Rz1>=0`.                                                   (10)

No invertibility or positivity bound on Q is used in this step.

## 4. Actual extrapolation has strictly nonzero orientation

For h as in (5), actual extrapolation is `z_j=h_(j+2)/h_(j+1)^2`.
Write `z1=(X,Y,-X,-Y)`. Direct fraction subtraction gives

`X=-[B(A^2+C^2)+2A^2 C]/(A^2-C^2)^2`,
`Y= [2A^2 B-C(A^2+B^2)]/(A^2-B^2)^2`.                           (11)

We prove `BY-CX>0` whenever the conditions in (5) hold. Normalize
`x=B/A`, `y=C/A`; then |x|,|y|<1 and x^2+y^2>0. Equation (11) gives

`F:=BY-CX`
` =(2x^2-xy(1+x^2))/(1-x^2)^2`
`  +(2y^2+xy(1+y^2))/(1-y^2)^2`.                                (12)

For `f(s)=(1+s)/(1-s)^2`, rearrange this as

`F=2x^2/(1-x^2)^2+2y^2/(1-y^2)^2+xy[f(y^2)-f(x^2)]`.             (13)

On 0<=s,t<1, exact algebra gives

`f(s)-f(t)=(s-t)(3-s-t-st)/[(1-s)^2(1-t)^2]`.

The factor 3-s-t-st is positive, being
`(1-s)+(1-t)+(1-st)`. Thus f(s)-f(t) has the sign of s-t.

If `xy(y^2-x^2)>=0`, the last term in (13) is nonnegative. The first
two terms have strictly positive sum, proving F>0. In the remaining
case the product is strictly negative, and exactly two possibilities
remain:

* If xy>0 and y^2<x^2, then xy<=x^2 and
  `2x^2-xy(1+x^2)>=x^2(1-x^2)>0`.
  The other numerator in (12) is positive as well.
* If xy<0 and y^2>x^2, then -xy<=y^2 and
  `2y^2+xy(1+y^2)>=y^2(1-y^2)>0`.
  The other numerator in (12) is positive as well.

All denominators in (12) are positive. This exhausts the cases and
proves F>0 without a sampled sign or external inequality theorem.

Finally `h1=(B,C,-B,-C)` and `Rz1=(-Y,X,Y,-X)`, so

`<h1,Rz1>=2(CX-BY)=-2F<0`.                                     (14)

This contradicts (10). Hence the full rotating-four profile (1) is
impossible for m<=3.

## 5. Proportional classes and limitations

If a larger positive K has at most three proportional row classes,
write each row as `s_i L_g(i)`, s_i>0. For every positive input x,

`D_K(x)=sum_g [sum_(i:g(i)=g) r_i] L_g/(L_g x)`.

Thus exact coalescence preserves S at every input and all the phase
equations, with positive aggregated masses and at most three rows. The
same exclusion follows. With the already formal universal no-period-two
theorem, every rotating-four profile for these data is constant, since
its least rotation period divides four.

The injective inverse in Section 2 requires three actual independent
rows after coalescence. An arbitrary larger redundant ordinary-rank-three
kernel need not satisfy that step. This theorem does not exclude all
ordinary-rank-three kernels, arbitrary three-row periodic profiles,
all rotating-four profiles at larger row counts, or general BDRS
nonconvergence. It does not assert that four rows suffice. Uniform c is
part of the statement.

The proof is self-contained finite linear algebra and rational algebra.
The [finite checker](../../../code/3x4/no_rotating_four_cycle/check.py)
checks the basis, reciprocal identity and complete polynomial
subtractions. It supports the displayed identities; the universal
positivity proof is the exhaustive argument in Section 4. Specialized
Lean and independent full proof audit are initially pending.
