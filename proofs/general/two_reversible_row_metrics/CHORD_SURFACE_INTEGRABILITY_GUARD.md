# The matching chord force need not be integrable on a physical three-column surface

Agent4, 2026-11-16 UTC. Complete analytic obstruction before any new
implementation. This tests the direct two-dimensional extension of
the [two-row chord-force proof](../../2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md).
It uses the SAME strictly positive physical model and actual output
already audited in [ENTROPIC_CURL_GUARD](ENTROPIC_CURL_GUARD.md).
It is not an energy-increase example or a failure of convergence.

## 1. The exact surface chart and the projected-chord prescription

Take an invertible positive three-by-three K and probability marginals
r,c, with c uniform for the explicit example below. Let

    E={x in R^3:sum_j x_j=0}, Pz=z-(sum_j z_j/3)*1,
    T(x)=P log S_K(exp x),
    S_K(Q)=c/[K^T(r/(KQ))].

The accepted full-column-rank entropic derivation proves that T is
injective and locally a diffeomorphism onto its open actual output
chart. Its inverse is used only on that chart.

For a row factor a, the centered column-log surface is

    Y(a)=P log(K^T a).

Because K is invertible, every positive column vector L has a unique
possibly signed preimage a=(K^T)^-1 L. Thus the extension defined only
by K^T a>0 fills the entire log plane E. On the subset with a>0 this
is a smooth physical surface chart. In particular its ambient
embedding is simply X(Y)=Y. With uniform c its centered weighted
inner product is one third of the Euclidean inner product on E.

Put C=P log c, which is zero in this example. The ordinary row map is

    a_new=r/[K(c/(K^T a))].

It induces exactly the following surface diagonal:

    D(Y)=C-T(C-Y).                                          (1)

Indeed Q=c/(K^T a) has log direction C-Y; its next ordinary column
vector is S_K(Q)=c/(K^T a_new). Taking centered logarithms proves
(1). This remains a well-defined positive-column extension for every
Y in E and does not change the physical K or marginal targets.

The direct analogue of the scalar chord-force prescription would be
the one-form, on the actual output chart,

    Omega_Y[dY]=<X(Dinv(Y))-X(Y), DX_Y[dY]>_c
               =(1/3)*(Dinv(Y)-Y) dot dY.                   (2)

The scalar proof can integrate its force on an interval automatically.
In two dimensions a scalar potential with differential (2) requires
that this one-form be closed. That is an additional mathematical
condition, even locally.

## 2. Identify the force with the SAME actual entropic inverse force

Write x=C-Y and define

    g(x)=Tinv(x)-x.

Equation (1) gives Dinv(Y)=C-Tinv(C-Y), hence

    Dinv(Y)-Y=-g(x),
    Omega=(1/3)*g(x) dot dx.                               (3)

This is a simultaneous sign change of coordinates and force, so it
does not change closedness. It is also exactly the actual inverse
force in ENTROPIC_CURL_GUARD, not a separately chosen reference map.

For completeness, with

    F(z)=sum_i r_i log(sum_j K_ij exp(z_j)),
    p=grad F(z), H(p)=sum_j p_j log(p_j/c_j),
    Psi=Fstar-H,

the accepted entropic identities give

    x=T(z)=grad Psi(p),
    g(x)=grad H(p),
    Dg(x)=Hess H(p)*[Hess Psi(p)]^-1.                       (4)

All derivatives use the fixed Euclidean tangent plane E. Since c is
uniform, replacing that metric by the c metric only multiplies the
one-form by the positive constant one third. A necessary condition
for (2) to be a scalar differential is therefore symmetry of (4).

## 3. A positive physical model with a nonzero exterior derivative

Use exactly

    K=(1/10)*[[6,3,1],[2,5,3],[1,1,8]],
    r=c=(1/3,1/3,1/3).

Every entry is positive, each row sums to one and det K=9/50. At
the bare positive column input exp z=1, the intermediate marginal is

    p=(3/10,3/10,2/5).

Use the FIXED orthonormal basis

    e1=(1,-1,0)/sqrt(2), e2=(1,1,-2)/sqrt(6)

of E. The audited finite covariance calculation gives

    A=F''(0)=(1/100)*[[27,-sqrt(3)],[-sqrt(3),23]],
    Hess H(p)=diag(10/3,25/9),
    Hess Psi(p)=A^-1-Hess H(p)
       =[[40/103,50sqrt(3)/309],
         [50sqrt(3)/309,1475/927]].

Its determinant is 500/927>0, and direct multiplication gives

    [Hess Psi(p)]^-1
       =[[59/20,-3sqrt(3)/10],[-3sqrt(3)/10,18/25]].

Thus the literal derivative of the actual inverse force is

    Dg(x0)=[[59/6,-sqrt(3)],[-5sqrt(3)/6,2]],                (5)
    x0=T(0)=P log(c/p).

In particular

    (Dg)_12-(Dg)_21=-sqrt(3)/6 !=0.

For the one-form in (3), in these coordinates its exterior derivative
has coefficient

    (partial_1 Omega_2-partial_2 Omega_1)=sqrt(3)/18 !=0.    (6)

Hence no C2 scalar potential has differential (2) on ANY neighborhood
of this point. A C1 potential with this smooth differential would
already be C2, so weakening that label does not remove the obstruction.
There is no logarithmic approximation, numerical derivative or
unmatched matrix assertion in (5),(6).

## 4. This is an actual positive neighborhood, not an extension boundary

With the SAME original K and initial auxiliary vector 1, the frozen
exact cumulative-column seeds are Q0=Q1=1. Their next column output is

    Q2=S_K(1)=c/p=(10/9,10/9,5/6).

Thus x0 is an actual positive original output. The corresponding
surface point is Y0=C-x0=P log p. It has the positive physical row
representative a0=r, since K^T r=p.

Even the inverse row input at this point is positive. Explicitly

    a_pre=(7/18,7/18,2/9)>0,
    K^T a_pre=c,
    r/[K(c/(K^T a_pre))]=r/[K1]=r=a0.

Therefore both Y0 and its diagonal inverse have physical positive
row-factor representatives. Positivity and the accepted local inverse
are open conditions, so a sufficiently small neighborhood preserves
these properties. The nonclosedness occurs inside this actual
positive neighborhood. No signed-row physical trajectory is used.

## 5. Precise consequence for the remaining global work problem

The new scalar chord-force proof uses a totally ordered tangent
covariance kernel and a one-dimensional force integral. Its direct
surface force (2) is NOT automatically an integrable scalar force for
general three-row/three-column data, even for uniform targets and a
strictly positive rank-three three-by-three matrix. Pulling back the
SAME one-form through a smooth coordinate change does not repair its
nonzero exterior derivative. Merely introducing two arc coordinates
therefore cannot reproduce the scalar potential construction here.

This does not exclude a different metric, an added nonconservative
work correction, a path-dependent term with a proved cumulative
budget, or another global Lyapunov function. It does not show that the
actual algorithm diverges or has a nonconstant recurrent orbit. The
true remaining task is still a SAME-trajectory cumulative payment,
not a global conclusion from this local obstruction. No restricted
family theorem, fixed-period test, solver condition, numerical campaign,
implementation result, formal client or README change is claimed.
