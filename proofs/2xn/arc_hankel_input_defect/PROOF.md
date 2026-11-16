# The same positive Hankel determinant gives local arc-input damping

Coordinator, 2026-11-16 UTC. Complete before-use geometric connection
between the known column-arc coordinate, the physical Stieltjes
Schwarzian and the new conditional-moment lag derivative. The coordinate
is not new and is not assumed to contract the diagonal globally. This
proves a local third-order identity at every positive current state;
a finite-step or full-excursion convergence inequality is still missing.

## 1. One finite physical model and its already known arc

Normalize the positive finite column masses c to sum one; common
scaling leaves the actual map unchanged. Fix positive k_j and rho, with
at least two distinct ratio values. For x>0 define

    A(x)=sum c_j/(1+k_j x)^2,
    B(x)=sum c_j k_j/(1+k_j x)^2,
    C(x)=sum c_j k_j^2/(1+k_j x)^2,
    Q(x)=sum c_j k_j/(1+k_j x),
    G(x)=C(x)-Q(x)^2=A(x)C(x)-B(x)^2>0,
    F(x,y)=rho[A(x)+y B(x)]/[B(x)+y C(x)],
    T(x)=F(x,x)=rho[1-x Q(x)]/Q(x).

The identity for G uses A+2xB+x^2C=1 and Q=B+xC; positivity is
the finite weighted variance of u_j=k_j/(1+k_j x). In particular
T'(x)=rho G(x)/Q(x)^2>0 and Q'(x)=-C(x).

Use the PREVIOUSLY studied increasing column-arc coordinate h with

    h'(x)=sqrt G(x).

It is smooth and strictly increasing. Its image J=h((0,infinity))
is an open interval, and h has a smooth inverse on J. Additive constants
in h are irrelevant. In log row coordinates t=log x, its derivative
is sqrt Var_c(k_j exp(t)/(1+k_j exp(t))). This is the same old arc,
not the refuted static-potential energy built from that arc.

Let

    D(q)=h(T(h_inverse(q))),
    P(q,r)=h(F(h_inverse(q),h_inverse(r)))  on J^2.

D is increasing. No bound D'<=1 is asserted; an earlier exact
[arc-diagonal obstruction](../arc_diagonal_obstruction/PROOF.md)
shows that bound is false at some positive actual states. The reflected
input 2q-r must lie in J before D(2q-r) can even be used.

## 2. Exact matching of the first three lag jets

Fix x>0 and q=h(x). Differentiating the literal fractional-linear lag
map, using B+xC=Q, gives

    F_y(x,x)=-T'(x),
    F_yy(x,x)=2 T'(x) C(x)/Q(x).                  (1)

Meanwhile logarithmic differentiation of T'=rho G/Q^2 yields

    T''/T'=G'/G+2C/Q,
    h''/h'=G'/(2G).

Consequently

    F_yy(x,x)=T''(x)-2T'(x)h''(x)/h'(x).         (2)

The ordinary first/second chain rules and the inverse derivative of h
now prove, all at r=q,

    P(q,q)=D(q), P_r(q,q)=-D'(q),
    P_rr(q,q)=D''(q).                            (3)

For the second identity in(3), the terms involving h''(T) match
because F_y^2=T'^2. The remaining difference is exactly
h'(T)/h'(x)^2 times [F_yy-T''+2T'h''/h'], which vanishes by(2).
Thus (3) matches the value, first and second derivatives of D(2q-r).
It does not follow that the two maps agree for finite lag differences.

## 3. A complete Schwarzian calculation of the cubic defect

For any smooth scalar map f with f' nonzero, write

    S f=f'''/f'-(3/2)(f''/f')^2.

Three ordinary chain rules give

    (f o g)'=f'(g)g',
    (f o g)''=f''(g)g'^2+f'(g)g'',
    (f o g)'''=f'''(g)g'^3+3f''(g)g'g''+f'(g)g'''.

Substituting these expressions and cancelling the cross terms proves

    S(f o g)=(S f)(g)g'^2+S g.

Applying this to h o h_inverse gives
S(h_inverse)(h(x))=-S h(x)/h'(x)^2. The map y->F(x,y) is
fractional-linear with nonzero derivative, so its Schwarzian is zero.
The composition identity therefore gives at r=q

    S_r P(q,r)=[S h(T(x))*T'(x)^2-S h(x)]/G(x),
    S D(q)=[S h(T(x))*T'(x)^2+S T(x)-S h(x)]/G(x).

The affine reflection r->2q-r leaves the Schwarzian value unchanged.
By (3), the first derivatives of P(q,r) and D(2q-r) agree and are
-D'(q), and their second derivatives agree. Their squared second/first
ratios cancel in the Schwarzian difference. Rearranging gives exactly

    P_rrr(q,q)+D'''(q)=D'(q)*S T(x)/G(x).         (4)

Every expression is defined: G,T',h',D' are strictly positive on the
stated positive domain. No sign of S h itself is needed.

## 4. Identify the SAME Hankel determinant in both physical routes

Let m_l=sum_j c_j u_j^l, u_j=k_j/(1+k_j x), so m0=1 and
G=m2-m1^2. Differentiation of Q gives the exact identities

    T'=rho(m2-m1^2)/m1^2,
    T''=2rho(m2^2-m1*m3)/m1^3,
    T'''=6rho(m1^2*m4-2m1*m2*m3+m2^3)/m1^4.

Substitution in the definition of the Schwarzian, and expansion of
its three-by-three determinant, gives

    S T(x)=6 H(x)/G(x)^2,
    H(x)=det[[1,m1,m2],[m1,m2,m3],[m2,m3,m4]].     (5)

The full algebra/finite Gram derivation is also in the accepted
[Stieltjes proof](../stieltjes_diagonal_structure/PROOF.md).
A finite Gram expansion gives

    H=sum_(i<j<l)c_i c_j c_l
                   [(u_j-u_i)(u_l-u_i)(u_l-u_j)]^2.

Thus H>=0, and H>0 exactly when at least three physical ratios
are distinct. Importantly this is the SAME determinant as the
conditional-moment lag transport on the diagonal. Indeed put

    N_rs=sum_j c_j*k_j^(r+s)/(1+k_j x)^4, r,s=0,1,2,
    M=[[1,2x,x^2],[0,1,x],[0,0,1]].

For each physical ratio k, exactly

    [1,u,u^2]^T=(1+kx)^(-2) M [1,k,k^2]^T.

Hence the moment Gram matrix of 1,u,u^2 is M N M^T. Since det M=1,

    H(x)=det N.                                  (6)

Equation(6) is the actual H_y(x,x) from the
[physical conditional derivative](../conditional_kappa_sign/DETERMINANT_DERIVATIVE.md).
It is not a positive determinant chosen from another model.

## 5. A precise local damping inequality, with its domain guard

Set v=q-r. Taylor's formula in the lag, (3)-(5) yield

    P(q,q-v)-D(q+v)
      =-D'(q)*H(x)/G(x)^3 * v^3+o(v^3).          (7)

If at least three physical ratios differ, the displayed coefficient
is strictly positive. For every fixed x there is therefore delta>0
such that both q-v and q+v lie in J and, for 0<v<delta,

    D(q)<P(q,q-v)<D(q+v),                         (8)

while for -delta<v<0,

    D(q+v)<P(q,q-v)<D(q).                         (9)

The comparison with D(q) is exact from strict lag antitonicity of F
and monotonicity of h. The other strict comparison follows from the
sign of the cubic remainder. This proves local damping of reflected
arc input on BOTH velocity orientations at every positive current,
not merely at the balanced fixed point.

For exactly two ratio classes H=0 and the cubic term in(7) vanishes;
no strict cubic damping is asserted. The known exact two-column
coordinate correspondence is consistent with that cancellation.
For one ratio class G=0 and this arc inverse is not defined; the
actual F is constant and convergence is already immediate.

## 6. The unresolved finite-step convergence question

The favorable cubic term and the OUTPUT lag transport are driven by
the same positive three-point Gram determinant. This gives a concrete
way to investigate their interaction with curvature of a pulled-back
implicit potential, rather than treating those terms as independent.
It proves no such global compensation.

The radius in(8)-(9) depends on the fixed physical model and current;
no uniform all-velocity comparison, entire absorbing-strip comparison,
control of D'>1, convex global implicit potential, safe extension past
J, finite signed-work budget or full-excursion decrease follows here.
INPUT comparison with D(2q-r) is different from the OUTPUT forcing
2sigma(t)-sigma(u) in the already studied energy. Replacing one by the
other would discard a curvature term. No period bound, further period
exclusion, global two-row theorem, solver condition or README change
is asserted. Exact implementation checks and specialized Lean remain
separate gates.
