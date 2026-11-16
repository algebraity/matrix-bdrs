# Agent2 full mechanism proof and independent finite audit

**PASS, 2026-11-16 UTC.** Agent2 read all seven sections of the
generic proof, both complete size applications and the complete
144-line standalone checker. The new criterion and its applications
are analytically sound. Specialized mechanism Lean closure remains
separate from the already formal source-point existence theorems.

The whole-cube determinant enclosure correctly uses exactly n-1
nonanchor factors per term. Full phase span makes T^p=gI for any
fixed positive-ray advance; entrywise T>=0 then supplies a
nonnegative inverse. The direct finite algebra forces one positive
entry per row and column. The weighted-permutation product identity
is correctly cleared, and strict product-interval separation
excludes that permutation throughout the full control cube.

The posterior factor tau=((1+R)/(1-R))^3 bounds both p/p0 and
w/w0. All probabilities remain positive, with rowwise p and
columnwise w normalization. Maxima are distinct interval-certified
maxima, rather than support zeros. At a true phase root the exact
all-time original formula gives X^(t+1)_ij=c_j w_(t,i,j), with the
correct one-step index. Positive diagonal recentering preserves
these probabilities and conjugates advances, preserving entry signs.

Signed advances are correctly retained. For the square six-phase
basis a signed cyclic shift exists. For five columns, all six
five-phase determinants are positive; their alternating cofactor
circuit gives positive advancing gauges with product one. Thus
excluding entrywise nonnegative T does not exclude signed T.

The independent auditor
[independent_audit.py](../../../code/general/phase_advance_structure/independent_audit.py),
SHA256 `05fc3bb0343f421485fb7dad0340c92d6c08e15ba56fc90d98f83a9a8cb03955`,
imports none of the production evaluators, mechanism checker or
exporters. It uses integer row clearing and cycle-count parity for
minors, positive integer cross multiplication for permutation
witnesses, a second comparison after canceling common variable
factors, and raw column-denominator quotients for p/w. It reproduces
every exact stored determinant endpoint, dyadic band, strict
maximizer and row summary.

Serial exact replays:

* Compact7: **11:19:54.709502–.956520 UTC**, certificate6f9016ad.
  One6×6 minor/720 terms, all720 permutations, all504 p/w entries,
  78 strict maxima and seven row summaries matched. Rows0/2/4
  have target bands[-51,-50),[-49,-48),[-54,-53) in powers of two,
  but w>1023/1024 at(phase,row,column)=(1,0,5),(3,2,1),(5,4,3).
  Their updated row-mass errors at updates2/4/6 each exceed1/7.
* Compact12x5: **11:19:55.129674–.575375 UTC**, certificate77fc3ca8.
  All six5×5 minors/720 terms, all120 permutations, all720 p/w
  entries,102 strict maxima and12 row summaries matched. The
  cofactor relation was independently verified in every coordinate,
  its advancing gauges are positive with product one, and every
  posterior of row1 is<=62/1024<1/16 on the whole cube.

See the per-case AGENT2_INDEPENDENT_REPLAY.json records. These
finite calculations apply to the compact9b5a/00013 physical models
only. They neither identify older roots nor predict deletion
success, a minimum row count, a universal period or a new endpoint.
No solver, numerical worker or new compiler was started.
