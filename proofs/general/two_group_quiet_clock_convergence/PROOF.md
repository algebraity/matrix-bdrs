# Quiet within-group clock blocks and actual conditional information

Root, 2026-11-17 UTC. Complete finite actual-history proof BEFORE use.
This extends the closed four-row rank-three quiet-null argument to
ANY rank and ANY fixed partition of the original rows into at most
two groups. Only clock increments are required to vanish; clock limits
are not supplied as a premise. A within-group information estimate
connects the criterion to the actual next-weight conditional reserve.
Independent full mathematical/history gates are PENDING. No new solver,
CAS, numerical, coefficient-evaluation or compiler program is used.

## 1. Same original history and the fixed partition defect

Let K>0 be finite with positive equal-total targets. Normalize them
to probabilities r,c; the ordinary map S_K is unchanged. Keep ANY
positive cumulative seeds Q0,Q1 and the SAME history

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n),
    D_K,j(z)=sum_i r_i Kij/(K_i dot z), S_K(z)=c/D_K(z).

Fix a partition P of the ORIGINAL rows into one or two nonempty
groups G and an anchor l_G in each. Define the finite vector

    ell_P(z)=(log[(K_i dot z)/(K_lG dot z)])_(G,i in G\{l_G}),
    delta_P(z,w)=||ell_P(w)-ell_P(z)||_2,
    delta_P,n=delta_P(z_n,z_(n+1)).                         (1)

Empty coordinate lists have zero norm. Every coordinate of ell_P
is bounded at ALL positive inputs by the corresponding minimum and
maximum of log(Kij/K_lG,j). The defect is continuous, bounded and
unchanged by positive rescaling of either input. The partition is
fixed throughout a tested block; it is not reselected at each step.

We prove model-only finite H>=1 and eta>0 such that any actual
H-step block after n>=3 with all delta_P<=eta forces whole original
convergence. In particular delta_P,n->0, or zero subsequential
Cesaro average of delta_P,n^2, suffices. These conditions are NOT
asserted automatic. One column updates directly to the prescribed
row vector, so assume at least two columns below.

## 2. Exact zero on an entire forward orbit gives fixed compression

Suppose delta_P,n=0 for every n on a tail. Then, for each G,
d_i=(K_i dot z_n)/(K_lG dot z_n)>0 is CONSTANT throughout that
tail. Put R_G=sum_(i in G)r_i and form ONE fixed positive row

    L_G=sum_(i in G)(r_i/d_i)K_i.                          (2)

At every visited input let e_G(n)=K_lG dot z_n. Then

    L_G dot z_n=R_G e_G(n),
    R_G L_Gj/(L_G dot z_n)
           =sum_(i in G)r_i Kij/(K_i dot z_n).             (3)

Thus S_L(z_n)=S_K(z_n) at EVERY actual tail input, for the fixed
kernel L with row targets R_G and ORIGINAL column target c.
Induction from the unchanged adjacent cumulative pair preserves
the WHOLE raw tail. There are at most two positive rows in L.

Any positive tail pair q0,q1 has a valid original realization for
L: input L*diag(q1), auxiliary q1/q0. The complete all-positive
two-row theorem then gives a strictly positive balanced matrix
limit. Entry ratios in any positive row recover a common positive
column-direction limit of q_n. The one-row case is direct.

That same direction is an ORIGINAL K fixed direction: adjacent
Q limits give the same bare-input direction, and continuity yields
S_K(qstar)=lambda*qstar. Euler's identity
sum_j qstar_j D_K,j(qstar)=sum_i r_i=sum_j c_j=1 gives lambda=1.
No equality of the two ordinary maps away from this orbit is used.

The two-row dependency is the closed analytic/formal theorem at
proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md
and results/2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md.
This compression is also available for any positive pair used as
a limiting orbit; it does not require an earlier produced prefix.

## 3. Derive the original compact absorber and open local basin

Fix a column anchor h. For EVERY positive input,

    (c_j/c_h)min_i(Kih/Kij)<=S_K,j/S_K,h
                    <=(c_j/c_h)max_i(Kih/Kij).             (4)

The denominator ratio is a positive weighted average of Kih/Kij.
Let A be this closed positive anchored box and D=A times A. Every
actual anchored pair X_n=(Q_n/Q_nh,Q_(n-1)/Q_(n-1),h) lies in D
after n>=3, when BOTH profiles are produced ordinary outputs.
The continuous positive pair map is

    T(x,y)=(normalize_h S_K(x^2/y),x).

The state defect delta_P(X)=delta_P(z(X),z(TX)), z(X)=x^2/y,
is continuous and equals the actual defect in(1).

For completeness, the positive fixed pair and its true open basin
are derived for EVERY positive K, with no rank premise. On a fixed
centered logarithmic column subspace consider

    V(t)=sum_i r_i log(sum_j Kij exp(t_j))-sum_j c_j t_j.

Its Hessian is the positive sum of strictly positive posterior
variances on nonconstant tests. Also V>=log(min K)+min(c)*osc(t).
It is therefore strictly convex and coercive on that subspace.
Its unique minimum has actual marginal c, hence gives the unique
positive projective original fixed column qstar. Put Ystar=(qstar,
qstar) in anchored coordinates.

At this fixed column, let pi_i be the positive row posteriors and
Pstar=diag(1/c)sum_i r_i pi_i pi_i^T. This is stochastic,
c-reversible and PSD, with all nonconstant eigenvalues lambda in
[0,1): diag(c)-sum_i r_i pi_i pi_i^T is strictly positive on
nonconstant tests. In anchored LOG coordinates the pair derivative
has modal blocks [[2lambda,-lambda],[1,0]]. Its spectral radius is
sqrt(lambda)<1 for lambda>0 and zero for the nilpotent zero mode.
An equivalent norm makes its operator norm less than one (use
sum_k q^(-k)||J^k v|| with spectral radius<q<1). Derivative continuity
and the segment bound give a small invariant open ball U about
Ystar on which T contracts. Every pair entering U converges.
Smooth conversion to positive anchored coordinates keeps U open.

## 4. Vanishing increments, without supplied ratio limits

If delta_P,n->0, the actual compact omega-limit set Omega is
nonempty, closed and forward invariant by finite-iterate continuity.
The continuous defect is zero at EVERY point of Omega. For any
X in Omega, its whole forward orbit therefore has exact zero
partition defect. Lift its two positive profiles by the raw S_K
recurrence; homogeneity gives precisely the same normalized orbit.
Section2 compresses that orbit with ONE fixed L and sends it to
the SAME original Ystar, whose uniqueness was derived in Section3.

All iterates lie in closed Omega, so Ystar belongs to Omega. The
actual history has a subsequence entering open U, and its WHOLE
future then converges. This proves the vanishing-increment claim
without first assuming the within-group ratios have limits. Once
convergence is proved, of course their limits follow.

## 5. Finite quiet blocks and persistent excitation of every partition

If no model-only H,eta worked, for each integer k choose a genuine
nonconvergent actual block of length k with all delta_P<=1/k.
No pair in that block, including endpoints, can be in U. Its start
lies in compact D minus U. Pass to a convergent subsequence of
starts. For every FIXED finite j, continuity of T^j gives an iterate
in D minus U with zero defect, once k>j. The resulting entire
positive forward orbit has exact zero defect, so Section2 sends
it to Ystar and hence into U at finite time, a contradiction.
This proves existence of some H,eta>0, without an effective value.

Every remaining nonconvergent actual history has delta_P>eta at
least once in EVERY H consecutive defect indices after n>=3.
Disjoint blocks give

    liminf_N (1/N)sum_(n=3)^(N+2)delta_P,n^2>=eta^2/H>0.    (5)

Zero subsequential average, or finite total squared defect, thus
suffices for convergence. This is not just a periodic-orbit test.

For three rows use the three partitions pair+singleton. For four
rows use all SEVEN two-group partitions: four triple+singleton and
three disjoint-pair partitions. Each has the criterion above at
ANY ordinary rank. There are finitely many, so the maximum H and
minimum eta work simultaneously. In a remaining failure, EVERY
H-block excites EACH partition somewhere. The exciting times may
DIFFER across partitions; simultaneous excitation is not claimed.
A quiet block may choose any one partition, kept fixed inside it.

## 6. Actual within-group information controls the clock defect

For a positive bare input z put a_i=r_i/(K_i dot z),
p_j=z_j(K^T a)_j, and A_i^j=a_iKij/(K^T a)_j. The joint
p_j A_i^j=a_iKij z_j has row margin r. For the ORIGINAL group G,

    theta_G^j=sum_(i in G)A_i^j,
    A_G,i^j=A_i^j/theta_G^j,
    p_G,j=p_j theta_G^j, sum_j p_G,j=R_G.                 (6)

Within each group the actual ratios satisfy fixed bounds

    m_i<=(a_i/a_lG)<=M_i,
    m_i=(r_i/r_lG)/max_j(Kij/K_lG,j),
    M_i=(r_i/r_lG)/min_j(Kij/K_lG,j).

These include m_lG=M_lG=1. Every within-group posterior is at least

    kappa_G=min_(i in G,j) m_i Kij/[sum_(k in G)M_k Kkj]>0. (7)

The SAME floor holds along the logarithmic segment between ANY
two actual row states a(z),a(w), because their anchored ratios
remain in these intervals under geometric interpolation.

Let v_i=log[a_i(w)/a_lG(w)]-log[a_i(z)/a_lG(z)], so v_lG=0.
Along that segment the softmax Hessian obeys

    Var_(A_G^j)(v)>=A_G,lG^j sum_(i!=lG)A_G,i^j v_i^2
                                  >=kappa_G^2 sum_i v_i^2.

Integrating this convex Hessian with weight1-t proves pointwise,
for EVERY column j, the oriented inequality

    KL(A_G^j(w)||A_G^j(z))
          >=(kappa_G^2/2)||ell_G(w)-ell_G(z)||_2^2.        (8)

The reversed orientation has the same lower bound. No comparison
of the two divergences or replacement of their weights is assumed.

Define ONE actual next-weight within-group information quantity

    I_P(z,w)=sum_G sum_j p_G,j(w)
                           KL(A_G^j(w)||A_G^j(z)).         (9)

The actual mass identity(6), not a target-column substitution,
and(8) give I_P(z,w)>=b_P delta_P(z,w)^2, where
b_P=min_(G with at least2 rows) R_G kappa_G^2/2>0.
When every group is a singleton, delta is zero and convergence
already follows from the closed at-most-two-row theorem.

The conditional chain rule gives EXACTLY

    sum_j p_j(w)KL(A^j(w)||A^j(z))
      =sum_j p_j(w)KL(theta^j(w)||theta^j(z))+I_P(z,w).    (10)

Thus I_P is a PART of the SAME next-weight actual conditional
information, not a new independent reserve. For actual consecutive
inputs the two sides retain their literal time orientation. Any
remaining failure has liminf average I_P>=b_P eta^2/H>0 for EACH
partition in Section5. A zero subsequential average of just the
within-group piece for ONE fixed partition forces whole convergence.
For a four-row pair+pair split the two pieces in(9) are binary.

## 7. Original completion, dependencies and unproved global step

Pair convergence gives a positive bare-direction limit. ORIGINAL
continuity and Euler give S_K(qstar)=qstar, and the original matrix
history tends to diag(r_original/(Kqstar))Kdiag(qstar), with positive
factors and BOTH prescribed original margins. Relative to original
input Kdiag(Q1), the column factor is qstar/Q1. The common total
and every original auxiliary are retained; no state is reset.

The compact quiet-block mechanism is the one fully proved in the
closed final246-line four-row rank-three source at
proofs/4xn/vanishing_temporal_null_convergence/PROOF.md. Here its
zero-defect implication is rederived for arbitrary groups and rank,
and(6)-(10) add actual within-group information. The frozen source
is unchanged. This complements, and strengthens the premise of,
the closed230-line asymptotic-limit group theorem.

Nothing above proves the required defect or information averages
vanish for ALL three/four-row histories. Their automatic control,
the forced two-row-group energy supply and the cumulative Whalf
budget remain OPEN. There is no universal five-direction theorem,
heavy-row necessity, new counterexample or specialized Lean claim.
