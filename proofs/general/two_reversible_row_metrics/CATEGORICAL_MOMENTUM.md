# The actual row momentum is damped by one posterior channel

Agent4, 2026-11-16 UTC. Complete finite-dimensional derivation before
implementation. This gives a finite-velocity common-measure damping law
for the actual row update, followed by an exact accounting of the two
work charges that remain. It is not a new total Lyapunov energy or a
proof that the charges are paid. The intended unresolved application is
the general three-row or three-column problem, not another restricted
family or fixed-period test.

## 1. Same physical posteriors and the literal next direction

Let K,r,c be strictly positive on finite nonempty row and column sets.
Normalize the common marginal total to one; scaling both marginals by
their common total changes no projective row update. For positive current
and previous row factors a,b set

    La_j=sum_i a_i K_ij, v_i=log(a_i/b_i), w_i=exp(-v_i),
    P^j_i=a_i K_ij/La_j,
    p_i=sum_j c_j P^j_i,
    M_ih=sum_j c_j P^j_i P^j_h.

Every P^j and p is a strictly positive probability vector. The matrix
M is symmetric, strictly positive entrywise and positive semidefinite,
with `M*1=p`. It is the posterior second moment of the SAME columns,
not an independently chosen stochastic matrix. The actual row map is

    H(a,b)=r/[K diag(c/La^2) K^T b].

Multiplying its denominator in row i by a_i gives exactly `(M w)_i`.
Thus, with `d_i=log(H_i/a_i)`,

    d=log r-log(M w).                                      (1)

This is the literal row recurrence after the unchanged original finite
prefix. All additions of constants to log representatives below are
projective gauges, not changes of the physical model.

## 2. A reversible channel from the same current posterior Gram

Define a column-stochastic channel and two probability vectors by

    A=M diag(1/p), Z=sum_i p_i w_i,
    pi_i=p_i w_i/Z, q=A pi=M w/Z,
    ell_i=log(p_i/q_i), f_i=log(r_i/p_i).

Then `A p=p` and `A_ih p_h=M_ih=M_hi=A_hi p_i`: the channel is
reversible at its OWN current probability p. Equation (1) becomes

    d=f+ell-(log Z)*1.                                    (2)

The term f is the current diagonal restoring velocity; ell is the
lag reaction. They are tied to the same p,M. No target-stationarity
claim `A r=r` is made. In general the target r differs from p.

For any positive probability p define the gauge-invariant quantity

    K_p(v)=log(sum_i p_i exp(-v_i))+sum_i p_i v_i.

It is nonnegative by Jensen and vanishes exactly on constant vectors.
The definitions above give

    K_p(v)=KL(p||pi), K_p(ell)=KL(p||q).                    (3)

Data processing therefore damps the lag reaction at fixed p. Its exact
loss is conditional information: use the two positive joint laws
`J0_ih=M_ih` and `J1_ih=M_ih*w_h/Z`. Their input marginals are p,pi
and their output marginals are p,q. Splitting their log ratios proves

    K_p(v)-K_p(ell)
      =sum_i p_i KL(J0_(.|i)||J1_(.|i))>=0.               (4)

Here the conditional distributions concern the input index h at fixed
output i. Because every M_ih is positive, equality in (4) forces every
w_h to be the same, hence v is projectively zero. This is a genuine
same-current finite-velocity loss, not a whole-step energy sign.

## 3. A uniform strict information factor from physical contrast

Let Gamma>=1 bound every oriented cross ratio
`K_ij K_lh/(K_ih K_lj)`, and put theta=1/Gamma. For any fixed row i
and columns j,h,

    P^j_i/P^h_i
      =sum_l [a_l K_lj/La_j]
                     *[K_ij K_lh/(K_ih K_lj)].

The bracketed weights sum to one, so this ratio lies in
`[1/Gamma,Gamma]`. Averaging over h with column probabilities c_h
gives `P^j_i>=p_i/Gamma`. Consequently

    M_il>=p_i p_l/Gamma, A_il>=theta*p_i.                 (5)

For Gamma>1 set `B=(A-theta*p*1^T)/(1-theta)`. It is a nonnegative
column-stochastic channel with `B p=p`, and
`q=theta*p+(1-theta)*B pi`. Convexity of minus log gives

    KL(p||q)<=(1-theta) KL(p||B pi)
              <=(1-theta) KL(p||pi).

The last inequality is elementary: for each output i the weights
`B_ih p_h/p_i` sum to one; apply minus-log Jensen to the positive
ratios pi_h/p_h and then sum over i. Zero entries of B have zero
weight; stationarity and p>0 ensure `(B pi)_i>0`.

Combining with (3) yields the uniform actual damping law

    K_p(ell)<=(1-1/Gamma) K_p(v).                          (6)

When Gamma=1 all posterior column vectors coincide, M=pp^T and q=p.
Then ell=0, so (6) holds directly without dividing by `1-theta`.
The physical bound (6) is independent of a,b and the number of columns.

## 4. What is special about two rows

For two rows write p=(p,1-p) and

    alpha=[sum_j c_j P^j_0 P^j_1]/[p(1-p)].

Finite variance gives `0<alpha<=1`, with strict upper inequality when
the column ratios differ. Since there is only one independent
off-diagonal entry, the Gram matrix is necessarily

    M=(1-alpha)diag(p)+alpha*p*p^T,
    A=(1-alpha)I+alpha*p*1^T,
    q=(1-alpha)pi+alpha*p.                                (7)

This is exactly the Bernoulli mixture used in the balanced-row theorem.
For three rows (7) would require every ratio `M_ih/(p_i p_h)` for
i!=h to be the SAME alpha. That is not generally true.

For example take `K=(1/10)[[6,3,1],[2,5,3],[1,1,8]]`, a=1 and
c=(1/3,1/3,1/3). These are the current column-normalized row
posteriors, not the different intermediate column marginal in the
entropic column-work note. Direct fractions give

    p=(13/36,37/108,8/27),
    M_01=17/144, M_02=1/18, M_12=41/486,
    M_01/(p_0 p_1)=459/481,
    M_02/(p_0 p_2)=27/52,
    M_12/(p_1 p_2)=123/148.

The unequal ratios forbid importing a single Bernoulli alpha into this
actual three-row state. They do not refute another matrix-valued work
estimate or convergence of the model.

## 5. The precise target-force and changing-measure charges

For consecutive actual row directions let p'=p(H(a,b)) and use the
actual outgoing projective velocity d. By gauge invariance and (2),
define

    Force=K_p(f+ell)-K_p(ell),
    Transport=K_(p')(d)-K_p(d).

The first charge also has the explicit same-model form
`Force=log(sum_i p_i*q_i/r_i)-KL(p||r)`: substitute
`exp(-f_i)=p_i/r_i` and `exp(-ell_i)=q_i/p_i` in its definition.
These charges have no established sign. The latter is explicitly

    Transport=log[(sum_i p'_i exp(-d_i))/(sum_i p_i exp(-d_i))]
                     +sum_i (p'_i-p_i)d_i.                (8)

Equation (6) proves the exact finite-step inequality

    K_(p')(d)-K_p(v)
      <=-theta*K_p(v)+Force+Transport.                    (9)

It does NOT prove decay of the left side. The physical force and the
changing stationary measure are exactly the missing costs. In
particular r must not be substituted for p in data processing.

One sufficient cumulative statement for an actual compact-tail history
would be, for some finite C and eta>0,

    sum_n (Force_n+Transport_n)
       <=C+(theta-eta)*sum_n K_(p_n)(v_n).                (10)

This is an UNPROVED target. If valid uniformly over finite blocks, (9)
and nonnegativity imply a finite sum of these kinetics. Actual row
outputs lie in the known compact projective box, hence p stays positive
and v stays bounded in a fixed gauge. Continuity and the equality case
of Jensen then give `v_n ->0` projectively. The channel formula gives
`ell_n ->0`; (2) forces `log(r/p_n) ->0` projectively, hence p_n ->r.
Every cluster of the actual column-normalized matrix therefore has both
prescribed marginals. Uniqueness of the positive balanced scaling and
compactness give SAME-original matrix convergence, with the original
total restored. The original row-coordinate finite prefix is additional.

No assertion (10), decreasing total energy, general convergence,
counterexample, formal client, solver cut or numerical experiment is
supplied here. The known higher-shape counterexamples also prevent
assuming a dimension-free payment of (10). The unresolved investigation
is whether the SAME-kernel charges can be controlled in the intended
small-row or small-column families, including aperiodic histories.
