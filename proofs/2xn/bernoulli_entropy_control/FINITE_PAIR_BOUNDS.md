# Division-free finite-pair consequences of the elasticity bound

Agent2, 2026-11-16 UTC. Complete analytic corollary before use;
specialized Lean binding remains pending. This applies to the actual
two-row diagonal T, equivalently its positive finite Stieltjes class.
It is not a condition for arbitrary ordinary-rank-two matrices.

At positive x put D_x=T'(x) and B_x=T(x)-x*D_x. The complete
[diagonal proof](../stieltjes_diagonal_structure/PROOF.md) gives
T(x)>0, D_x>=0 and B_x>0. If x>=y>0, then

\[
\boxed{\quad D_xB_y\le D_yB_x,\qquad
y^2D_yB_x\le x^2D_xB_y.\quad}
\tag{1}
\]

For nonconstant ratios the
[elasticity proof](PROOF.md#3-a-bound-on-the-changing-damping-coefficient)
gives mu(log x)=x*D_x/T(x) in (0,1), with
odds(mu(log x))=x*D_x/B_x. Its integrated bound says

\[
\frac yx\le\frac{xD_x/B_x}{yD_y/B_y}\le\frac xy.
\]

Multiplication by the positive denominators and cancellation of
positive x,y yields exactly (1). Equal knots are included. When
the ratios are constant, both derivatives vanish and (1) holds
with equality without forming their quotient.

There is also a direct derivative check. Since B'=-x*T'',

\[
\left(\frac{T'}B\right)'=\frac{T T''}{B^2}\le0.
\]

The lower elasticity-derivative bound gives
2*T'*B+x*T*T''>=0. Hence

\[
\left(\frac{x^2T'}B\right)'
=\frac{x(2T'B+xTT'')}{B^2}\ge0.
\]

Monotonicity yields (1) again. Thus no positive lower bound on
T' and no distinct-knot premise is needed in the cleared result.

If a finite query already represents U_x=T(x) and D_x=T'(x),
substitution B_x=U_x-x*D_x makes both inequalities polynomial
and uses no logarithm or square root. They are redundant necessary
conditions on that Stieltjes family and may help propagation; no
solver effect is asserted. No production source or running query
was modified. They exclude no new family beyond the existing
positive Stieltjes representation and supply no global convergence
or period exclusion theorem.
