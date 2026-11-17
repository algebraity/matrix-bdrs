# Why the scalar inverse-map potential does not automatically extend to three columns

Agent4, 2026-11-16 UTC. Exact analytic guard for the
[general entropic work formulation](ENTROPIC_COLUMN_WORK.md).
It is not an energy-increase example or a failure of convergence.
No numerical experiment is used.

## 1. The exact integrability condition in the fixed plane

Use the fixed Euclidean mean-zero log-column plane E and the
same potentials H,Psi. On the open actual output range, put

    x=grad Psi(p), g(x)=grad H(p).

The actual recurrence is x_next-2x+x_prev=-g(x_next).
Differentiating gives

    Dg(x)=Hess H(p)*[Hess Psi(p)]^-1.            (1)

Both factors are positive definite. This gives positive real
eigenvalues, but does not make the product symmetric. The
product in (1) is symmetric if and only if Hess H and Hess Psi
commute. Symmetry is necessary for a smooth Euclidean scalar
potential whose gradient is g. It is automatic in one dimension;
it is an additional condition on the two-dimensional column plane.
No claim about another fixed metric or a state-dependent metric
is made by this Euclidean integrability test.

## 2. One strictly positive physical model with a nonzero commutator

Take exactly

    K=(1/10)*[[6,3,1],
              [2,5,3],
              [1,1,8]],
    r=c=(1/3,1/3,1/3).

All entries are positive, each row sums to one, and det K=9/50.
At the positive bare column input 1 (log input zero), the actual
intermediate column marginal is

    p=(3/10,3/10,2/5).

Use the FIXED orthonormal basis of E

    e1=(1,-1,0)/sqrt(2), e2=(1,1,-2)/sqrt(6).

Direct finite row-probability covariances give, in this basis,

    A=F''(0)=(1/100)*[[27,-sqrt(3)],[-sqrt(3),23]],
    C_p=diag(3/10,9/25),
    Hess H(p)=diag(10/3,25/9).

For clarity the unnormalized cross term is
(1,-1,0)^T A (1,1,-2)=-3/50, and the two diagonal
terms before dividing by the squared basis lengths are 27/50
and 69/50. These reproduce every displayed entry. Also
det A=309/5000>0, so exactly

    A^-1=(50/309)*[[23,sqrt(3)],[sqrt(3),27]],
    Hess Psi(p)=A^-1-Hess H(p).

Its off-diagonal entry is 50sqrt(3)/309, whereas the two
diagonal entries of Hess H differ by 5/9. Thus the off-diagonal
entry of their commutator is

    (10/3-25/9)*(50sqrt(3)/309)
                         =250sqrt(3)/2781!=0.  (2)

The positive definiteness of Hess Psi also follows from the
fully proved physical covariance gap. Equations (1),(2)
therefore prove that Dg is nonsymmetric at this actual output.

## 3. Actual domain and the remaining work, without an overclaim

With original auxiliary start v_initial=1, the deterministic
cumulative seeds are Q0=Q1=1. The next actual column vector is

    Q2=S_K(1)=c/p=(10/9,10/9,5/6).

Its normalized log direction is x=P log(c/p)=grad Psi(p).
Thus the noncommutator occurs at an ACTUAL positive first output,
not outside the output chart or at an independently prescribed
reference point. It is not a claim about a later invariant pair
image or a Jacobian eigenvalue exceeding one.

The conclusion is only that the scalar construction
V'=T_inverse-id cannot be lifted to a Euclidean gradient potential
on the general three-column plane without another argument.
Positive local eigenvalues and two reversible metrics do not
supply that missing argument. A fixed adapted metric, a genuinely
variable-metric energy, or the exact conditional-KL work budget
remains possible. No unrestricted convergence or nonconvergence,
new restricted family, solver condition, simulation or README
statement is asserted.
