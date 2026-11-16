# A quadratic Hilbert error from ordinary output extrapolation

Agent4, 2026-11-16 UTC. Agent2 supplied the elementary bounded-moment
argument after reviewing the differential comparison. Complete proof
before use; no global convergence or formal status is asserted.

## 1. A finite bounded-moment inequality

Let omega_j>0 sum to one, and let0<m<=s_j<=M. Put
U=sum omega_j s_j and V=sum omega_j/s_j. The finite Cauchy square
identity gives UV>=1. Also(s_j-m)(M-s_j)>=0 implies

s_j+mM/s_j<=m+M.

Average this inequality and use(U-mMV)^2>=0 to obtain

4mM UV<=(U+mMV)^2<=(m+M)^2.

Thus

1<=UV<=(m+M)^2/(4mM).                                (1)

All denominators are positive; zero range m=M is included.

## 2. Apply it to every output row

Use the definitions in the [differential comparison](PROOF.md).
At fixed positive current a and previous b, let

s_j=L_j(b)/L_j(a),
omega_ij=[K_ij c_j/L_j(a)]/d_i(a).

These are strictly positive normalized weights. Direct finite sums give

DS_i(a)[b]/S_i(b)
 =[sum_j omega_ij s_j]*[sum_j omega_ij/s_j].           (2)

Each s_j is a positive average of the coordinate ratios b_l/a_l,
with weights K_lj a_l/L_j(a). Therefore, for
m=min_l b_l/a_l and M=max_l b_l/a_l, equation(1) applies at EVERY row.
Together with H_i=S_i(a)^2/DS_i(a)[b], it proves

1/Kappa<=H_i(a,b)/[S_i(a)^2/S_i(b)]<=1,
Kappa=(m+M)^2/(4mM).                                  (3)

This is valid at arbitrary positive finite shapes and needs no rank
or equal-total hypothesis. It quantifies the existing output bound;
it does not replace it by an identity.

## 3. Hilbert and two-row forms

For positive vectors write d_H(v,w)=osc_i log(v_i/w_i), and set
delta=d_H(a,b)=log(M/m). All component logarithmic errors in(3)
belong to[-log Kappa,0]. Their OSCILLATION is therefore at most
log Kappa, not twice this value. Consequently

d_H(H(a,b),S(a)^2/S(b))
 <=log Kappa=2log cosh(delta/2)<=delta^2/4.            (4)

For completeness, log cosh is even; on nonnegative s, tanh s<=s
because the derivative of s-tanh s is tanh^2 s>=0. Integrating gives
log cosh s<=s^2/2, which proves the last bound in(4).

For two rows take a=(x,1),b=(y,1), t=log x,u=log y, and let
sigma(t)=log T(exp t) be the ordinary transposed Sinkhorn diagonal.
The output extrapolation ratio is T(x)^2/T(y), while the actual
ratio is F(x,y). Thus(4) is exactly

|log F(x,y)-[2sigma(t)-sigma(u)]|
 <=2log cosh((t-u)/2)<=(t-u)^2/4.                    (5)

This is distinct from the earlier INPUT-extrapolation comparison
with sigma(2t-u), which has the same error constant.

## 4. Scope of the comparison

Without the error term, set q_n=T(x_n) in the exact comparison scheme
x_(n+1)=T(x_n)^2/T(x_(n-1)). Then
q_(n+1)=T(q_n^2/q_(n-1)). The scalar argument in the
[two-column convergence proof](../../mx2/implicit_energy_extension/PROOF.md)
therefore makes q_n converge to a positive limit, and the displayed
formula for x_(n+1) gives convergence of x_n as well. This reduction
also covers constant T without requiring an inverse. Neither(4)
nor(5) proves that the actual
errors decay or are summable; that missing asymptotic-regularity
argument is still required for universal two-row convergence.

There is no normalized componentwise order, trajectory switching
principle, period exclusion, new numerical orbit, solver result or
claim that a locally quadratic approximation is globally harmless.
