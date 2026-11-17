# A common row-priority order on every strict physical limiting cell

Agent2, 2026-11-16 UTC. Full general proof before any specialization.
Use the same positive exponential data and limiting map as the
[biased physical limit](PROOF.md). This is a structural statement
about actual finite posterior channels and their strict limiting
selectors. It is not a new orbit, query, global rank-three convergence
proof or certification of a solver verdict.

## 1. The actual two posterior channels at one fixed input

For positive K,r and a positive column input Q, define

    pi_ij=K_ij*Q_j/(KQ)_i,
    nu_j=sum_i r_i*pi_ij,
    alpha_ij=r_i*pi_ij/nu_j.

Each pi_i is a positive probability over columns, and each alpha_.j
is a positive probability over rows. Put

    P_jh=sum_i alpha_ij*pi_ih,
    T_ik=sum_j pi_ij*alpha_kj.                         (1)

P is the exact log derivative of the ordinary physical COLUMN map,
as already proved in the linked note. T is its companion row channel
at the SAME input. It is not asserted to be the derivative of the
actual inertial row recurrence or a separately transposed algorithm.

Both channels are stochastic. For T, detailed balance is EXACTLY

    r_i*T_ik=r_i*r_k*sum_j pi_ij*pi_kj/nu_j=r_k*T_ki. (2)

In particular r is stationary. Its symmetric weighted quadratic form
is nonnegative, since for every real row vector v,

    sum_ik r_i*v_i*T_ik*v_k
       =sum_j (sum_i r_i*v_i*pi_ij)^2/nu_j>=0.        (3)

These finite statements hold at every positive input, without any
strict branch or full-rank hypothesis. They are the same-current
posterior channel structure, not a new full-trajectory metric.

## 2. A uniform finite-L suppression in the direction of smaller bias

For the exponential row masses in the linked note,

    r_L,i/r_L,k=exp(L*(rho_i-rho_k)).

Since a stochastic entry is at most one, (2) immediately gives the
input-independent bound

    T_L,ik=(r_L,k/r_L,i)*T_L,ki
           <=exp(L*(rho_k-rho_i)).                    (4)

Thus whenever rho_k<rho_i the transition from i to k vanishes
uniformly as L tends to infinity, for arbitrary choices of the
positive column input, even if those inputs depend on L. This
uniformity follows from detailed balance and does not require a
lower posterior or denominator bound. No claim is made about
transitions between equal-bias rows from (4) alone.

## 3. Exact strict-selector ascent of the fixed row biases

At one strict limiting input z, let H(i) be the unique maximizing
column of row i and O(j) the unique minimizing row for column j:

    M_i=max_h(a_ih+z_h),
    b_ij=M_i-a_ij-rho_i,
    Dinf_j=gamma_j+min_i b_ij.

The strict C1 note proves that the channels in (1) tend respectively
to the deterministic copying maps

    C(j)=H(O(j)),
    R(i)=O(H(i)).                                     (5)

Here R is the limiting row channel; it must not be confused with a
return map or a marginal normalizer. Its nontrivial edges obey a
COMMON, input-independent order:

    R(i)!=i => rho_(R(i))>rho_i.                       (6)

To prove this, put j=H(i) and k=O(j). Since j is row i's maximizer,

    b_ij=z_j-rho_i.

For any row k, M_k>=a_kj+z_j, so b_kj>=z_j-rho_k.
If k!=i, unique outer minimization gives b_kj<b_ij. Consequently

    z_j-rho_k<=b_kj<b_ij=z_j-rho_i,

which is (6). If the outer selected-row gap is at least eta>0, the
same calculation gives the stronger quantitative conclusion

    R(i)!=i => rho_(R(i))-rho_i>=eta.                 (7)

This proof does not need inner gap sizes, only the actual attained
inner winner and the strict outer choice. It also explains the
uniform finite-L statement (4). Sorting row indices by their fixed
biases puts every such deterministic row channel in the same upper
triangular order, with no transitions between distinct equal-bias
rows. Its diagonal entries are zero or one. This is stronger than
ordering a single column-copy graph by its input-dependent delta list.

## 4. Rank floor and the restriction on a flat stage

Let L be the nonempty set of rows attaining max rho. Equation (6)
forces R(i)=i for every i in L. Therefore their inner winners H(i)
are pairwise distinct: if H(i)=H(k), the single outer choice at that
column could not equal both distinct rows i,k. Each such column is
a fixed vertex of the column map C, because

    C(H(i))=H(O(H(i)))=H(i).

Let s be the number of leading rows. The full deterministic column
matrix P has at least s independent coordinate rows: its row H(i)
is e_(H(i)) for each leading i, and these indices are distinct.
Thus rank P>=s. For the quotient by common constants its induced matrix B
has rank

    rank B=rank P-1>=s-1.                             (8)

For completeness, P fixes the constant vector 1, so span(1) is a
one-dimensional invariant subspace contained in image P. The image
of the induced map is image P/span(1); its dimension is rank P-1.
This proves (8) in any fixed anchor, independently of coordinates.

Thus a strict quotient-zero stage requires s=1. A strict cell is
impossible altogether when s exceeds the number of columns. Neither
conclusion requires a cyclic orbit or assumes literal periodic
scalars. In the normalized unit-gap witness, every nonself row edge
also raises rho by at least one, by (7).

## 5. A square equal-leading-row specialization for entire strict histories

Now specialize the proved general lemma to equal row and column
counts m=n and rho_i=0 for all rows. Every row is leading, so H is a
bijection between rows and columns and O is its inverse on a strict
cell. If j=H(i), then M_i=a_ij+z_j and O(j)=i. The actual full limiting
map on EVERY strict cell is therefore

    Dinf_j(z)=gamma_j+M_i-a_ij=z_j+gamma_j.             (9)

Consider any finite p-periodic anchored history all of whose nested
branches are strict, with any p>=1. Its recurrence becomes

    q_(t+1)-2*q_t+q_(t-1)=pi(gamma).

Summing over a complete period gives p*pi(gamma)=0, hence pi(gamma)=0.
Its successive velocities are then constant; summing those velocities
over the same period gives zero, so every q_t is identical. Thus this
square, equal-leading-row subclass has NO nonconstant entirely strict
limiting periodic history of any period. This is a single all-period
consequence of (9), not a series of finite exclusions. Tied branches
remain outside this strict statement; such outer ties can persist on
open input regions, so strictness is not an automatic genericity claim.
Finite positive-L recurrence convergence is not inferred from it.

For the proposed three-by-three flat-stage witness, (8) already
requires a unique leading row bias. This only removes its multiple-
leading-row strata. Its permitted unequal-bias strata remain, so it
does not explain or certify the query's unverified scoped UNSAT answer.

## 6. The unresolved full-trajectory link

The fixed order (6) applies to O(z) followed by H(z) at ONE input.
The actual inertial history uses different extrapolated inputs at
successive phases. Identifying a cross-time product with these
same-current channels would omit the change of posterior frame and
would be incorrect. In particular (4)--(8) alone do not prove a
return contraction, cumulative work payment or global convergence.

A possible broader route would pay the cross-time frame change using
the finite positive physical identities while exploiting the common
row-bias order. Such a payment has not been proved here. This note
authorizes no query change, successor period search, witness-checker
run, finite-L counterexample claim or unrestricted rank-three theorem.
