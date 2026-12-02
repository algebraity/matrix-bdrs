# Global convergence of positive three-block complementary lifts

Agent2, 2026-11-17 UTC. Complete mathematical proof BEFORE specialized
implementation or use. This lifts the fully reviewed actual all-pair
theorem for K_a=J-aI to arbitrary finite positive matrices with three
nonempty row and column blocks. It proves genuine rank-three families,
including3xn andmx3, with the SAME original matrix, auxiliary and
individual target marginals. It does not settle arbitrary positive
rank-three matrices, arbitrary3xn/mx3 data or asymmetric circulants.
No numerical, solver, interval, control or compiler execution is used.

## 1. Literal positive data and the precise theorem

Let I,J be finite sets with surjections

    pi:I->{0,1,2}, tau:J->{0,1,2}.

Their three row and column fibers are nonempty. Fix 0<=a<1 and
write k_uv=1-a if u=v and k_uv=1 otherwise, S=3-a>0. Choose
positive numbers d_i,e_j and the ORIGINAL matrix

    H_ij=d_i*k_(pi(i),tau(j))*e_j>0.                    (1)

Let r_i,c_j be positive ORIGINAL target marginals with common total
C>0, subject exactly to the six block-mass conditions

    sum_(pi(i)=u) r_i=C/3,
    sum_(tau(j)=v) c_j=C/3, for every u,v.             (2)

No equality of individual masses within a block is required. The
ordinary column response for these data is

    S_H(z)_j=c_j/[sum_i H_ij*r_i/(Hz)_i], z>0.

For ANY positive cumulative pair Q0,Q1 use the SAME recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_H(z_n), n>=1.        (3)

We prove that every such actual pair history converges projectively
to the positive profile

    p_j=3*c_j/(C*e_j).                               (4)

For the canonical ORIGINAL seeds Q0=1/v,Q1=ones, with EVERY
positive original auxiliary v, the whole actual matrix iteration
starting from H converges to

    Mstar_ij=3*r_i*c_j*k_(pi(i),tau(j))/(C*S).          (5)

These are positive row and column factors of the SAME H, explicitly

    left_i=r_i/(d_i*S), right_j=3*c_j/(C*e_j).         (6)

Both original margins are r,c at their unnormalized total C.
No supplied scalar history, local basin, work budget, convergence
premise or original-current profile restriction is used.

The only dynamical input is the established eight-section actual
[symmetric complementary theorem](../../3x3/symmetric_complement_convergence/PROOF.md),
SHA52b6b36b8a8f8ab72dfac0c9177b77d6b9488b5161022d61d916d5b66908dbdd.
It proves all-positive-pair convergence for the literal k and BOTH
uniform group targets C/3. No formal theorem is claimed by citing its
analytic proof; its separate source/formal gates remain separate.

## 2. Exact group sum and the ordinary response on EVERY positive input

For any positive individual column vector z define its group sum

    G(z)_v=sum_(tau(j)=v) e_j*z_j=:Z_v>0.

Positivity uses the nonempty column fibers. The original row
denominators factor EXACTLY as

    (Hz)_i=d_i*sum_v k_(pi(i),v)*Z_v
           =d_i*(kZ)_(pi(i)).                         (7)

Each kZ is positive. On summing the literal column denominator
and using the ROW block mass in(2), one obtains

    sum_i H_ij*r_i/(Hz)_i
       =e_j*D_(tau(j))(Z),
    D_v(Z)=sum_u k_uv*(C/3)/(kZ)_u>0.                 (8)

Consequently the actual original response is

    S_H(z)_j=c_j/[e_j*D_(tau(j))(Z)].                 (9)

Its group sum uses the COLUMN block mass in(2):

    G(S_H(z))_v=(C/3)/D_v(Z)=S_k(Z)_v.              (10)

Here S_k is precisely the ordinary response of k with row and
column targets C/3. Those common positive factors cancel, so it
is the SAME raw-target-ones response in the cited theorem.

Thus G composed with S_H equals S_k composed with G on EVERY
positive input. The row and column gauges d,e have been accounted
for by literal cancellation; neither original H nor its targets
have been replaced by an unrelated model.

## 3. The produced shape and the honest TWO-output prefix

Define the positive linear lift of a group profile U by

    L(U)_j=p_j*U_(tau(j)), p as in(4).

The column block masses give

    G(L(U))_v=sum_(tau(j)=v) [3c_j/C]*U_v=U_v.        (11)

Equations(9)--(10) show the stronger exact output identity

    S_H(z)=L(S_k(G(z))).                            (12)

In particular every produced individual vector has its forced
within-block shape:

    Q_n=L(U_n), U_n=G(Q_n), for n>=2.               (13)

Neither Q0 nor Q1 is assumed to have that shape. The arbitrary
initial auxiliary and the canonical Q1=ones generally do not
have it. Two ordinary outputs are needed before BOTH members
of a cumulative pair have form(13).

For positive group vectors U,V, the extrapolation identities are
EXACT, coordinatewise:

    L(U)^2/L(V)=L(U^2/V),
    G(L(U)^2/L(V))=U^2/V.                           (14)

The first uses p_j^2/p_j=p_j; the second uses(11). This proves
commutation only on the produced-shape image. No equality
G(Q^2/R)=G(Q)^2/G(R) is asserted for arbitrary individual Q,R.

For n>=3, both Q_n and Q_(n-1) are produced. Combining
(3),(10),(13)--(14) now gives the actual group recurrence

    U_(n+1)=S_k(U_n^2/U_(n-1)), n>=3.               (15)

The shifted group seeds are the actual positive U2,U3. They
need satisfy no further condition because the cited theorem
covers EVERY positive cumulative starting pair.

## 4. Actual whole-profile convergence from the group theorem

Apply the symmetric complementary theorem to V0=U2,V1=U3 and
V_m=U_(m+2). Equation(15) is exactly its recurrence. Therefore

    U_n,v/U_n,0 ->1 for every v.                     (16)

The finite two-output prefix is removed only after this actual
recurrence has been derived. For n>=2, (13),(16) give

    Q_n/U_n,0=L(U_n/U_n,0) ->L(ones)=p.              (17)

The displayed division is by a positive common scalar, not a
claim that raw U_n,0 itself converges. For any fixed original
individual anchor j0, equivalently

    Q_n,j/Q_n,j0 ->p_j/p_j0.                        (18)

This proves all-positive-pair projective convergence for H.
Also p is the literal fixed profile: G(p)=ones, (k*ones)_u=S,
D_v(ones)=C/3, so(9) gives S_H(p)=p. No stationary direction
was inserted as an extra premise in proving(16).

The same normalization handles actual extrapolated inputs.
Using(13)--(14) and dividing z_n by U_n,0^2/U_(n-1),0 gives

    z_n/[U_n,0^2/U_(n-1),0]
       =L[(U_n/U_n,0)^2/(U_(n-1)/U_(n-1),0)] ->p.   (19)

This supplies the SAME bare-input direction, rather than a
separate diagonal or transposed limit.

## 5. Complete the SAME original matrix and both individual margins

Take the ORIGINAL input matrix H in(1), the prescribed unnormalized
r,c and any original positive auxiliary v. Its deterministic raw
cumulative pair is Q0=1/v,Q1=ones. In particular the first actual
bare input is z1=v. The exact cumulative/output identity gives
the nth original matrix output, n>=1, as

    X_n=M_H(z_n),
    M_H(z)_ij=[r_i/(Hz)_i]*H_ij*S_H(z)_j.             (20)

This is the existing literal R3 cumulative identity in
[ProjectiveReduction](../../../lean/general/projective_reduction/ProjectiveReduction.lean).
Its seed is (H diag(Q1),Q1/Q0)=(H,v) for the canonical pair here;
its extrapolation at zero-based index n-1 is exactly z_n. Its
positivity and recurrence hypotheses are (1)--(3), so its application
does not assume a new dynamical statement. In one ordinary output
the input diagonal z cancels against c_j/[z_j*columnDen_j], as also
seen directly in(20). All denominators are positive. No change of
the original matrix is used to obtain an arbitrary pair.

Substitute(7)--(9) into the actual output to obtain

    M_H(z)_ij
       =r_i*c_j*k_(pi(i),tau(j)) /
          [(kG(z))_(pi(i))*D_(tau(j))(G(z))].         (21)

This is continuous and invariant under a positive common scale of
G(z). By(19), its group direction tends to ones. At that group
profile, k*ones=S*ones and D_v=C/3. Formula(21) therefore yields
the full original matrix limit(5), with factors(6).

For completeness its margins are evaluated, without renormalizing
the original data. For u=pi(i),

    sum_j Mstar_ij
       =[3r_i/(C*S)]*sum_v k_uv*sum_(tau(j)=v)c_j
       =[r_i/S]*sum_v k_uv=r_i.

The analogous column calculation, using the ROW block masses,
gives sum_i Mstar_ij=c_j. Thus BOTH individual original margins,
not just their block totals, are recovered. All factors in(6)
are strictly positive. No literal auxiliary-scalar convergence
is needed for(17)--(21).

## 6. Rank three, small-shape scope and explicit limitations

Let R_iu and T_jv be the row/column block indicator matrices.
The factorization H=diag(d)*R*k*T^T*diag(e) gives rank H<=3.
If a>0, choose one original index i_u from each row block and
one j_v from each column block. Their selected3x3 minor is

    diag(d_(i_u))*k*diag(e_(j_v)).

Its determinant is positive because

    det k=(3-a)*a^2>0

(direct expansion, or eigenvalues3-a,-a,-a), and all selected
gauges are positive. Hence rank H=3 for EVERY 0<a<1. At a=0
the kernel has rank one and the all-pair argument still applies.

Taking |I|=3 or |J|=3 gives actual positive full-row-rank3xn or
full-column-rankmx3 families, for arbitrary other dimension>=3.
The singleton side must have its individual masses C/3. On the
other side the positive masses may be arbitrary within each
block subject to its total C/3. If both original marginals are
uniform, condition(2) means that all three row block cardinalities
are equal and all three column block cardinalities are equal.
Thus the uniform3xn subfamily here requires3 to divide n, and
the uniformmx3 subfamily requires3 to divide m. No assertion about
all uniform sizes or all rank-three matrices is hidden in the lift.

The block structure is a genuine restriction on the ORIGINAL H;
for a3x3 singleton lift it reduces to positive gauges and permutations
of the symmetric complementary family. It does not imply convergence
for a general circulant with three distinct coefficients. A future
openness consequence or perturbation beyond this exact structure
must be derived separately from the actual all-pairs conclusion;
no such radius or new formal theorem is claimed here.

All mathematical steps use the SAME unnormalized targets and actual
prefix. Independent full mathematical/semantic reviews are required
before using this result. No source in any frozen proof, formal or
production package, README or runtime input was changed.
