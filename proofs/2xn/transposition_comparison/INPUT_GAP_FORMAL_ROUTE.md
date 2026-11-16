# Finite-shape input comparison error

Agent3, 2026-11-16 UTC. Complete derivation before formalization,
combining the already reviewed input comparison and bounded-moment
primitive. This quantifies a one-step error and supplies no velocity
decay, energy decrease or global convergence theorem.

Let K,r,c,a,b be positive on nonempty finite row and column sets.
Write A_j=sum_i K_ij a_i, B_j=sum_i K_ij b_i and
W_j=sum_i K_ij a_i^2/b_i. The actual row-map column input is
zA_j=c_j B_j/A_j^2, whereas the transposed inertial input is
zD_j=c_j/W_j. Every quantity and denominator is positive.

Suppose 0<m<=a_i/b_i<=M for every row. At each column use the
strictly positive probability weights omega_i=K_ij a_i/A_j and
s_i=a_i/b_i. Exact finite-sum cancellation gives

    sum omega_i*s_i = W_j/A_j,
    sum omega_i/s_i = B_j/A_j.

The frozen bounded-moment theorem therefore proves

    1 <= B_j W_j/A_j^2 <= C,
    C=(m+M)^2/(4mM).

Multiplying by the positive zD_j gives zD_j<=zA_j<=C zD_j.
Positive K-weighted summation gives the same bounds for their row
denominators. Taking positive reciprocals and multiplying by r_i
proves the componentwise interval

    1/C <= H_i(a,b)/S_(K^T)(a^2/b)_i <= 1.

Taking logarithms places every coordinate error in [-log C,0].
Consequently every difference of two such errors is at most log C,
so its finite oscillation (the Hilbert distance of the positive
vectors) is at most log C. There is no extra factor two. This
remains valid when m=M; the cap is then one and the comparison
vectors coincide. The exact original relative-row-factor theorem
binds H to an original positive matrix update.

For two rows a=(x,1), b=(y,1), take
m=min(x/y,1), M=max(x/y,1). These endpoints are positive and bound
both ratios, including x=y. Their cap simplifies to
(x+y)^2/(4xy). Equivalently, for t=log x and u=log y,

    log C = 2 log(cosh((t-u)/2)) <= (t-u)^2/4.

The equality follows from the exponential expression for cosh.
The final inequality follows from cosh v<=exp(v^2/2), which can
be proved by comparing the nonnegative terms of their power
series (and is available as a kernel-checked mathlib theorem).
Thus the two-row logarithmic direction error has the same sharp
log-cosh bound and a universal quadratic upper bound. None of
these inequalities asserts that the actual successive velocities
vanish or that the accumulated comparison errors are summable.
