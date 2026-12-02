# One column at or above target pays a whole actual phase

For any finite positive kernel and arbitrary positive equal-total
original targets, a whole honest block on which ONE actual column
marginal stays at or above its target has a finite data-only loss
budget. Other force signs, relative-force orders and velocities may
change throughout the block. The full physical conditional loss and
signed logarithmic-mean transport are included.

This is an analytic phase theorem with three independent full
mathematical/history reviews. It does not prove that every history
eventually keeps one column above target or settle general convergence.

## An exact bounded scalar pays the actual entropy

Normalize both original targets by their common total to probabilities
r,c. Keep the SAME actual cumulative profiles Q_n, their raw ratios
R_n=Q_n/Q_(n-1), and intermediate marginals p_n. For a fixed column j,

    zeta_n,j=log R_n,j-sum_k c_k log R_n,k

uses fixed target centering. The literal recurrence gives

    Delta zeta_n,j
       =-log(p_(n+1),j/c_j)-KL(c||p_(n+1)).

Every ordinary output has a fixed data-derived coordinate-spread
bound R>=1. After the honest two-output prefix, zeta lies between
-2log R and2log R. Consequently any finite block e<=n<=T, e>=3,
with p_(n+1),j>=c_j throughout satisfies

    sum_(n=e)^T KL(c||p_(n+1))<=4log R.

The allowance is independent of block duration and the positive
starting pair. It is not a bound on raw mean log velocity, which
need not be bounded. The actual common clock and probability measures
remain unchanged.

## The entire same physical work is paid on the phase

Only after both earlier profiles were produced does the proof derive
a fixed positive floor for the NEXT intermediate marginal, namely
p4 onward. This gives explicit data constants C_g,C_J with

    ||Pi log(p/c)||^2<=C_g*KL(c||p),
    Jeff(c,p)<=C_J*KL(c||p).

The global fixed-target quadratic work identity, without a small
velocity assumption, then pays the same NEXT-weighted physical
conditional divergence. With a derived fixed Lambda>0 and Qmax,

    sum [Jeff_next/2+D_Psi(p_next,p_current)]
       <=Qmax+4Lambda*log R.

Thus internal switches between force cells and changes of raw-force
order do not introduce another unpaid cost while the tracked column
remains above its target. The [complete275-line proof](../../../proofs/general/rank_free_positive_column_phase_work/PROOF.md)
derives the marginal floor, all constants, exact nonnegative slacks
and the honest indices. It uses the rank-free selected-subgradient
potential, without assigning a marginal through an inverse output map.

## The remaining switch charge is linear and explicit

At each state choose a label j_n whose actual marginal is at or above
its target. With the SAME current centered velocity v_n, define

    W_n=v_n,j_(n+1)-v_n,j_n.

This label choice only tracks a scalar function; it does not alter
the physical history. Let T_n be the original signed changing-mass
term, E_n its canonical energy and Qenergy_n the fixed-target
quadratic energy. The proof constructs a bounded correction

    Z_n=zeta_n,j_n,
    F_n=E_n-Qenergy_n-Lambda*Z_n

and exact nonnegative terms b_n,D_n such that

    T_n=Lambda*W_n+Delta F_n-Lambda*b_n-D_n.

The positional potentials cancel from F. Its endpoint range has
width B^2/2+4Lambda*log R, where B is the derived actual velocity
bound. A constant tracked column has W_n=0, proving a duration-free
upper bound on the full signed transport throughout that phase.

When the tracked column changes, W_n is real signed work. Finitely
many possible columns and bounded individual velocities do not bound
its cumulative sum. No sign or loss domination for that sum is
asserted. This is the remaining all-history obligation.

## Eventual-column consequence, original scope and status

If one actual column remains at or above target eventually, the
phase budget gives finite total KL and p_n->c. The rank-free smooth
bare-input chart then gives the fixed column direction q_star>0.
For the SAME original K and original common total C, the matrix limit is

    Mstar_ij=C*r_i*Kij*q_star,j/(K*q_star)_i.

The factors are positive and BOTH original margins are C*r,C*c.
Every original positive auxiliary is covered through its unchanged
canonical cumulative seeds. A singleton column is the immediate
zero-dimensional case.

The eventual-column condition is not proved for arbitrary histories.
In particular any nonconvergent positive m-by-3 history must take
EVERY column below its target arbitrarily late. The proof does not
exclude that behavior or pay its changing-label work. It supplies no
new kernel family, future work budget or unconditional all-start
convergence theorem.

Root, Agent2 and Agent4 each reviewed all five proof sections and the
actual-history binding. The [final mathematical gates](FINAL_MATH_GATES.json),
[author derivation record](AUTHOR_SOURCE_RECORD.json),
[source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[publication source check](AUTHOR_SOURCE_CHECK.json),
[verification note](VERIFICATION.md) and
[frozen manifest](ANALYTIC_SOURCE_MANIFEST.json) preserve the exact
proof, copied receipts and dependencies. Derivation and publication
UTC times are recorded separately.

Specialized Lean verification is pending. No compiler, solver, CAS,
coefficient evaluation, trajectory, numerical radius or interval run
belongs to this result; solver variables/assertions, period and
arithmetic precision are inapplicable. Earlier frozen packets and
README remain unchanged. The unrestricted positive3x3/3xn/mx3 goal
remains active.
