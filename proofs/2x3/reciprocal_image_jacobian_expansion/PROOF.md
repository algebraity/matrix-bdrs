# First-image local expansion even in the reciprocal-symmetric three-column class

Coordinator, 2026-11-16 UTC. Complete finite analytic statement before
its standalone certification. An exploratory exact rational scan located
the fixture; the proof and checker below establish only the stated local
derivative obstruction. No cycle or divergent matrix is asserted.

## 1. Fixed positive data and an actual original prefix

Take balanced row masses r=(1/2,1/2), and

    k=(1/256,1,256), c=(256,1,256)/513.

The column masses sum to one and are paired symmetrically under k->1/k.
Let K have rows k and1, and use the exact physical transition

    N(x,y)=sum_j c_j(1+k_j*y)/(1+k_j*x)^2,
    D(x,y)=sum_j c_j*k_j(1+k_j*y)/(1+k_j*x)^2,
    F(x,y)=N(x,y)/D(x,y).

Set

    u=1/128, y=1/16, x=F(y,u)=241927193/636163993,
    z=F(x,y).

Every value is positive rational. Direct exact comparison puts all four
states in the physical image interval I=(1/256,256). Thus(x,y) has the
positive predecessor(y,u) inside I times I.

For a scalar v>0 define q_j(v)=c_j/(1+k_j*v). The original positive
input and valid positive auxiliary start are

    M_ij=K_ij*q_j(y), auxiliary_j=q_j(y)/q_j(u).

The [scalar/original realization](../../2xn/scalar_cycle_realization/PROOF.md)
identifies this as the incoming scalar history(y,u). More explicitly,
one literal original row/column update gives

    M_next,0j=c_j*k_j*x/(1+k_j*x),
    M_next,1j=c_j/(1+k_j*x),

with the next auxiliary multiplier proportional to q(x)/q(y).
The following scalar state is z. This is an exact finite-prefix
statement, with no periodicity or convergence inference.

## 2. The literal logarithmic pair derivative

For current-first pair logs let Phi(t,v)=(log F(exp(t),exp(v)),t).
At(log x,log y), direct finite differentiation gives

    D Phi=[[a,-b],[1,0]],
    a=x*(N_x/N-D_x/D), b=y*(D_y/D-N_y/N),

where

    N_x=-2*sum_j c_j*k_j*(1+k_j*y)/(1+k_j*x)^3,
    D_x=-2*sum_j c_j*k_j^2*(1+k_j*y)/(1+k_j*x)^3,
    N_y=sum_j c_j*k_j/(1+k_j*x)^2,
    D_y=sum_j c_j*k_j^2/(1+k_j*x)^2.

These formulas follow from the quotient and exponential chain rules.
All denominators are positive. Exact rational comparison at the fixture
gives

    a>389/200,       9/10<b<13/14.

Thus the determinant b is in(0,1), while

    1+b-a < 1+13/14-389/200 = -23/1400 <0.

The usual pointwise unit-disk Jury condition fails even at a genuine
positive first-image state of this reciprocal-symmetric three-column
physical model.

## 3. A real eigenvalue greater than eleven tenths

The characteristic polynomial is P(lambda)=lambda^2-a*lambda+b.
The exact bounds give

    P(11/10)<121/100-(11/10)*(389/200)+13/14
             =-13/14000<0.

Since the monic polynomial tends to positive infinity to the right,
it has a real root greater than11/10. Also P(0)=b>0 and P(1)<0,
so its other root lies strictly between zero and one. These statements
use exact polynomial signs and the intermediate value theorem, not an
approximate eigensolver or a floating-point estimate.

## 4. Scope

This excludes pointwise first-image Schur stability as an assumed
shortcut even for balanced reciprocal-symmetric2x3 data. It does not
exclude a multistep argument, an eventual invariant restriction or a
different metric. It asserts no periodic orbit, original nonconvergence,
full-state Jacobian eigenvalue or failure of the balanced fixed point's
local attraction.

The [reciprocal-symmetric no-six theorem](../../2xn/reciprocal_symmetric_no_six/PROOF.md)
still applies to this SAME physical class. A transient expanding
log-pair derivative is fully consistent with that period-six exclusion
and with possible global convergence. A standalone checker certifies
the exact rational bounds, all four physical-image comparisons and the
literal original initialization/update. Independent review and a
specialized Lean binding remain separate. No existing source, query,
solver process or proof is changed.
