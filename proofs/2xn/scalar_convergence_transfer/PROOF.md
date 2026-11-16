# Conditional transfer of a two-row scalar convergence theorem

Agent3, 2026-11-16 UTC. Complete derivation before implementation.
This is a conditional wrapper, not universal two-row convergence.
The scalar convergence premise remains explicit and unresolved.

Let K be ANY positive two-row matrix, let r,c be positive equal-total
marginals, and let the original multiplier v be ANY positive vector.
Set k_j=K_0j/K_1j, d_j=K_1j and rho=r_0/r_1. The frozen exact
original-start reduction gives positive Q_n,x_n, the exact original
seed seed(K,Q)=(K,v), the exact cumulative Sinkhorn recurrence and

Q_(n+2),j=s_n P(x_n)_j, s_n>0,
P(x)_j=c_j/[d_j(1+k_jx)],
x_(n+2)=F(x_(n+1),x_n).

Assume, explicitly, that every such positive scalar recurrence for
these k,c,rho converges to SOME strictly positive s. Apply that premise
to this actual x. Every denominator in P is positive at s. Elementary
continuity gives P(x_n)→P(s), hence normalize(P(x_n)) tends to the
positive vector u=normalize(P(s)). The positive common factors s_n
cancel exactly, so normalize(Q_(n+2)) has the same limit u. Removing
the finite shift gives normalize(Q_n)→u.

The frozen R1_original theorem now identifies u as a genuine Sinkhorn
fixed direction using the explicit equal-total hypothesis, and proves
convergence of the actual original matrix sequence from seed(K,Q),
including both prescribed marginals. With a_i=r_i/(Ku)_i and b_j=u_j,
its limit is diag(a)Kdiag(b), and all factors are positive.
The seed equality returns precisely the requested original input K
and arbitrary original multiplier v. No initial image/normalization
or reachability premise is added.

The implication applies at any nonempty finite number of columns,
including a single column and repeated/proportional column directions.
It needs no rank, period or common phase gauge. It does not prove its
scalar premise, give an energy, infer convergence from local stability,
or silently transpose the existing two-column theorem. A later genuine
scalar theorem can instantiate this wrapper without another actual-start
argument.

A common nonzero scaling of every column mass leaves the scalar map
unchanged: both finite numerator and denominator acquire that factor,
which cancels exactly. Thus a future probability-normalized scalar
proof may normalize c by its positive total without changing the
recurrence. This identity also remains a component, not that proof.
