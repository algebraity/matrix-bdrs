# A finite crossing-return certificate for a fixed two-row model

Agent4, 2026-11-16 UTC. Complete analytic certificate theorem before
implementation or use. This addresses the return-cover question after
the human's invariant-set/index suggestions. It does not assert that
any particular model has passed a cover, that all covers terminate,
or that every nonconvergent orbit is periodic. No search is launched.

## 1. Actual map and the two quantitative premises

Fix one positive finite two-row physical model with at least two
distinct ratios. In log coordinates write the actual pair map as

    P(t,u)=(f(t,u),t),
    f(t,u)=log F(exp t,exp u).

Its fixed point is (t_star,t_star). Let

    I=[L,U]=[log(rho/k_max),log(rho/k_min)], D=I².

The physical quotient gives P(D) contained in D and P²(R²) contained
in the interior of D. These are exact actual-map statements.

Assume a certified delta>0 such that every state in the CLOSED square

    Q={ (t,u): |t-t_star|<=delta, |u-t_star|<=delta }

has an orbit converging to the fixed point. Q need not be forward
invariant: reaching it is sufficient to invoke its local convergence
certificate. We may restrict the target to Q intersected with D.
Choose mu_bar<1 bounding the actual diagonal derivative on I, and set

    W=U-L, h=(1-mu_bar)*delta,
    N=ceil(W/h), B=2N+6, R=2B+2.                 (1)

The [full excursion theorem](../one_sided_orbit_convergence/UNIFORM_EXCURSION_BOUND.md)
proves that an absorbed orbit SEGMENT avoiding Q cannot remain on
one strict side of t_star for more than B scalar states. Its proof
counts the outward velocity loss, at most one flat maximum and
the inward state loss. It applies before any nonconvergence is
assumed; the conditional local square and the fixed physical model
are the essential premises.

## 2. A compact crossing set and a bounded first event

Define the compact set

    C=D intersect { (t-t_star)*(u-t_star)<=0 }
        intersect { max(|t-t_star|,|u-t_star|)>=delta }.       (2)

Closed inequalities deliberately include axis visits and boundary
points of the known basin. In particular C intersect Q is permitted;
points in that overlap are terminal because they are already in Q.
The fixed point itself is excluded from C by delta>0; every point
of C is at sup-norm distance at least delta from it. A covering
cell may overlap Q, but its branch obligation below is restricted
to actual crossing states outside Q.
For states of D outside Q, membership in C is exactly the opposite-
sign-or-axis condition. Strict positive/negative crossing sets alone
would not give the needed compact cover.

For every z in D outside Q there is a first event in Q or C within
R steps, counting step zero if z already belongs to C. For z in C
outside Q there is a first POSITIVE event time

    tau(z)=min{ k>=1: P^k(z) belongs to Q or C }<=R.           (3)

To prove this bound, suppose steps1 through R avoid both sets. Every
one of these states is outside Q, so avoiding C means its two
coordinates are on the same STRICT side. Consecutive pair states
share one coordinate, hence all their current scalar coordinates
remain on the same strict side. This makes a one-sided avoiding
segment of at least R scalar states, contradicting B<R. If the
initial current is exactly t_star, the next pair has an axis
coordinate; unless it is in Q it lies in C, so that case cannot
evade the argument. The same reasoning proves the initial-event
claim for z not in C. No transversality of an axis crossing is used.

This is a finite bound on event times, not a claim that a crossing
state has only one real coordinate. C is still a two-dimensional
pair-state set; the fractional position of a discrete step crossing
does not produce a one-dimensional Poincare map without another
theorem.

## 3. Finite cells, an outer return graph and its exact obligation

Let C_i, i in a finite set V, be compact cells in D that cover C.
They can overlap, intersect Q, or include points outside C. Let E
be a directed graph on V. Its certification obligation is this
universal condition, for EVERY i and z in C_i intersect C outside Q:

    with tau(z) as in(3), either P^tau(z)(z) is in Q,
    or there exists j with E(i,j) and
            P^tau(z)(z) in C_j intersect C outside Q.        (4)

The definition of tau gives avoidance of Q and C before that time.
The bound(3) makes only finitely many branch lengths1,...,R relevant.
Condition(4) is an OUTER approximation of the actual first-return
relation. Extra edges are allowed; omitting a possible avoiding
branch is not. An interval overlap with Q is not proof that the
whole branch enters Q. A center's return time is not the return
time of every point of a cell.

A convenient finite certificate is a natural-number rank r_i with

    E(i,j) implies r_j<r_i.                       (5)

Equivalently the finite outside-basin graph is acyclic and a
topological order supplies such ranks. The cells and branch
inclusions in(4), not just the acyclic adjacency matrix, are part
of the certificate. An empty crossing cover is allowed only when
C itself is empty.

## 4. Acyclic outer return graph implies convergence of every start

Assume(4)-(5). Every positive scalar history converges to the
fixed point. Indeed after two iterations its pair lies in D. If
it reaches Q, its certified local convergence applies. Otherwise
Section2 gives a crossing event in at most R further steps.

Choose a cell containing that event. If no subsequent event reaches
Q, condition(4) produces a directed path through return cells,
with at least one strict rank decrease at every return. A natural
number cannot decrease indefinitely. More explicitly a graph with
M=|V| vertices and no directed cycle has no directed path of M
edges. If Q has not been reached within M further returns, (4)
would construct M edges and M+1 vertices, forcing repetition and
a directed cycle. This is a finite pigeonhole contradiction; an
infinite-choice or invariant-set theorem is unnecessary.

Each event takes at most R ordinary iterates. Consequently a safe
uniform hitting bound for all planar starts is

    2+(M+1)*R                                    (6)

before reaching Q. The leading two steps are the absorption prefix;
the next R bounds first entry to C or Q. If M=0, Section2 implies
entry to Q directly and the same safe bound applies. Convergence
of the SAME original matrix sequence follows by its already exact
two-row reduction and scalar-to-matrix tail identity. The original
matrix reduction may have its own finite initialization prefix;
(6) is a bound for the scalar pair map, not a claim about that
prefix's original-update index.

This argument excludes every infinite avoiding itinerary, including
a periodic orbit, a finite nontrivial omega set, a Cantor omega
set or any other aperiodic set. It does not deduce that such sets
are equivalent; a single finite graph argument handles all of them.
The area/separation and index lemmas are not needed for this
sufficient convergence criterion.

## 5. Verification route, uncertain branches and remaining global gap

A future checker must verify the fixed physical model, a local
basin square, the absorbing data and horizon, a cover of the CLOSED
crossing set and every branch implication(4). Directed interval
iteration can overapproximate the finitely many times1,...,R.
When a sign, axis visit, basin entry or first-return time is
uncertain, all remaining possibilities must be retained or the
cell subdivided. Branches may be discarded as convergent only
after an actual whole-set/conditional inclusion in the certified
basin has been proved. All quotient denominators must stay positive.

The coordinate t_star, the local square and the horizon need exact
or directed-certified descriptions. A rounded fixed point or a
guessed local radius is not sufficient. One may implement in
positive scalar coordinates and transfer the sets by exp/log;
that conjugacy does not change the logical covering obligation.
Interval uncertainty in the fixed point must be enclosed, not
used to make an unjustified strict sign decision.

After validating the inclusions, the final finite rank/graph descent
can be checked with exact integers and formalized without importing
a general fixed-point index, Conley or Poincare-Bendixson theorem.
No such checker, cover or Lean client has yet been produced here.

If an outer graph has a cycle, the certificate FAILS; this is not
an actual periodic orbit or a failure of convergence. Spurious
cycles can result from overlaps or interval overestimation. Nor
does this proof guarantee that a successful finite cover exists
or can be found practically for every positive model. R can be
enormous when the local basin or restoring margin is small.

Thus the actual structure plus a certified finite return-cover
obligation gives a rigorous fixed-model convergence criterion.
Bounded crossing gaps and absence of separating invariant sets
alone have not been shown here to force a periodic obstruction
or a successful acyclic cover. The universal positive2xn problem
remains open, and no production query or search is changed.
