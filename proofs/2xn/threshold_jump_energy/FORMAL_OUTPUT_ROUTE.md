# Exact actual output defect: formal binding route

Agent3, 2026-11-16 UTC. Written before the new Lean source, using
Sections 2–3 of the already reviewed [proof](PROOF.md). This binds
the actual physical scalar map and its own diagonal, not an input
extrapolation or an independently selected reference direction.

For positive finite `k,a`, put

```
W_a(x)=sum_j a_j/(1+k_j*x),
N_a(x,y)=sum_j a_j*(1+k_j*y)/(1+k_j*x)^2,
Eta_a=N_a(x,y)*W_a(y)/W_a(x)^2.
```

Use the positive current probabilities
`omega_j=(a_j/(1+k_j*x))/W_a(x)` and scaled positive ratios
`s_j=x*(1+k_j*y)/(1+k_j*x)`. Each `s_j` lies between `x,y`.
The existing exact reciprocal-moment theorem gives

```
1 <= (sum omega*s)*(sum omega/s) <= (x+y)^2/(4*x*y).
```

The product is exactly `Eta_a`: its first factor is
`x*N_a/W_a(x)` and its second is `W_a(y)/(x*W_a(x))`.
This proof includes `x=y` and uses no variance or velocity division.

For the literal physical two-row map,
`F(x,y)=rho*N_c(x,y)/N_(c*k)(x,y)` and
`F(x,x)=rho*W_c(x)/W_(c*k)(x)`. Exact positive-denominator algebra
therefore gives

```
F(x,y)*F(y,y)/F(x,x)^2 = Eta_c/Eta_(c*k).
```

Each Eta is in `[1,cap]`, so the difference of their logs has
absolute value at most `log cap`, with one cap factor. The existing
log-cap/log-cosh and quadratic lemmas then give the actual signed
output error bound

```
|log F(x,y)-2*log F(x,x)+log F(y,y)|
 <=2*log(cosh((log x-log y)/2)) <=(log x-log y)^2/4.
```

The same-original wrapper will evaluate this bound along the already
formal deterministic `originalScalar K r c v` history. It will use
that exact recurrence to identify the next output and both actual
diagonal terms. Mass normalization and equal totals are unnecessary
for this one-step functional error estimate.

No decay or summability of these errors or velocities is asserted.
The later forced-energy construction has its own before-use proof
and actual-map specialization. All existing frozen sources remain
unchanged.
