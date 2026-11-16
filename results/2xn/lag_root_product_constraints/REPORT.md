# Five new all-marginal product constraints for two-row six-cycles

The complete analytic proof was frozen **2026-11-16T16:49:45.765453UTC**, before exact calibration passed **16:50:49.386900–16:50:49.415577UTC**. Full independent [Agent2](AGENT2_AUDIT.md), [Agent3](AGENT3_AUDIT.md) and [Agent4](AGENT4_AUDIT.md) proof/checker/source reviews and exact replays pass. A specialized Lean binding remains separate. [Proof](../../../proofs/2xn/lag_root_product_constraints/PROOF.md), [checker](../../../code/2xn/lag_root_product_constraints/check.py), [exact receipt](exact_check.json), [source manifest](SOURCE_MANIFEST.json).

Every nonconstant physical two-row six-word can be oriented with `0<a<=f<b<s_star<e<c<=d`. In that orientation it must satisfy

    b*f<a*e, b*d<c*e, a*c<d*f, a*c<e^2, b^2<d*f.

These are strict inequalities for every finite positive column measure and every positive row-mass ratio. The endpoint repetitions a=f and c=d are retained. In the common-state gauge a=1 they become `bf<e`, `bd<ce`, `c<df`, `c<e²` and `b²<df`.

For each current state x, let Q(x)>0 be the unique solution of F(x,Q)=Q in the lag variable. Current-state monotonicity makes Q increasing. Strict lag antitonicity and strict increase of yF(x,y) place Q(x) between the next state and the geometric mean of previous and next states. Applying those bounds to ordered phase pairs gives the first three cuts; comparison with the common physical fixed point gives the last two. No hyperbolic approximation, numerical square root or solver answer is used.

The exact checker calibrates36 rational positive lag roots and checks72 lag-monotonicity identities,108 strict geometric-root brackets and72 ordered-current root-polynomial signs. Two excluded words pass the three older opposite-product guards; one further word passes the new necessary cuts. None is asserted to be a physical periodic orbit. Unbounded exact Fractions supply every arithmetic sign; solver variables/assertions and interval precision are inapplicable.

The strict-violation word `(1,3,10,18,11/2,2)` is excluded at every positive row ratio and every finite column count, with an open neighborhood also excluded. The equality word `(1,3,10,18,6,2)` is excluded as well. This does not exhaust the remaining six-word cone, other periods or aperiodic behavior. Existing live queries are unchanged; a strengthened query requires its own source/input audit and any solver verdict needs independent certification.
