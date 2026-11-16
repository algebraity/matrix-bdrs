# Independent full interval and original-realization audit

Agent2, **2026-11-16 08:28 UTC**. Result: **PASS** after reading all six
sections of the generic proof and both standalone replay sources in
full. This audit concerns the fixed-data normalized-pair root, its
directed interval validation and its explicit original initialization.

The multiplicative residual is F(t)=diag(1/s) Phi^p(diag(s)t)-t,
CURRENT block first and PREVIOUS second, with the last coordinate of
both states fixed to one. The raw checker propagates rational forward
quotient derivatives, scales output rows by 1/s and subtracts identity.
The independent posterior checker composes [[2J,-J],[I,0]] chronologically
and correctly converts log derivatives by returned_i/s_i/t_j. Its
interval last-coordinate normalization can widen the enclosure around
one, but still contains the exact normalized path and cannot create a
false separation.

Both sources check the rational preconditioner nonsingular by exact
Fraction elimination and recompute all enclosures rather than trusting
stored bounds. Their directed rational conversions, positive state cube,
infinity row-sum contraction bound below 1/2 and strict inclusion of
1-CF(1)+(I-CDF)[-rho,rho] give the stated Banach self-map. The segment
integral argument proves the self-map and contraction on the full cube;
nonsingularity makes its unique fixed point a true residual root.
The contraction belongs to the equation solver, not the dynamical map.

All p normalized current phases are enclosed and separated pairwise;
this proves least direction period p. The positive original matrix
K diag(current_root), start=current_root/previous_root and all-time
tail formula agree with the now fully formal generic realization
chain. Distinct next directions force distinct positive matrix phases.
The actual matrix/start may contain the unknown root and are not
claimed rational merely because the fixed kernel and centers are.

Independent 250-digit directed replays passed on the validation packet:

- Raw quotient: **08:27:56.098726–08:27:56.488182 UTC**, in
  [AGENT2_VALIDATION12_QUOTIENT_REPLAY.json](AGENT2_VALIDATION12_QUOTIENT_REPLAY.json).
- Posterior monodromy: **08:27:56.097937–08:27:56.359696 UTC**, in
  [AGENT2_VALIDATION12_POSTERIOR_REPLAY.json](AGENT2_VALIDATION12_POSTERIOR_REPLAY.json).

Both use mpmath 1.4.1, ten state unknowns, radius 10^-20 and all fifteen
six-phase separations. Certificate SHA256:
`6dbedb74f91691e3a97afefca854daabc709b8658b2366a9ad5717048bc8932d`.
Raw checker SHA256:
`7a4f18a5c23231a733214594f2383e917b54506d5ac9469c79f2edfa4417a511`;
posterior checker SHA256:
`23cb8d263fac2934a84527fc334ad6f410fea0c5308a4c7ae1d00b5e3f1cbf57`.

No SMT query, five-column endpoint, six-row endpoint, attraction or
actual-input openness is inferred. This validation uses fixed rational
kernel/marginal centers and a new state root; it is not identified with
either older twelve-row root. Specialized interval-existence and literal
packet Lean binding remain separate from the complete conditional
algebraic realization theorem.
