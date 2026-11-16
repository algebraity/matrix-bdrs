# The pair guards and known six-word order leave an abstract word

Agent2, 2026-11-16 UTC. Exact finite control, not a matrix cycle.
The original universal proof and main checker are unchanged.

The positive abstract word

    (a,b,c,d,e,f)=(1,3,10,18,6,2)

satisfies `a=1<=f<b<e<c<=d` and the strict opposite-product
condition `b*d*f^2=216<600=a*e*c^2`. For every one of the 30
ordered distinct phase pairs, substitute its current/previous states
into the [likelihood-order guard](PROOF.md). Whenever that guard
holds, the prescribed next states have the required weak order;
when its quadratic is nonzero they have the required strict order.
All six entries are distinct, so no output-equality case is hidden.

The complete [exact checker](../../../code/2xn/likelihood_ratio_order/check_word.py)
records all coefficients and next states. Thus those state-only
necessary conditions together do not exclude all abstract six-words.
No fixed-point value, positive column measure, Stieltjes map, actual
matrix or valid periodic BDRS trajectory is constructed here. A
future feasibility search can use this word as a control; passing
these tests must not be reported as a periodic orbit. No solver,
numerical worker or production assertion was used or modified.
