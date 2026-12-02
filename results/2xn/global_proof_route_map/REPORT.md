# Global two-row proof route map

Navigation only, Agent4, 2026-11-17 UTC. **The complete chord-force
analytic proof now covers ALL strictly positive finite2xn matrices,
all positive equal-total marginals and all positive original starts.**
Its complete specialized Lean/original binding is closed: manifest
26a2170f pins72modules/85files, with20 top theorems and two independent
whole-closure empty-cache rebuilds. The earlier balanced-row theorem
is also fully formal (43modules/54files/16tops).
Every strictly positive finite matrix of ordinary rank at most two
also has a complete formal same-original convergence theorem
(89modules/100files/20tops, two independent empty-cache rebuilds).
The full-rank three-column/three-row problems remain open. Each older
energy obstruction and route-specific unpaid budget below retains its
stated scope; those failures do not refute the new matched chord energy
or actual convergence. No maximum-period argument is used.
The full symmetric family `K=J-aI`, `0<=a<=1`, now has a complete
analytic all-start proof. Its positive-member formal chain (`a<1`,
including `a=0`) is closed: all17 new source bodies,141 frozen files,
21 principal tops and both independent134-module rebuilds pass.
Joint open convergence neighborhoods around these positive bases are
also formally closed: the separate142-module/153-file adapter and both
independent rebuilds cover nearby nonsymmetric matrices, nonuniform
targets and every original start, at equal original target totals.
These results do not settle unrestricted rank three.
[Family scope](../../3x3/symmetric_complement_convergence/REPORT.md),
[final formal gates](../../3x3/symmetric_complement_convergence/ROOT_FINAL_GATES.json),
[nearby nonsymmetric data and targets](../../general/symmetric_complement_neighborhood_convergence/REPORT.md),
[neighborhood final gates](../../general/symmetric_complement_neighborhood_convergence/ROOT_FINAL_GATES.json).

Use ONE physical model throughout. Put theta=rho/(1+rho),
P_j(t)=k_j e^t/(1+k_j e^t), p=sum cP, mu=Var_c(P)/[p(1-p)],
sigma(t)=log T(e^t), T(x)=F(x,x), and

    V0(t)=sum c_j log(1+k_j e^t)-theta*t,
    Vout'(t)=mu(t)[t-sigma(t)], Vout(t_star)=0,
    W_G'(t)=logit(p(t))-log rho, W_G(t_star)=0,
    J(t,u)=log sum c_j(1+k_j e^u)/(1+k_j e^t)
                        -sum c_j log[(1+k_j e^u)/(1+k_j e^t)].

All c are normalized to sum one in these formulas. G(x,y)=(F(x,y),x),
I=[rho/kmax,rho/kmin], and **D1=G(I^2)**. Coordinates individually
in I prove only pair membership in I^2, not in D1. A valid ORIGINAL
first step may start outside the positive pair image. For the arc
rows below, G_arc(x)=Var_c[k_j/(1+k_j x)] is a scalar variance,
distinct from the pair map G.

| Route / precise object | Accepted result and actual counterdomain | Original proof / negative packet |
|---|---|---|
| **Matching projected-CHORD energy, ALL positive2xn / ALL row targets**: `gX(s)=<X(Dinv(s))-X(s),Xprime(s)>_c`, `VX=integral gX`, `EX(q,r)=VX(q)+||X(q)-X(r)||_c^2/2`, on the actual inverse range | Complete analytic and specialized Lean proof of strict loss at every nonfixed pair and SAME-original all-time convergence, including aperiodic histories. TP2 of the actual tangent covariance kernel couples the reflection and diagonal factors and pays inward moves as well as turns/outward/crossings. Both potential and kinetic differ from the old implicit arc energy. All source gates and both independent72-module empty-cache rebuilds pass;20 top theorems use exactly the standard three axioms. | [Global proof](../../../proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md), [current scope/report](../global_arc_reflection/CHORD_GLOBAL_REPORT.md), [formal closure](../global_arc_reflection/CHORD_LEAN_SOURCE_MANIFEST.json), [full source audit](../global_arc_reflection/AGENT4_CHORD_LEAN_AUDIT.md), [final gates](../global_arc_reflection/ROOT_CHORD_FINAL_GATES.json). |
| **The SAME chord method for ALL positive matrices of ordinary rank at most two**, with the actual mixed-row response | Complete specialized Lean theorem derives the attained positive factorization from the ordinary rank bound, the actual mixed response and global curve coupling, the compact scalar limit and SAME-original completion for arbitrary positive equal-total targets/start. Both independent89-module rebuilds and all100 frozen-source pins pass. This includes all two-row/two-column shapes and the rank-at-most-two part of larger shapes; no rate or rank-three conclusion is inserted. | [All-shape analytic theorem](../../../proofs/general/rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md), [formal closure](../../general/rank_two_arc_reflection/CHORD_LEAN_SOURCE_MANIFEST.json), [full source audit](../../general/rank_two_arc_reflection/AGENT4_CHORD_LEAN_AUDIT.md), [final gates](../../general/rank_two_arc_reflection/ROOT_CHORD_FINAL_GATES.json). |
| **Direct logit-force energy E_G=W_G(t)+(t-u)^2/2, balanced row targets** | Strict descent at every nonfixed positive pair, at arbitrary finite column count and contrast. Compact absorption gives SAME-original convergence, including aperiodic histories. Complete analytic, exact-binding and full specialized Lean semantic/rebuild gates; same arbitrary original K/start and both unnormalized marginals. | [Global theorem](../../../proofs/2xn/balanced_logit_force_energy/GLOBAL_CONVERGENCE.md), [formal closure](../balanced_logit_force_energy/LEAN_SOURCE_MANIFEST.json), [source audit](../balanced_logit_force_energy/AGENT4_LEAN_AUDIT.md), [exact controls](../balanced_logit_force_energy/EXACT_CHECK.json). |
| **The SAME direct E_G, unequal row targets** | A rational2x2 model gives gain>1/5 at a valid first original step **outside** the positive predecessor image. A separate rational2x2 model gives gain>7 on genuine **D1**, after one literal original update. Both actual two-column models converge. Neither is the OUTPUT energy below. The earlier rho1000 indication was only nondirected guidance, with no located certificate. | [Outside-image guard](../../../proofs/2xn/unequal_logit_force_energy_obstruction/PROOF.md), [D1 guard](../../../proofs/2xn/unequal_row_directed_work/COMPATIBLE_ENERGY_OBSTRUCTION.md), [exact D1 binding](../unequal_row_directed_work/COMPATIBLE_EXACT_CHECK.json). |
| Jensen energies **E1=V0(t)+J(t,u)** and **E2=V0(t)+J(u,t)** | Both increase on the original positive two-row/five-column fixture: gains>3/50 and>3/2; that packet checked only individual attainable states. A separate analytic corollary of the inherited two-column plateau proves **E1 gain>49/100 on genuine D1**, with no new energy evaluation. Restricting E1 to at most three columns therefore does not rescue one-step descent. | [Original proof](../../../proofs/2xn/jensen_energy_obstruction/PROOF.md), [original certificate](../jensen_energy_obstruction/certificate.json), [two-column D1 corollary](../../../proofs/general/two_reversible_row_metrics/PLATEAU_JENSEN_COROLLARY.md). |
| Projective-log kinetic: V0(t)+half the c-weighted squared norm of the centered vector log[Q(t)/Q(u)], Q_j(t)=c_j/(1+k_j e^t) | Gain>1/3 on a five-column attainable pair. Correct fixed-point tangent metric survives. No D1 membership is inferred from interval membership. | [Proof](../../../proofs/2xn/projective_log_energy_obstruction/PROOF.md), [certificate](../projective_log_energy_obstruction/certificate.json). |
| Row Bernoulli: V0(t)+psi_theta(t-u), psi_b(v)=log(1-b+b e^-v)+bv; reverse velocity also tested | Forward gain>29/10 on the Jensen fixture. Reverse orientation fails even at rank one from an equal-state pair, while the actual map converges immediately. | [Proof](../../../proofs/2xn/row_bernoulli_energy_obstruction/PROOF.md), [forward](../row_bernoulli_energy_obstruction/certificate.json), [exact reverse](../row_bernoulli_energy_obstruction/reversed_exact_check.json). |
| Moving Bernoulli: V0(t)+mu(t)psi_(p(t))(t-u) | Gain>1/2 on a positive, already convergent2x2 model. The original packet proves a literal first-step binding; the later current-probability guard below also proves a positive D1 predecessor for this SAME pair. | [Plateau proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md), [packet](../plateau_energy_obstructions/certificate.json). |
| Current-probability kinetic **V0(t)+psi_(p(t))(t-u)**, or general-row U+K_p(v) | Distinct from the mu-weighted kinetic and old E1. The SAME certified plateau fixture gives gain>49/100 by an elementary correction bound. A newly proved rational predecessor places that pair on genuine D1 after one literal original update. No new energy evaluation was performed. | [Exact law and inherited counterguard](../../../proofs/general/two_reversible_row_metrics/CURRENT_PROBABILITY_ENERGY_GUARD.md), [finite D1/two-update binding](../../general/two_reversible_row_metrics/CURRENT_PROBABILITY_EXACT_BINDING.json). |
| **Exact dual-column entropy energy** `E_n=KL(p_n||c)+D_Psi(p_(n-1),p_n)`, with the actual row-projection column marginals | A positive full-rank3x3 canonical history has gain>1/12294 between its third and fourth matrix outputs for every sufficiently large integer in an explicit rational family. Conditional kinetic tends to zero with a shared boundary joint; the proof retains its rational rates and actual indices. Thus pointwise `C_n<=KL(p_n||p_(n+1))` is false. No finite integer threshold or numerical energy was evaluated. This family nevertheless converges by the independent symmetric-complement theorem. Cumulative payment remains open. | [Exact physical guard](../../../proofs/3x3/entropic_column_energy_increase/PROOF.md), [scope and full analytic gates](../../3x3/entropic_column_energy_increase/REPORT.md). |
| **Static arc energy** V0(t)+(H(t)-H(u))^2/2, H'(t)=sqrt Var_c(P(t)) | Gain>1/4 on a convergent2x2 model. In two columns, intrinsic arc length equals the centered column-log chord length; they are not different rescue candidates there. | [Plateau proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md), [packet](../plateau_energy_obstructions/certificate.json). |
| **Arc-coordinate diagonal contraction**: h'(x)=sqrt G_arc(x), D=h o T o h^-1 | At an attainable physical state, D'^2>51/50. This rejects D'<=1, not every arc-based energy. | [Derivative proof](../../../proofs/2xn/arc_diagonal_obstruction/PROOF.md), [certificate](../arc_diagonal_obstruction/certificate.json). |
| **Local arc/Hankel input damping**: P(q,r)=h(F(h^-1 q,h^-1 r)), v=q-r | New accepted local identity: P(q,q-v)-D(q+v)=-D'(q)Hankel3/G_arc^3*v^3+o(v^3). Same positive physical Hankel determinant; not a new arc. Requires q±v in the arc domain and small v. No global D' bound or finite-step energy follows. | [Full proof](../../../proofs/2xn/arc_hankel_input_defect/PROOF.md). |
| **Global effective-input arc reflection**, on the SAME positive column curve extended to an onto-real arc | Exact P(q,r)=Darc(q+theta(q,r)(q-r)), with0<theta<1 off the diagonal at three classes; theta=1 at two classes. Finite velocities and reflected domains are covered. Darc itself can expand. | [Global proof](../../../proofs/2xn/global_arc_reflection/PROOF.md), [exact controls](../global_arc_reflection/exact_check.json). |
| **Extended implicit-arc energy**, Vimp'=Darc^-1-id, E=Vimp(q)+(q-r)^2/2 | Strict turn/rest, outward and fixed-point-crossing losses are proved for every positive two-row model and row target. A finite positive2x3 model has **inward gain>40000 on genuine D1**, by uniform analytic arc/inverse error bounds and exact state binding. Thus universal one-step decay is false. Cumulative payment of same-sign, same-side inward work remains UNPROVED. This is distinct from static-arc V0, direct E_G and original-log OUTPUT energies. | [Exact energy and turn lemma](../../../proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md), [all-rho outward/crossing proof](../../../proofs/2xn/global_arc_reflection/CORRELATION_AND_EXCURSION_WORK.md), [finite inward obstruction](../../../proofs/2xn/global_arc_reflection/INWARD_IMPLICIT_ENERGY_OBSTRUCTION.md), [exact state/original binding](../global_arc_reflection/INWARD_IMPLICIT_EXACT_CHECK.json). |
| Endpoint-Mobius **reference** implicit energy pulled back through its own two-column coordinate h_M | Positive actual2x3 data give a **fixed-point-local equal-state increase**, when2nu>1+mu. Separately, an actual update can leave both reference inverse-energy domains. Static endpoint matching remains valid. | [Local obstruction](../../../proofs/2xn/fixed_point_mobius_mixtures/LOCAL_ENERGY_CAUTION.md), [domain caution](../../../proofs/2xn/fixed_point_mobius_mixtures/REFERENCE_DOMAIN_CAUTION.md). |
| Corrected secant metric: V0(t)+(H(t)-H(u))^2/2, H'^2=mu*(p-theta)/(logit p-logit theta), continuously defined at p=theta | Strict dissipation **from rest t=u** is proved. General unequal-pair gain>1/8 on a convergent2x2 fixture. A different five-column fixture gives gain>1/800 on genuine **D1**, using624 directed Riemann rectangles. | [Positive lemma](../../../proofs/2xn/secant_metric_diagonal_dissipation/PROOF.md), [all-pair failure](../../../proofs/2xn/secant_metric_energy_obstruction/PROOF.md), [D1 failure and packet](../../../proofs/2xn/secant_metric_image_energy_obstruction/PROOF.md). |
| **Actual OUTPUT energy** Vout(t)+[sigma(t)-sigma(u)]^2/2 | Gain>5/2 at a valid original first step whose pair has **no positive predecessor**. Separately, the old five-column compatible history gives gain>3793/22400>1/6 on genuine **D1**, with no quadrature. This rejects the simple compact-image one-step target. | [Outside-image failure](../../../proofs/2xn/threshold_jump_energy/OUTPUT_ENERGY_OBSTRUCTION.md), [D1 proof](../../../proofs/2xn/output_energy_image_descent/OBSTRUCTION.md), [D1 exact certificate](../output_energy_image_descent/certificate.json). |
| Row projective Bregman reinterpretation E=U(a)+min_lambda D_Phi(lambda b,a), U=psi-Phi | **Exactly old E1 in two rows**, up to an additive constant; reverse lag is E2. The new general drift decomposition is valid, but this is not a new global candidate. The redundant finite-control run was cancelled with EXIT130 and no receipt. | [Corrected identification](../../../proofs/general/two_reversible_row_metrics/ROW_BREGMAN_ENERGY_TARGET.md), [cancelled-run record](../../general/two_reversible_row_metrics/ROW_ENERGY_ABORTED_CONTROL.json). |

Check barrier names before proposing a new kinetic: in two rows,
Dbar_Phi(b,a)=J(t,u) and Dbar_psi(b,a)=psi_theta(t-u). Every FIXED
convex blend of those forward kinetics is the same blend of E1 and
the forward row-Bernoulli energy. Both increase on the SAME Jensen
fixture, so every such blend has gain>3/50 there. This algebraic
consequence uses the existing certificates; it says nothing about
adaptive or genuinely different kinetic corrections.

The accepted tools, closed chord route and remaining route-specific obligations are:

- **Global chord-force route, all row targets.** The strict SAME-pair
  descent argument is fully formalized. It uses the actual positive
  tangent kernel, finite TP2 and the matching chord force; no old
  unproved work budget is inserted. The same-original arbitrary-target
  theorem and both full cold rebuilds are closed. [Theorem and verification scope](../global_arc_reflection/CHORD_GLOBAL_REPORT.md).
- **Direct E_G at unequal row targets.** Every step against the sign
  of log rho, and every turn or rest, has strict decay away from the
  fixed pair. Genuine compatible same-direction steps can inject this
  energy, so one-step D1 descent is false. A same-kernel cumulative
  or full-excursion payment remains unproved; no series of deeper-image
  targets is proposed. The Radau law gives a valid sharp necessary
  predecessor bound, not the missing sign. [Directed law](../../../proofs/2xn/unequal_row_directed_work/PROOF.md),
  [turn law and conditional target](../../../proofs/2xn/unequal_row_directed_work/PREDECESSOR_ENERGY_TARGET.md),
  [common-moment majorant](../../../proofs/2xn/unequal_row_directed_work/RADAU_PREDECESSOR_REDUCTION.md).
- **Implicit-arc all-rho losses.** Correlation of two states of the same
  positive column curve decreases with their separation. When the output
  lies between the matched input and lag, it gives the coupled derivative
  `D_arc'*a_lag<=kappa<1` even though D_arc alone can expand. This pays
  every outward move and fixed-point crossing, as well as the previously
  paid turns/rest. Individual same-side inward steps can increase this
  SAME energy even on D1; only their cumulative compensation could close
  this route. [Loss theorem](../../../proofs/2xn/global_arc_reflection/CORRELATION_AND_EXCURSION_WORK.md),
  [finite inward guard](../../../proofs/2xn/global_arc_reflection/INWARD_IMPLICIT_ENERGY_OBSTRUCTION.md).
- **Actual OUTPUT ISS/local basin.** E_(n+1)<=q E_n+delta_n^2/m,
  delta=log kappa1-log kappa0. Vanishing delta implies SAME-original
  convergence; a certified small sublevel is invariant. Actual delta
  decay or global entry is not proved. [Complete route](../../../proofs/2xn/threshold_jump_energy/FORMAL_OUTPUT_ENERGY_ROUTE.md).
- **Turns and Hankel transport.** Total forcing work is paid at actual
  reversals. On same-direction steps, delta=C Zdiag-B has B*v_next>=0.
  The remaining diagonal-source block budget is explicitly unproved;
  positive full-excursion injection alone does not refute net decay.
  [Turns](../../../proofs/2xn/threshold_jump_energy/TURN_WORK_COMPENSATION.md),
  [work counterexample](../../../proofs/2xn/threshold_jump_energy/POSITIVE_EXCURSION_WORK.md),
  [precise remaining budget](../../../proofs/2xn/conditional_kappa_sign/LAG_TRANSPORT_WORK.md).
- **One-sided orbits/local return cover.** Eventual one-sidedness gives
  convergence; bad orbits have recurrent crossings and fixed-data
  large jumps. A finite acyclic cover of ALL return branches would
  settle both periodic and aperiodic avoidance, but no universal cover
  is constructed. [One-sided theorem](../../../proofs/2xn/one_sided_orbit_convergence/PROOF.md),
  [cover obligations](../../../proofs/2xn/finite_crossing_return_cover/PROOF.md).
- **Three rows/columns.** Two reversible blocks in different metrics
  do not imply pair contraction. The exact projective row work law
  and actual metric cocycle provide direct structure; their cross-work
  budget remains open. Intrinsic pair dimension can be four.
  The ordinary-rank-at-most-two subcase is now fully formal by the
  mixed-response chord theorem above; the remaining target is rank
  three. This does not follow by transposing the column-side recurrence.
  [Work/cocycle](../../../proofs/general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md),
  [metric caveat](../../../proofs/general/two_reversible_row_metrics/PROOF.md).
  For full-column-rank three-column data, the actual dual mirror work
  is four conditional-KL terms of the same physical row couplings.
  The exact dual entropy energy has a certified analytic increase on
  a genuine canonical positive3x3 history, so its pointwise payment
  is false; its cumulative budget remains open. A Euclidean inverse-map
  potential is obstructed by a nonzero physical Hessian commutator.
  [Exact dual work](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_COLUMN_WORK.md),
  [conditional information](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_CONDITIONAL_INFORMATION.md),
  [exact dual-energy guard](../../3x3/entropic_column_energy_increase/REPORT.md),
  [integrability guard](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_CURL_GUARD.md).
  The literal two-dimensional projected-chord surface force has the
  same obstruction on an actual positive uniform-target3x3 neighborhood;
  merely changing coordinates does not make it integrable.
  [Actual chord-surface guard](../../../proofs/general/two_reversible_row_metrics/CHORD_SURFACE_INTEGRABILITY_GUARD.md).
  The row-side posterior chain gives strict same-current information
  damping; its actual projection transport is a centered row/column
  error covariance with a strict Gram angle. Converting the Pearson
  product estimate into a cumulative reverse-KL payment remains open.
  [Direct work report](../../general/two_reversible_row_metrics/POSTERIOR_TRANSPORT_REPORT.md).
- **Fixed-target quadratic slow work, every positive shape and rank.**
  `P(u)=D_Psi(c,p)` is the old fixed-target dual potential, represented
  by a finite conjugate without inverting `grad Psi`. The distinct
  fixed-target quadratic kinetic gives exact work and strict loss on
  every outgoing step of Euclidean speed at most `min(c)/2`.
  Derived local upper curvature yields a global Huber lower bound
  for P and one invariant energy terminal for each actual model.
  ONE entry implies SAME-original convergence; universal entry and
  large-velocity payment remain open. The fixed-target correlation
  identity also has a global bounded endpoint, but does not by itself
  absorb the dual work.
  [Rank-free work and terminal](../../../proofs/general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md),
  [bounded correlation budget](../../../proofs/general/two_reversible_row_metrics/FIXED_TARGET_CONDITIONAL_CORRELATION_BUDGET.md).

The sufficient cross-ratio class<=676/25, the universal two-column
theorem, the aligned-three-class theorem and the balanced-row all-n
theorem have their separate formal closures. The chord-force theorem
covers unrestricted unequal-row2xn, with its full specialized72-module
formal closure and both independent cold rebuilds complete. Transposition does not identify the two
original algorithms. This map is a source navigator, not an authorization
to change any frozen query/source or the held README verification claim.
