# Exact distinct-row failures at every larger row count

**Status:** complete analytic construction and exact source checks,
independently audited in full by
[Agent3](AGENT3_AUDIT.md) and [Agent4](AGENT4_AUDIT.md).
Specialized family Lean remains pending.
Agent2 submitted the full proof to Agents3/4 before use on
2026-11-16 UTC. The generic conic perturbation theorem has complete
Agent2 and Agent3 independent analytic audits; this application
has its own source and different-method finite audits.

The fully reviewed source appendices now give **every m>=7 at
uniformc6** and **every m>=8 at uniformc5**, with all row directions
distinct. They retain the exact source contrast; the previous
sources and their conditioning bounds remain unchanged.

- Every m>=7 has a rank6 least-period-six m×6 failure at uniformc6,
  all rows distinct and the compact7 source's exact contrast<2^272.
  The [full seven-row application](../../../proofs/mxn/conic_distinct_row_extensions/SEVEN_ROW_SOURCE.md)
  has complete [Agent3](AGENT3_SEVEN_ROW_AUDIT.md) and
  [Agent4](AGENT4_SEVEN_ROW_AUDIT.md) audits. Source cap1024 gives
  W=R*min(r0,r1)/262144; all five plane-exclusion minors were
  independently checked. This is analytic family closure, separate
  from the fully formal copy theorem.
- Every m>=11 has a rank5 least-period-six m×5 failure at uniformc5,
  all rows distinct and the compact11 source's exact contrast<2^151.
  The [full eleven-row application](../../../proofs/mxn/conic_distinct_row_extensions/ELEVEN_ROW_FIVE_COLUMN_SOURCE.md)
  has complete [Agent3](AGENT3_ELEVEN_ROW_FIVE_COLUMN_AUDIT.md) and
  [Agent4](AGENT4_ELEVEN_ROW_FIVE_COLUMN_AUDIT.md) audits. Source
  cap64 gives W=R*min(r0,r1)/16384; all nine plane-exclusion
  minors were independently checked.

- Every m>=8 has an exact least-period-six positive m×6 failure,
  uniform c6, all rows distinct, rank6 and the compact8 source's
  exact same largest cross-ratio, below 2^204. The full
  [eight-row source application](../../../proofs/mxn/conic_distinct_row_extensions/EIGHT_ROW_SOURCE.md)
  has independent complete [Agent3](AGENT3_EIGHT_ROW_AUDIT.md) and
  [Agent4](AGENT4_EIGHT_ROW_AUDIT.md) audits. Agent3's exact source
  replay passed **10:37:36.338935–10:37:36.564657 UTC**; its full
  proof review passed **10:38:34 UTC**. This is an analytic family,
  separate from the fully formal duplicate-row copying theorem.
- Every m>=9 has an exact least-period-six positive m×6 failure,
  uniform c6, all rows distinct, rank6 and the compact9 source's
  exact same largest cross-ratio, below2^179.
- Every m>=12 has an exact least-period-six positive m×5 failure,
  uniform c5, all rows distinct, rank5 and the compact12×5 source's
  exact same largest cross-ratio, below2^151.
- Positive column copies extend these distinct-row families to
  m>=7,n>=6 and m>=8,n>=5 with suitable positive probability
  marginals, copied column directions allowed.

The physical family is explicit rational data. With source K,r,
radius R=10^-20 and its verified C-bound N_C, let
W=R*min(r0,r1)/(256*N_C). For k>0 added rows, take
t_l=1/(l+2), row_l=(K0+t_lK1)/(1+t_l), retained masses(1-W)r_i,
and each added mass W/k. The source itself is used when k=0.
All new actual roots follow from an explicit uniform contraction
bound11/40 and self-image radius2R/5; no IFT, stable graph or
numerical endpoint search is presumed.

The complete proof, exact original-start binding, row/rank/contrast
arguments and limitations are in
[PROOF.md](../../../proofs/mxn/conic_distinct_row_extensions/PROOF.md).
The generic analytic theorem is
[conic_row_perturbation](../../../proofs/general/conic_row_perturbation/PROOF.md).

The standalone prerequisite checker
[check_prerequisites.py](../../../code/mxn/conic_distinct_row_extensions/check_prerequisites.py)
SHA256 `3e30ab1b7b144c0629cb06e958d5e2e05d9cbae172203b929c60f192401ecc7d`
passed at **10:02:58.243805–10:02:58.515476 UTC** for compact9
and **10:02:58.243011–10:02:58.514063 UTC** for compact12×5.
The full records are
[nine-row prerequisites](../../9x6/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json)
and [twelve-row prerequisites](../../12x5/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json).
They reconstruct physical p/w/A, exact dyadic center/defect,
source full rank, all row pairs, every(0,1,i) plane-exclusion minor,
source contrast/attainer and all scalar bounds, with hash guards.

No search or solver was run; there are no solver variables or
assertions. Parameters are every finite row count as above and
the fixed exact source/extension formulas; each root uses the
source24- or30-control radius10^-20 cube. Arithmetic is unbounded
integers/Fractions, without floating-point or interval libraries.
Actual input/start are root-dependent real objects, not claimed
rational. Uniform rows, actual-matrix openness and global row
minimality are outside the result. The older conditioning2^64
family remains a separate stronger contrast result at larger rows.

The [ten-row five-column application](../../../proofs/mxn/conic_distinct_row_extensions/TEN_ROW_FIVE_COLUMN_SOURCE.md)
has complete [Agent3](AGENT3_TEN_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_TEN_ROW_FIVE_COLUMN_AUDIT.md) reviews. It gives every
m>=10 at uniform c5, all rows distinct, rank five and the exact source
contrast below 2^152. Its source cap256 gives W denominator65536;
the older eleven-row source retains its stronger conditioning bound.

The latest [nine-row five-column application](../../../proofs/mxn/conic_distinct_row_extensions/NINE_ROW_FIVE_COLUMN_SOURCE.md)
has complete [Agent3](AGENT3_NINE_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_NINE_ROW_FIVE_COLUMN_AUDIT.md) reviews, closed at
12:14:50 UTC. It gives **every m>=9 at uniform c5**, all row directions
distinct, rank five and the exact compact9 source contrast below 2^187.
Source cap512 gives W=R*min(r0,r1)/131072. All seven plane-exclusion
minors,36 row pairs and the source calibration/constants passed
independent exact replays. Positive column copies give every m>=9,n>=5
with all rows distinct and suitable probability marginals. These are
analytic families; the concrete source and duplicate-copy Lean theorems
remain separately scoped. Actual M/start depend on a real root.

The latest [eight-row five-column application](../../../proofs/mxn/conic_distinct_row_extensions/EIGHT_ROW_FIVE_COLUMN_SOURCE.md)
has full [Agent3](AGENT3_EIGHT_ROW_FIVE_COLUMN_AUDIT.md) and
[Agent4](AGENT4_EIGHT_ROW_FIVE_COLUMN_AUDIT.md) reviews, closed at
12:57:53 UTC. It gives every m>=8 at uniformc5, rank5, all row
directions distinct and the exact compact8 source contrast below2^370.
Cap4096 gives W=R*min(r0,r1)/1048576. All six plane-exclusion minors,
28 row pairs, exact contrast/attainer and scalar prerequisites passed
independent replays. Positive column copies extend to m>=8,n>=5,
with suitable probability marginals and possible repeated columns.
This analytic all-distinct-row family is separate from the fully
formal point and duplicate-copy tops. Earlier sources with nine, ten
and eleven rows retain their stronger187/152/151 bounds on their
larger ranges.
