# Finite rational route for the Bernoulli interface

Agent3, 2026-11-16 UTC. Complete implementation route before new code.
The original three-section proof is unchanged. This intermediate asserts
no scalar or matrix convergence and supplies no energy dissipation.

Use the frozen moment0/1/2 and exact scalarMap_fraction. Define
P_j=k_jx/(1+k_jx), p=sum c_jP_j, v=sum c_jP_j^2-p^2 and
mu=v/[p(1-p)], with c_j>0,sum c_j=1,k_j>0,x>0. Termwise finite
sum algebra proves p=x(B+xC), sum c_jP_j^2=x^2C and
A+2xB+x^2C=1. Since both P_j and1-P_j are positive,0<p<1.
The frozen weighted variance identity gives v>=0. Its strict version,
combined with injectivity of k↦kx/(1+kx), gives v>0 exactly when
some pair of column ratios differs. The constant case follows by
factoring the constant P out of the normalized sums. Finally
p(1-p)-v=xB>0 proves0<=mu<1 without division by v or x-y.
Thus v=0 and mu=0 are each equivalent to all column ratios equal.

For positive y, let d=x(1-p)+py>0 and q=py/d∈(0,1).
The exact next state z=rho(A+yB)/(B+yC)>0 obeys
rho*x/(z+rho*x)=x(B+yC)/H with
H=A+(x+y)B+xyC>0. The unit-mass identity gives d=xH.
The finite rational expansion gives
x(B+yC)/H=p+v(y-x)/d.
Also q-p=p(1-p)(y-x)/d, so this is exactly
rho*x/(z+rho*x)=(1-mu)p+mu*q.
All cancelled denominators are explicitly positive, including at
zero variance, equal states and repeated column ratios.

Put a=rho/(1+rho). Subtracting the last identity from p gives
a(z-x)/(z+rho*x)+(p-a)
 =mu*p(1-p)(x-y)/[x(1-p)+py].
This is the exact rational momentum balance. If the logarithmic
velocity slope is later used, define
psi_b(v)=log(1-b+b exp(-v))+b v for0<b<1.
Its derivative is b(1-b)(1-exp(-v))/(1-b+b exp(-v)); its positive
arguments and standard derivative rule are explicit. Substituting
positive x,y,z with exp(-(logz-logx))=x/z and
exp(-(logx-logy))=y/x yields the nonlinear logarithmic momentum
identity in the analytic proof. Such an identity is not an inequality
or a proof of stability.
