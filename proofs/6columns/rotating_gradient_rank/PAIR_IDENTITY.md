# A three-pair primitive-component proof with arbitrary phase gauges

Agent3 proposed this shorter formal route; Agent2 independently audited
and recorded the complete proof **2026-11-16 07:43 UTC**. It proves the
half-turn-marginal conclusion without an Euler/gauge-equality step.
Specialized Lean compilation has its own status.

Let K>0,r>0,c>0 on six columns, with c_j=c_(j+3). Let q>0,h=1/q and
\(Z_j=h_{j+2}/h_{j+1}^2\), indices modulo six. Assume only two positive
phase equations
\[
S_K(Z)=\lambda q,\qquad S_K(R^3Z)=\mu R^3q,\qquad\lambda,\mu>0.
\]
They give gradients
\(D(Z)_j=c_jh_j/\lambda\),
\(D(R^3Z)_j=c_jh_{j+3}/\mu\). The proof keeps the two positive gauges
independent; it does not need to derive their equality.

Suppose \(h_0-h_3=h_4-h_1=h_2-h_5=a\). For j=0,1,2 put
\[
\epsilon=h_j-h_{j+3}=(-1)^ja,\quad
v=h_{j+1},\quad u=h_{j+4}=v+\epsilon,
\quad z=h_{j+2},\quad w=h_{j+5}=z-\epsilon.
\]
All u,v,z,w are positive. Exact numerator subtraction gives
\[
\epsilon\left(\frac z{v^2}-\frac w{u^2}\right)
=\frac{\epsilon^2[v^2+z(v+u)]}{v^2u^2}\ge0,
\tag{1}
\]
strict when epsilon≠0. Indeed
\(zu^2-wv^2=z(u^2-v^2)+\epsilon v^2
=\epsilon[z(u+v)+v^2]\). No sign of epsilon needs to be assumed.

Let \(\Delta Z_j=Z_j-Z_{j+3}\); the opposite difference is its negative.
Pair j and j+3 in the gradient antimonotonicity sum. Using equal paired
masses, the pair is exactly
\[
\begin{aligned}
&(D(Z)_j-D(R^3Z)_j)\Delta Z_j
 +(D(Z)_{j+3}-D(R^3Z)_{j+3})(-\Delta Z_j)\\
&=c_j(1/\lambda+1/\mu)(h_j-h_{j+3})\Delta Z_j\\
&=c_j(1/\lambda+1/\mu)
 \frac{\epsilon^2[v^2+z(v+u)]}{v^2u^2}.
\end{aligned}
\tag{2}
\]
All three pairs are nonnegative; if a≠0, every one is strictly positive.
But direct finite algebra for positive inputs gives
\[
(D(Z)-D(R^3Z))\cdot(Z-R^3Z)
=-\sum_i r_i\frac{((KZ)_i-(KR^3Z)_i)^2}{(KZ)_i(KR^3Z)_i}\le0.
\]
This contradicts (2) if a≠0. Hence a=0, R3h=h and R3q=q. Thus a full
six-rotation projective profile is impossible under the proper-difference
condition; the exact primitive forms E/F cannot both vanish.

This is the same necessary-profile exclusion as
[HALF_TURN_MARGINALS.md](HALF_TURN_MARGINALS.md), with a shorter finite
pairing proof. No kernel covariance, equal marginal totals, full rotation
invariance of c or other four phase equations is required. It is not a
constraint on unrestricted non-permutation cycles.
