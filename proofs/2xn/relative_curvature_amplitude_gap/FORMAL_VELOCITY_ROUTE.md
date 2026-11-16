# Same-map velocity curvature through three positive moments

Agent3, 2026-11-16 UTC. Complete alternative algebraic route before
implementation, for Section 2 of the [relative-curvature proof](PROOF.md).
It retains the same physical map and also includes the zero-variance
case. It does not prove dissipation or convergence.

For positive `A,B,C` with `B^2<=A*C`, write `E=exp(-v)` and define

```
T(a,b,v) = b*E/(a+b*E),
P(v) = T(B,C,v), Q(v) = T(A,B,v), beta(v)=P(v)-Q(v),
R(v) = log(A+B*E)-log(B+C*E)
       -log(A+B)+log(B+C).
```

Every denominator is positive. Direct differentiation gives
`T'=-T*(1-T)`, `R'=beta`, and
`beta'=beta*(P+Q-1)`. The exact difference is

```
beta = E*(A*C-B^2)/((B+C*E)*(A+B*E)).
```

Consequently `0<=beta<1`, including `A*C=B^2`. Since `0<Q<=P<1`,
the two inequalities `-(1-beta)<=P+Q-1<=1-beta` give

```
|beta'| <= beta*(1-beta).
```

Put `etaR=beta*(1-beta)`. Its derivative is
`etaR'=(1-2beta)*beta'`, so `|etaR'|<=etaR`. The already proved
nonnegative scalar Gronwall transport applies without dividing by
`etaR` and gives `etaR(v)<=exp(|v|)*etaR(0)`. Thus

```
|R''(v)| <= exp(|v|)*beta(0)*(1-beta(0)).
```

For actual positive finite two-row data and positive current `x`, take

```
A=moment0(k,c,x), B=x*moment1(k,c,x), C=x^2*moment2(k,c,x).
```

Finite Cauchy gives `B^2<=A*C`, with no nonconstant-kernel assumption.
The literal scalar map satisfies

```
F(x,x*exp(-v)) = rho*x*(A+B*exp(-v))/(B+C*exp(-v)).
```

Positive logarithm rules therefore identify `R(v)` exactly with
`log F(x,x*exp(-v))-log F(x,x)`. No separately chosen diagonal or
velocity map is introduced. For probability masses, the previously
proved moment identities give `B+C=pi`, `A+B=1-pi`, and
`B=(1-mu)*pi*(1-pi)`. These identify `beta(0)=mu`, where `mu` is
the SAME physical Bernoulli fraction at `x`.

At `x=exp(t)`, `x*exp(-v)=exp(t-v)`. The resulting physical bound is

```
|d^2/dv^2 [log F(exp(t),exp(t-v))-sigma(t)]|
  <= exp(|v|)*eta(t), eta(t)=mu(t)*(1-mu(t)).
```

Combined with the frozen physical current transport
`eta(t)<=exp(|t-m|)*eta(m)`, this is the exact relative second-derivative
input needed for the Taylor estimate. Taylor, finite cyclic range,
periodic recurrence and the final amplitude inequality remain separate
implementation obligations. No source or query from earlier freezes
is modified.
