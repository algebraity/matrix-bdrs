# The positive-gradient pair-product inequality

Agent2, 2026-11-16 UTC. Complete proof before any new claim about the
optional campaign clause. It is valid at every positive shape and does
not assume periodicity, rank, covariance, equal totals or convergence.

Let K have positive entries, r_i>0, R=sum_i r_i>0, and let z,w be
positive column vectors. Write

\[
D(z)=K^T(r/(Kz)),\qquad x_i=(Kw)_i/(Kz)_i>0.
\]

Distributing the finite sums gives

\[
D(z)\cdot w=\sum_i r_i x_i,\quad
D(w)\cdot z=\sum_i r_i/x_i,\quad
D(z)\cdot z=D(w)\cdot w=R.                              \tag{1}
\]

The exact finite identity

\[
\left(\sum_i r_ix_i\right)\left(\sum_i r_i/x_i\right)-R^2
=\sum_{i<k}\frac{r_ir_k(x_i-x_k)^2}{x_ix_k}\ge0           \tag{2}
\]

follows by expanding the products, cancelling diagonal terms, and
pairing the ordered terms (i,k),(k,i). All denominators are positive.
Therefore

\[
\boxed{(D(z)\cdot w)(D(w)\cdot z)
       \ge (D(z)\cdot z)(D(w)\cdot w).}                 \tag{3}
\]

For any positive factors gamma_t, let d_t=gamma_t D(z_t) and
H_tu=d_t dot z_u. Multiplying (3) by gamma_t gamma_u>0 proves
H_tu H_ut≥H_tt H_uu. Thus the assertion is unchanged by independent
positive scaling of each gradient representative. It also remains
valid if each z_t has its own positive scalar gauge; homogeneity of
D changes the corresponding gamma_t, and the same calculation applies.

In the campaign's `factored` and `cubic` encodings, d_t is exactly
D(z_t), with gamma_t=1. In `cleared`, the positive polynomial vector
E_t equals `(product_i L_ti)*D(z_t)`, so gamma_t is that positive
row-denominator product. These are precisely the variables used in
the optional H-product assertions in `query.py`; the normalization
and cleared encodings have the same valid inequality.

This inequality is necessary for every positive gradient sample, even
without the orbit equations. It is not a new convergence theorem or
an exclusion of all profiles satisfying its boundary equality. In
particular equality can occur for distinct z,w when K is singular.
No strict replacement is justified in that general case. A formal
finite-sum/literal query client retains its own verification scope.
