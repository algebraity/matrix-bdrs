# A uniform amplitude gap for every two-row six-cycle

Coordinator, 2026-11-16 UTC. Complete analytic derivation before use.
Agent2 independently checked the estimates and sharpened the rational
consequence to5/3. Independent final source review and specialized
Lean binding remain separate. No running query is modified.

## 1. Statement and exact logarithmic recurrence

Take any finite positive two-row kernel, positive column masses
normalized to sum one and positive row-mass ratio rho. Let x_i>0,
cyclically indexed modulo six, obey the exact actual scalar
recurrence. If the word is nonconstant, put

    t_i=log x_i, D=max_i t_i-min_i t_i>0.

We prove

    D^2>=64/243, hence max_i x_i/min_i x_i>5/3.       (1)

The bounds are independent of column count, column ratios, masses
and rho. Repeated phase values are allowed. This concerns STATE
amplitude; it is not a new global input-contrast convergence bound.

Use the exact [Bernoulli momentum identities](../bernoulli_momentum/PROOF.md).
For a real current log state t, set p=p(t) in(0,1), mu=mu(t)
in[0,1), h=logit(p), and sigma(t)=log F(exp t,exp t). Then
sigma'=mu. At incoming velocity v=t-u, define

    qbar(v)=(1-mu)*p+mu*logistic(h-v),
    R_t(v)=h-logit(qbar(v)).

The exact next log state is

    s=sigma(t)+R_t(v), R_t(0)=0, R_t'(0)=mu(t).      (2)

The derivative and identities refer to the same finite physical
data as the cyclic word, not an independently chosen diagonal map.
All these finite functions are smooth on their real domains.

## 2. Two uniform second-derivative bounds

The complete [elasticity control](../bernoulli_entropy_control/PROOF.md)
proves |mu'|<=mu*(1-mu)<=1/4. Thus

    |sigma''(t)|<=1/4 for every real t.              (3)

There is also a uniform previous-velocity bound which requires no
derivative in t. Fix t, write q=1-p, and put

    A=(1-mu)*p*q>0,
    B=p*(mu+(1-mu)*p)>0,
    C=q*(1-(1-mu)*p)>0.

Direct fraction addition in (2) gives

    R_t(v)=h-log(A+B*exp(-v))+log(C+A*exp(-v)).

For any U,V>0 the second derivative of log(U+V*exp(-v))
is U*V*exp(-v)/(U+V*exp(-v))^2, which lies in(0,1/4]
because (U-V*exp(-v))^2>=0. The difference of TWO numbers
in[0,1/4] has absolute value at most1/4, so

    |R_t''(v)|<=1/4 for every real v.               (4)

This is a difference bound, not a sum bound of1/2. If all physical
column ratios coincide, mu=0 and the same formulas remain valid;
that constant scalar map has no nonconstant cyclic word anyway.

Integrating the second-derivative bound twice proves the usual
Taylor estimate with remainder at most(distance)^2/8 in (3)-(4).
Likewise (3) gives |mu(t)-mu(m)|<=|t-m|/4 on every finite interval.
These are universal analytic estimates, not finite numerical tests.

## 3. Linearization about the midpoint, without a fixed-point premise

Let m=(max t_i+min t_i)/2, mu0=mu(m)>=0, and v_i=t_i-t_(i-1).
Then |t_i-m|<=D/2 and |v_i|<=D. Apply the Taylor bounds to
sigma(t_i), R_(t_i)(v_i), and mu(t_i)-mu0 in (2). The exact
recurrence becomes

    t_(i+1)=sigma(m)+2*mu0*(t_i-m)-mu0*(t_(i-1)-m)+e_i,

with

    |e_i|<=|t_i-m|^2/8+|t_i-m|*|v_i|/4+|v_i|^2/8
          =(|t_i-m|+|v_i|)^2/8<=9*D^2/32.           (5)

No assumption that m is the scaling fixed point is made. Let
bar_t be the arithmetic mean, xi_i=t_i-bar_t, and bar_e the mean
of the six errors. Averaging the recurrence and subtracting gives

    (L_mu0 xi)_i=xi_(i+1)-2*mu0*xi_i+mu0*xi_(i-1)
                =e_i-bar_e, sum_i xi_i=0.           (6)

The projection onto zero-mean vectors contracts Euclidean norm:
sum(e_i-bar_e)^2=sum e_i^2-6*bar_e^2<=sum e_i^2. Hence

    sum_i (L_mu0 xi)_i^2<=6*(9*D^2/32)^2.           (7)

## 4. Exact coercivity on the six-period zero-mean subspace

For ANY mu>=0, the operator L_mu=S-2*mu*I+mu*S^-1, with
cyclic shift(Sz)_i=z_(i+1), satisfies

    sum(L_mu z)_i^2 >= (1/4)*sum z_i^2
    whenever sum z_i=0.                             (8)

Here is a finite exact proof requiring no external Fourier theorem.
The following five integer vectors are mutually orthogonal,
nonzero, and each has coordinate sum zero:

    u1=(2,1,-1,-2,-1,1),  v1=(0,1,1,0,-1,-1),
    u2=(2,-1,-1,2,-1,-1), v2=(0,1,-1,0,1,-1),
    w =(1,-1,1,-1,1,-1).

Their squared norms are12,4,12,4,6. They therefore form a basis
of the five-dimensional zero-mean subspace. Direct cyclic
multiplication gives

    L_mu^T L_mu=(1+5*mu^2)*I
      -2*mu*(1+mu)*(S+S^-1)+mu*(S^2+S^-2).

Its eigenvalues on the first pair, second pair and last vector
are respectively

    3*mu^2-3*mu+1 = 3*(mu-1/2)^2+1/4,
    7*mu^2+mu+1 >=1,
    (1+3*mu)^2 >=1.

The latter two comparisons use only mu>=0. Orthogonality and
expansion in this basis prove(8). Every displayed matrix/vector
identity is polynomial with integer or rational coefficients.

## 5. Combine the exact constants

The range of xi is still D. Its two extreme coordinates give

    D^2=(max xi-min xi)^2
       <=2*((max xi)^2+(min xi)^2)<=2*sum xi_i^2.

The two extreme indices are distinct because D>0. From (7)-(8),

    D^2/8 <=(1/4)*sum xi_i^2
           <=6*(9*D^2/32)^2=243*D^4/512.

Divide by the positive D^2 and rearrange to obtain D^2>=64/243.

For the rational consequence use r=1/4 and elementary integration:

    log(5/3)=2*integral_0^r 1/(1-t^2) dt
      =2*r+2*integral_0^r t^2/(1-t^2) dt
      <2*r+2*r^3/[3*(1-r^2)]=1/2+1/90=23/45.

The strict comparison follows from 1/(1-t^2)<1/(1-r^2)
for0<t<r. Exact rational arithmetic gives

    64/243-(23/45)^2=13/6075>0.

Since D>0, its squared lower bound makes D>23/45>log(5/3).
Exponentiating proves(1). For a normalized six-word with minimum
one and maximum d this gives the simple necessary cut 3*d>5.

## 6. Scope

This excludes every positive two-row scalar six-word of amplitude
max/min<=5/3, for every finite positive column measure and every
positive rho. The existing exact scalar/projective interface
transfers it to the corresponding scalar states of actual matrix
cycles; it is not a bound on the entries of the physical matrix.

It proves neither exclusion of all period-six words, exclusion of
other periods, nor global convergence. No solver conclusion is
used and no existing live query is changed. The standalone exact
finite calibration checks the operator identities and rational
constants; it does not replace the universal Taylor argument.
