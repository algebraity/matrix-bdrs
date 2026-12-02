# The fixed-target quadratic energy can increase on a canonical positive 3x3 history

Coordinator, 2026-11-17 UTC. Complete analytic derivation BEFORE any
specialized implementation, numerical evaluation or use. This concerns
EXACTLY the fixed-target energy

    Q_n=P(u_n)+(1/2)*(u_n-u_(n-1))^T Cc (u_n-u_(n-1)),
    P(u)=Psi(c)+Psi*(u)-c.u, Cc=diag(c)-c c^T,

from the rank-free fixed-target work proof. It is distinct from both
the old row Jensen energy and H(p_n)+D_Psi(p_(n-1),p_n). We exhibit
strict increase after the honest produced prefix of the SAME original
positive matrix iteration. This is not a convergence counterexample.
No numerical coefficient, solver, compiler or orbit experiment is used.

## 1. Exact positive family and canonical original initialization

Let U>=2 be real and put

    delta=U^-8, a=1-delta, S=2+delta,
    K=J-aI=[[delta,1,1],[1,delta,1],[1,1,delta]].

All entries are strictly positive. Its eigenvalues are S,-a,-a,
all nonzero. BOTH ORIGINAL target vectors are (S,S,S), with original
common total C=3S. Thus the SAME original K is already balanced.
We divide joints and targets by C when writing probability information;
this common scaling does not change the actual cumulative-column map.
The probability targets are r=c=(1/3,1/3,1/3).

Define four positive coefficient functions

    A=3+3delta, B=1+delta+delta^2,
    D=4+delta+delta^2, E=3delta.

The actual ordinary-column response to a positive direction (1,1,h)
has third/first ratio

    f(h)=(A+B*h)/(D+E*h).                              (1)

Indeed the first two row denominators are 1+delta+h and the third
is 2+delta*h. The corresponding first and third raw column
denominators are

    D1(h)=(1+delta)/(1+delta+h)+1/(2+delta*h),
    D3(h)=2/(1+delta+h)+delta/(2+delta*h).

The ratio of ordinary outputs is D1/D3, giving(1) by expansion.
The original common target S cancels in this response, without any
change to the original matrix, targets or auxiliary.

Put M=U^2 and choose the ORIGINAL positive auxiliary

    v_initial=(1,1,H), H=(M*D-A)/(B-M*E).              (2)

For U>=2, B-ME>=1-3U^-6>=61/64>0. Its numerator is at least
4U^2-3-3delta>0. Thus H>0, and substituting(2) in(1) gives f(H)=M.
All matrix entries, original targets and auxiliaries are rational
when U is an integer at least two.

The actual canonical cumulative seeds are Q0=1/v_initial,Q1=ones.
Write hk for the bare direction of the kth original matrix step,
and Rk for the third/first ratio of its cumulative output Q_(k+1).
The exact actual recurrence, not an arbitrary invented predecessor,
gives

    h1=H,          R1=M=U^2,
    h2=M^2=U^4,    R2=N=f(h2),
    h3=N^2/M,      R3=L=f(h3),
    h4=L^2/N,      R4=T=f(h4).                       (3)

All these inputs and outputs are positive and their first two
coordinates agree. Common raw scales cancel from(1),(3) and from
the actual probability row projections below.

## 2. Bind the SAME fixed-target potential to the actual joints

For bare direction (1,1,h), put

    Rlow(h)=1+delta+h, Rhigh(h)=2+delta*h,
    Pi(h)=(1/3)*diag(1/Rlow,1/Rlow,1/Rhigh)
                    *K*diag(1,1,h).

This is the SAME physical row-normalized intermediate divided by the
original total C. Its row marginal is r, and let p(h) denote its
column marginal. The conditional probabilities on rows given column j
are, with R_i=Rlow,Rlow,Rhigh and D_j=D1,D1,D3,

    pi_(i|j)(h)=Kij/[R_i(h)*D_j(h)].                   (4)

Every denominator is positive. At the balanced bare direction ones,
Pi^c=K/(3S), p=c, and its row-given-column conditional is Kij/S.

Use the SAME old finite dual potential

    F(x)=(1/3)*sum_i log(sum_j Kij exp(xj)),
    Psi=Fstar-Hc, Hc(p)=KL(p||c),
    P(u)=Psi(c)+Psi*(u)-c.u,

on the fixed mean-zero column plane. For a physical output
u=gradPsi(p(h)), exact Fenchel equality gives

    P(u)=D_Psi(c,p(h)).                               (5)

The accepted conditional-information identity, or its direct finite
KL chain-rule expansion, is

    D_Psi(c,p(h))
      =(1/3)*sum_j sum_i (Kij/S)
                   *log[(Kij/S)/pi_(i|j)(h)].        (6)

Here the weights are the FIXED balanced conditional Kij/S, with
fixed column weights c_j=1/3. They are not the current marginal
weights. This orientation is essential.

For clarity, expand(6) directly using(4). The logarithm is
log R_i+log D_j-log S. Every row sum and column sum of K is S,
so the EXACT potential on the actual output of input h is

    P_h=[2log Rlow(h)+log Rhigh(h)
                         +2log D1(h)+log D3(h)]/3
          -log S.                                    (7)

This formula includes the fixed target constant. It is not a new
energy or a force integral. The row joint, conditional divergence
and common target normalization are exactly those in the existing
fixed-target and entropic-column work proofs.

## 3. The actual quadratic kinetic term and honest energy indices

Let xi_k be the centered log of the kth cumulative output Q_(k+1).
Because its first two coordinates agree,

    xi_k=(-log Rk/3,-log Rk/3,2log Rk/3).

At uniform probability target c, Cc=(1/3)I on the mean-zero plane.
For any real d, the squared Euclidean norm of (-d/3,-d/3,2d/3)
is 2d^2/3. Therefore, for k>=2, the EXACT fixed-target energy is

    mathcalQ_k=P_(hk)+(1/9)*[log(Rk/R_(k-1))]^2.       (8)

In the indexing of the rank-free fixed-target proof, the marginal
here named p(hk) is its p_(k+1), xi_k is its u_(k+1), and
mathcalQ_k is its Q_(k+1). Thus mathcalQ4-mathcalQ3 compares
the THIRD and FOURTH literal original matrix outputs, or Q5-Q4
there. Both energies and both velocities use actual earlier outputs.
No inverse-mirror assignment or unproduced-current restriction occurs.

## 4. Exact asymptotics of the four physical steps

All following limits hold as the real parameter U tends to positive
infinity, with delta=U^-8 at every occurrence. Formula(1) gives

    N/U^4 ->1/4,
    h3/U^6 ->1/16,
    L/U^6 ->1/64,
    h4/U^8 ->1/1024.                                 (9)

To check the first, divide f(U^4) by U^4. Its numerator becomes
A/U^4+B ->1 and its denominator D+3delta U^4 ->4.
Next h3=N^2/U^2, and delta*h3->0. Dividing f(h3) by h3
therefore gives limit1/4, proving the third limit and then the fourth.

In particular delta*h4->1/1024. Dividing f(h4) by U^8 now gives
the additional exact constant

    T/U^8 -> (1/1024)/(4+3/1024)=1/4099.              (10)

There is no appeal to numerical estimates or to continuity of KL
at a zero joint entry in(9),(10). They are finite rational limits.

For h3, the respective positive asymptotic orders of
Rlow,Rhigh,D1,D3 are U^6,1,1,U^-6. Their rescaled limits are
strictly positive by(9) and the formulas in Section1. Thus(7) gives

    P_(h3)/log U ->(12-6)/3=2.                       (11)

For h4 those orders are U^8,1,1,U^-8. In detail,
Rhigh->2+1/1024, D1->1/(2+1/1024), and
h4*D3->2+(1/1024)/(2+1/1024)>0. Hence

    P_(h4)/log U ->(16-8)/3=8/3,
    [P_(h4)-P_(h3)]/log U ->2/3.                    (12)

These logarithmic-order statements use only the elementary fact
that Z(U)/U^b->z>0 implies log Z(U)/log U->b. All actual
arguments of every logarithm are positive. Also S->2, so its
fixed-target log constant divided by log U tends to zero.

## 5. Strict positive increase of the precise quadratic energy

Put d3=log(L/N) and d4=log(T/L), the two ACTUAL output velocities
appearing in(8). Equations(9),(10) imply

    d3-2log U ->-log16,
    d4-2log U ->log(64/4099),
    d4-d3 ->log(1024/4099),
    (d4+d3)/log U ->4.

It is important to factor the difference of squares, since each
individual kinetic term is of order (log U)^2. The above limits give

    (d4^2-d3^2)/log U ->4log(1024/4099).

Combining this with(8),(12) proves the EXACT normalized difference

    [mathcalQ4-mathcalQ3]/log U
       -> kappa=2/3-(4/9)*log(4099/1024)>0.           (13)

The last strict inequality needs no numerical logarithm. The positive
exponential series at3/2 gives

    exp(3/2)>1+3/2+9/8+9/16=67/16
             =4288/1024>4099/1024.

Since exp is strictly increasing, log(4099/1024)<3/2, proving
kappa>0. Consequently mathcalQ4-mathcalQ3 tends to positive infinity.
In particular it is strictly positive for EVERY sufficiently large
integer U, with the exact rational original matrix, targets and
auxiliary in Section1. No particular finite U has been evaluated.

## 6. Precise scope for the convergence program

This is an actual post-prefix failure of pointwise decrease of the
SAME fixed-target quadratic energy. It is not merely a pair of
unrelated physical marginals or a static loop of the positional force.
The original input, auxiliary, prescribed targets and true recurrence
are retained throughout all four steps.

Every fixed member of this family nevertheless converges by the
completed complementary-family theorem for0<a<1. The parameter U
changes the model and its initialization; an unbounded increase
along that family is not an infinite increasing-energy orbit of one
fixed model. This result does not contradict eventual slow-step
descent, the invariant energy terminal, or convergence.

Nor does it refute an accumulated or average-work estimate. The
quadratic identity Q_(n+1)-Q_n=W_n-loss_n still allows compensation
by later steps. General positive3x3/3xn/mx3 convergence, and payment
for that actual whole-history work, remain open. No formal Lean
certificate, SAT/UNSAT result or matrix-nonconvergence example is
claimed here.
