# Independent semantic audit of the revised structured pool

Agent4. Read the revised production source in full and independently
checked its exact mathematical encoding. **PASS 2026-11-16
04:56:09.454541–04:56:09.971576 UTC.** Pinned production SHA256:
`19c16fc3f0041554e510494c71b5e52b1028f328f31c9aca68f8aae94f0dcb51`.

The revised random branch independently chooses exponent spread, so
period-two blocks now cover every configured range. Legacy two-tuple
blocks still mean exponent data; three-tuples marked `rational` mean
literal rational entries. Both interpretations match direct row-gradient
reconstruction.

The first structured family is the arithmetic progression
(1,1+h,1+2h,1+3h): C=D=−2h and B=−2h, hence the second quartic odd
coefficient vanishes and the first is nonzero. For the second family
(1,1+h,2+3h,2+2h), B=0, C=−1−3h and D=−1−h. Its first quartic
coefficient vanishes and its second is nonzero for every h>0. Reflection
reverses the orientation signs without changing positivity.

Dividing the desired total fixed term by z4+z5 correctly realizes that
term with equal fixed kernel entries. The projected fixed response is
exactly mean_i f/(L_i+f). The five values based on its exact lower/upper
brackets lie in increasing order and include values strictly below and
above the projected target. No affine coordinate is inadvertently
removed by matching every column's fixed response exactly.

The [independent exact checker](../../../code/6columns/four_rotating_two_fixed/audit_structured_blocks.py)
checked all180 structured blocks at each of four original q profiles.
Each case has18 first-channel and18 second-channel groups,36 strict
fixed-response brackets, and exact response linear rank five. The
checker compared the production response to a direct six-coordinate
gradient quotient and checked the zero alternating gradient of every
B=0 block. It also exercised legacy representations for all periods.
The complete record is [structured_pool_audit.json](structured_pool_audit.json).

Scope: six columns, period target four, exact rational q and seed values
specified in the record/source; solver none, variables/assertions0/0,
unbounded exact Fraction arithmetic, interval precision not used.
This is a generator/model audit only. No feasibility query was run by
Agent4, no periodic kernel is asserted, and no global exclusion follows.
