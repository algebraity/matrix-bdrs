# Global two-row proof route map

Navigation only, Agent4, 2026-11-16 UTC. **Unrestricted positive2xn
convergence is open.** A candidate's pointwise failure does not prove
actual divergence or reject every correction/multistep argument. No
maximum period is known; fixed-period exclusions do not prove convergence.

Use ONE physical model throughout. Put theta=rho/(1+rho),
P_j(t)=k_j e^t/(1+k_j e^t), p=sum cP, mu=Var_c(P)/[p(1-p)],
sigma(t)=log T(e^t), T(x)=F(x,x), and

    V0(t)=sum c_j log(1+k_j e^t)-theta*t,
    Vout'(t)=mu(t)[t-sigma(t)], Vout(t_star)=0,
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
| Jensen energies **E1=V0(t)+J(t,u)** and **E2=V0(t)+J(u,t)** | Both increase on one positive two-row/five-column fixture: gains>3/50 and>3/2. All three scalar states lie in the attainable interval; an earlier-pair image claim was not checked. | [Proof](../../../proofs/2xn/jensen_energy_obstruction/PROOF.md), [certificate](../jensen_energy_obstruction/certificate.json). |
| Projective-log kinetic: V0(t)+half the c-weighted squared norm of the centered vector log[Q(t)/Q(u)], Q_j(t)=c_j/(1+k_j e^t) | Gain>1/3 on a five-column attainable pair. Correct fixed-point tangent metric survives. No D1 membership is inferred from interval membership. | [Proof](../../../proofs/2xn/projective_log_energy_obstruction/PROOF.md), [certificate](../projective_log_energy_obstruction/certificate.json). |
| Row Bernoulli: V0(t)+psi_theta(t-u), psi_b(v)=log(1-b+b e^-v)+bv; reverse velocity also tested | Forward gain>29/10 on the Jensen fixture. Reverse orientation fails even at rank one from an equal-state pair, while the actual map converges immediately. | [Proof](../../../proofs/2xn/row_bernoulli_energy_obstruction/PROOF.md), [forward](../row_bernoulli_energy_obstruction/certificate.json), [exact reverse](../row_bernoulli_energy_obstruction/reversed_exact_check.json). |
| Moving Bernoulli: V0(t)+mu(t)psi_(p(t))(t-u) | Gain>1/2 on a positive, already convergent2x2 model and attainable pair. Literal original first-step binding is proved; no earlier-image assertion is supplied. | [Plateau proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md), [packet](../plateau_energy_obstructions/certificate.json). |
| **Static arc energy** V0(t)+(H(t)-H(u))^2/2, H'(t)=sqrt Var_c(P(t)) | Gain>1/4 on a convergent2x2 model. In two columns, intrinsic arc length equals the centered column-log chord length; they are not different rescue candidates there. | [Plateau proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md), [packet](../plateau_energy_obstructions/certificate.json). |
| **Arc-coordinate diagonal contraction**: h'(x)=sqrt G_arc(x), D=h o T o h^-1 | At an attainable physical state, D'^2>51/50. This rejects D'<=1, not every arc-based energy. | [Derivative proof](../../../proofs/2xn/arc_diagonal_obstruction/PROOF.md), [certificate](../arc_diagonal_obstruction/certificate.json). |
| **Local arc/Hankel input damping**: P(q,r)=h(F(h^-1 q,h^-1 r)), v=q-r | New accepted local identity: P(q,q-v)-D(q+v)=-D'(q)Hankel3/G_arc^3*v^3+o(v^3). Same positive physical Hankel determinant; not a new arc. Requires q±v in the arc domain and small v. No global D' bound or finite-step energy follows. | [Full proof](../../../proofs/2xn/arc_hankel_input_defect/PROOF.md). |
| **Global effective-input arc reflection**, on the SAME positive column curve extended to an onto-real arc | Exact P(q,r)=Darc(q+theta(q,r)(q-r)), with0<theta<1 off the diagonal at three classes; theta=1 at two classes. Finite velocities and reflected domains are covered. Darc itself can expand. | [Global proof](../../../proofs/2xn/global_arc_reflection/PROOF.md), [exact controls](../global_arc_reflection/exact_check.json). |
| **OPEN extended implicit-arc energy**, Vimp'=Darc^-1-id, E=Vimp(q)+(q-r)^2/2 | Inverse domain contains actual compact tails. Nonnegative Vimp can be nonconvex. Exact loss separates restoring-force square, reflection loss and signed curvature remainder. Global from-rest/reversal decay is proved; same-sign curvature/SOS compensation is UNPROVED. This is distinct from static-arc V0 and original-log OUTPUT energies. | [Exact target and positive partial lemma](../../../proofs/2xn/global_arc_reflection/IMPLICIT_ENERGY_TARGET.md). |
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

The accepted positive tools and the missing global step are:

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
  [Work/cocycle](../../../proofs/general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md),
  [metric caveat](../../../proofs/general/two_reversible_row_metrics/PROOF.md).

The sufficient cross-ratio class<=676/25 and the universal two-column
theorem are established separately. Neither is unrestricted2xn
convergence, and transposition does not identify the two original
algorithms. This map is a source navigator, not a new theorem or an
authorization to change any live query, source or README claim.
