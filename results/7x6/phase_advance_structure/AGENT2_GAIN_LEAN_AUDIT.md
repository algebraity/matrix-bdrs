# Agent2 quantitative literal-auxiliary gain formal audit

**Full semantic/frozen-source PASS, 2026-11-16 UTC.** Agent2 read
EntropyCoordinate, PosteriorBounds7, AuxiliaryGain7 and OriginalGain7
in full, including all actual-step/time-index wrappers. The frozen
manifest23b26ca2300c085eea106e64186af46d952564bbeac3d8e5788d4a7a8db2b1d0
has48 Lean modules/60 files, and all hashes match. Exact timestamps are
in [AGENT2_GAIN_FROZEN_CHECK.json](AGENT2_GAIN_FROZEN_CHECK.json).
Only propext, Classical.choice and Quot.sound are reported. Agent2
started no compiler; independent full compilation is separately tracked.

EntropyCoordinate proves the coordinate KL lower bound with the
correct contribution from all remaining coordinates, even when those
individual entropy terms are negative. Positive equal totals cancel
the summed affine gaps. The rare-coordinate lemma uses h_j*w<=rho,
w>1/2 and rho*2^e<1 to get the strict logarithmic bound; it needs
neither a rank hypothesis nor an assumed nonnegative value of each
original entropy summand. The exact log2>=1/2 comparison is sufficient.

PosteriorBounds7 uses the frozen actual physical K/r and shooting
posteriors, with W indexed as W(t,column,row). Its exact factorization
of the actual column posterior is Wcenter/(D_i*G_j). The already formal
rowD/mix bounds give D<=28/25,G<=31/25, so the kernel-checked
center-majority inequalities imply actual w>1/2 on the entire cube.
The three cells are precisely phase1/row0/column5,
phase3/row2/column1 and phase5/row4/column3. The exact mass bounds have
exponents50,48,53. All finite comparisons use the unchanged proved
dyadic W-rounding and physical mass literals, with kernel evaluation.
The actual identity h_j*w_ij=r_i*p_ij and p_ij<=1 is proved by raw
denominator cancellation, not assumed from center tables.

AuxiliaryGain7 makes the true normalized phase equations imply the
positive anchor gauge equations. The formal periodic KL identity
then gives log product(lambda)=sum phase entropy, with total one.
The three strict entropy gains and three remaining nonnegative gains
give (139log2-3)/6>22log2. Thus product(lambda)>2^22 for every root
in the cube, and the frozen unconditional root theorem discharges the
existence premise. No numerical spectrum, interval oracle or local
basin is imported.

OriginalGain7 explicitly sets the natural profile to phase(n+5 mod6),
so natural x0 is phase5 previous and x1 is phase0 current. Its actual
input is K diag(phase0) and initial auxiliary phase0/phase5. The
prefix product over six natural gauges equals the finite six-phase
product. The update-count-zero case is separately proved from the
exact six-update prefix, so the multiplier formula covers the initial
auxiliary as well as every later actual auxiliary. Every time and
coordinate obeys v_after(n+6)=Lambda*v_after(n), with Lambda>2^22,
and strict coordinate growth follows from original-orbit positivity.

The final existential top combines those statements with the SAME
shooting root's positive actual input/start, fixed probability row
masses/uniformc6, six distinct actual matrix phases, least tail period
six and matrix nonconvergence. There is no root or posterior premise
left. The top does not explicitly add rank6/all-seven row-direction
separation, scalar-integer input data, adjacent-phase coordinate
monotonicity, stable/unstable splitting, actual-M openness, or the
stronger arbitrary-bad-trajectory drift theorem. Those retain their
separate scopes. All old compact7, elementary and scalar source hashes
remain unchanged.

Coordinator independent replay passed12:33:19.965576 UTC, matching
all60 hashes and reporting only standard axioms. It formed the
byte-verified union of44 already freshly rebuilt dependency modules,
checked the four shared objects were identical, then independently
compiled all four new modules in a private cache. ROOT_GAIN_REBUILD.json
records that complete coverage. It is not a new whole48-module
empty-cache canonical run; Agent2 started no compiler.
