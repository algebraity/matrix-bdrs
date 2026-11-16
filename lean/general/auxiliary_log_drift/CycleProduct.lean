import AuxiliaryLogGain

namespace BDRS.AuxiliaryLogDrift
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
variable {I J T : Type*} [Fintype I] [Fintype J] [Fintype T] [Nonempty I] [Nonempty J]

def cycleInput (next : T ≃ T) (x : T → J → ℝ) (t : T) (j : J) : ℝ :=
  (x t j)^2/x (next.symm t) j

lemma cycleInput_pos {next : T ≃ T} {x : T → J → ℝ}
    (hx : ∀ t j, 0 < x t j) (t : T) (j : J) : 0 < cycleInput next x t j :=
  div_pos (sq_pos_of_pos (hx t j)) (hx (next.symm t) j)

/-- A real harmonic sequence on a finite permutation is constant along each edge. -/
lemma finite_harmonic_edges (next : T ≃ T) {y : T → ℝ}
    (hy : ∀ t, 2*y t-y (next.symm t)-y (next t) = 0) : ∀ t, y (next t) = y t := by
  have hshift : (∑ t, (y (next t))^2) = ∑ t, (y t)^2 :=
    Fintype.sum_equiv next _ _ (fun _ => rfl)
  have hcross : (∑ t, y t*y (next.symm t)) = ∑ t, y t*y (next t) := by
    calc
      (∑ t, y t*y (next.symm t)) = ∑ t, y (next t)*y t :=
        (Fintype.sum_equiv next _ _ (fun t => by simp)).symm
      _ = _ := by apply Finset.sum_congr rfl; intro t _; ring
  have hzero : (∑ t, y t*(2*y t-y (next.symm t)-y (next t))) = 0 := by
    simp_rw [hy,mul_zero,Finset.sum_const_zero]
  have hid : (∑ t, (y (next t)-y t)^2) =
      (∑ t, y t*(2*y t-y (next.symm t)-y (next t))) := by
    calc
      (∑ t, (y (next t)-y t)^2) =
          (∑ t, (y (next t))^2)-2*(∑ t, y t*y (next t))+(∑ t, (y t)^2) := by
        simp only [sub_sq,Finset.sum_add_distrib,Finset.sum_sub_distrib]
        rw [Finset.mul_sum]
        congr 2
        apply Finset.sum_congr rfl
        intro t _
        ring
      _ = (2*(∑ t, (y t)^2)-2*(∑ t, y t*y (next t))) := by rw [hshift]; ring
      _ = _ := by
        simp only [mul_sub,Finset.sum_sub_distrib]
        rw [hcross]
        have hs : (∑ t, y t*(2*y t)) = 2*(∑ t, (y t)^2) := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro t _
          ring
        rw [hs]
        ring
  rw [hzero] at hid
  intro t
  have ht : (y (next t)-y t)^2 = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => sq_nonneg (y (next k)-y k))).1 hid t (Finset.mem_univ _)
  nlinarith [sq_nonneg (y (next t)-y t)]

lemma sinkhorn_eq_of_mass_eq {K : I → J → ℝ} {r : I → ℝ} {c z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j)
    (hh : auxiliaryMass K r z = c) : sinkhorn K r c z = z := by
  funext j
  have hj := congrFun hh j
  change z j*colDen K r z j = c j at hj
  change c j/colDen K r z j = z j
  exact (div_eq_iff (ne_of_gt (colDen_pos hK hr hz j))).2 hj.symm

lemma cycle_entropy_term {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j) (t : T) :
    relativeEntropy c (auxiliaryMass K r (cycleInput next x t)) =
      (∑ j, c j)*Real.log (lam t)+
        ∑ j, c j*(Real.log (x (next t) j)+Real.log (x (next.symm t) j)-2*Real.log (x t j)) := by
  have hD := colDen_of_sinkhorn hK hr (cycleInput_pos hx t) (hx (next t)) (hlam t) (hS t)
  have hlog (j : J) : Real.log (c j/auxiliaryMass K r (cycleInput next x t) j) =
      Real.log (lam t)+Real.log (x (next t) j)+Real.log (x (next.symm t) j)-2*Real.log (x t j) := by
    unfold auxiliaryMass
    rw [Real.log_div (ne_of_gt (hc j))
      (ne_of_gt (mul_pos (cycleInput_pos hx t j) (colDen_pos hK hr (cycleInput_pos hx t) j))),
      Real.log_mul (ne_of_gt (cycleInput_pos hx t j)) (ne_of_gt (colDen_pos hK hr (cycleInput_pos hx t) j)),hD]
    rw [Real.log_div (ne_of_gt (hc j)) (ne_of_gt (mul_pos (hlam t) (hx (next t) j))),
      Real.log_mul (ne_of_gt (hlam t)) (ne_of_gt (hx (next t) j))]
    unfold cycleInput
    rw [Real.log_div (ne_of_gt (sq_pos_of_pos (hx t j))) (ne_of_gt (hx (next.symm t) j)),Real.log_pow]
    ring
  unfold relativeEntropy
  simp_rw [hlog]
  rw [Finset.sum_mul,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- Exact phase-product/KL identity for actual positive Sinkhorn cycle equations. -/
theorem cycle_entropy_identity {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j) :
    (∑ t, relativeEntropy c (auxiliaryMass K r (cycleInput next x t))) =
      (∑ j, c j)*Real.log (∏ t, lam t) := by
  have htele (j : J) :
      (∑ t, (Real.log (x (next t) j)+Real.log (x (next.symm t) j)-2*Real.log (x t j))) = 0 := by
    have hn : (∑ t, Real.log (x (next t) j)) = ∑ t, Real.log (x t j) :=
      Fintype.sum_equiv next _ _ (fun _ => rfl)
    have hp : (∑ t, Real.log (x (next.symm t) j)) = ∑ t, Real.log (x t j) :=
      Fintype.sum_equiv next.symm _ _ (fun _ => rfl)
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,←Finset.mul_sum,hn,hp]
    ring
  have hw : (∑ t, ∑ j, c j*(Real.log (x (next t) j)+Real.log (x (next.symm t) j)-2*Real.log (x t j))) = 0 := by
    rw [Finset.sum_comm]
    simp_rw [←Finset.mul_sum,htele,mul_zero,Finset.sum_const_zero]
  simp_rw [cycle_entropy_term next x lam hK hr hc hx hlam hS]
  rw [Finset.sum_add_distrib,hw,add_zero,←Finset.mul_sum]
  rw [Real.log_prod (fun t _ => ne_of_gt (hlam t))]

/-- Every positive projective cycle has multiplier product at least one. -/
theorem cycle_product_ge_one {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j) :
    1 ≤ ∏ t, lam t := by
  have hsum : 0 ≤ ∑ t, relativeEntropy c (auxiliaryMass K r (cycleInput next x t)) := by
    apply Finset.sum_nonneg
    intro t _
    apply relativeEntropy_nonneg hc (auxiliaryMass_pos hK hr (cycleInput_pos hx t))
    rw [auxiliaryMass_sum hK (cycleInput_pos hx t),hmass]
  rw [cycle_entropy_identity next x lam hK hr hc hx hlam hS] at hsum
  have hR : 0 < ∑ j, c j := Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty
  have hlog := nonneg_of_mul_nonneg_right hsum hR
  exact (Real.log_nonneg_iff (Finset.prod_pos (fun t _ => hlam t))).1 hlog

/-- Equality in the multiplier product forces every adjacent pair of directions proportional. -/
theorem cycle_product_eq_one_proportional {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j)
    (hp : (∏ t, lam t) = 1) :
    ∀ t, ∃ a : ℝ, 0 < a ∧ ∀ j, x (next t) j = a*x t j := by
  have hmassE (t : T) : (∑ j, c j) = ∑ j, auxiliaryMass K r (cycleInput next x t) j := by
    rw [auxiliaryMass_sum hK (cycleInput_pos hx t),hmass]
  have hnonneg (t : T) : 0 ≤ relativeEntropy c (auxiliaryMass K r (cycleInput next x t)) :=
    relativeEntropy_nonneg hc (auxiliaryMass_pos hK hr (cycleInput_pos hx t)) (hmassE t)
  have hsum := cycle_entropy_identity next x lam hK hr hc hx hlam hS
  rw [hp,Real.log_one,mul_zero] at hsum
  have hzero (t : T) : relativeEntropy c (auxiliaryMass K r (cycleInput next x t)) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => hnonneg k)).1 hsum t (Finset.mem_univ _)
  have hinput (t : T) : cycleInput next x t = fun j => lam t*x (next t) j := by
    have hh := (relativeEntropy_eq_zero_iff hc
      (auxiliaryMass_pos hK hr (cycleInput_pos hx t)) (hmassE t)).1 (hzero t)
    have hs := sinkhorn_eq_of_mass_eq hK hr (cycleInput_pos hx t) hh.symm
    funext j
    exact (congrFun hs j).symm.trans (hS t j)
  obtain ⟨anchor⟩ := ‹Nonempty J›
  have hedges (j : J) : ∀ t,
      Real.log (x (next t) j)-Real.log (x (next t) anchor) =
        Real.log (x t j)-Real.log (x t anchor) := by
    apply finite_harmonic_edges next (y := fun t => Real.log (x t j)-Real.log (x t anchor))
    intro t
    have hlogs (k : J) :
        2*Real.log (x t k)-Real.log (x (next.symm t) k) =
          Real.log (lam t)+Real.log (x (next t) k) := by
      have hh := congrArg Real.log (congrFun (hinput t) k)
      dsimp only [cycleInput] at hh
      rw [Real.log_div (ne_of_gt (sq_pos_of_pos (hx t k))) (ne_of_gt (hx (next.symm t) k)),
        Real.log_pow,Real.log_mul (ne_of_gt (hlam t)) (ne_of_gt (hx (next t) k))] at hh
      exact hh
    have h1 := hlogs j
    have h2 := hlogs anchor
    linarith
  intro t
  refine ⟨x (next t) anchor/x t anchor,div_pos (hx (next t) anchor) (hx t anchor),?_⟩
  intro j
  have hh := hedges j t
  rw [←Real.log_div (ne_of_gt (hx (next t) j)) (ne_of_gt (hx (next t) anchor)),
    ←Real.log_div (ne_of_gt (hx t j)) (ne_of_gt (hx t anchor))] at hh
  have he := congrArg Real.exp hh
  rw [Real.exp_log (div_pos (hx (next t) j) (hx (next t) anchor)),
    Real.exp_log (div_pos (hx t j) (hx t anchor))] at he
  have hm := (div_eq_div_iff (ne_of_gt (hx (next t) anchor)) (ne_of_gt (hx t anchor))).1 he
  rw [div_mul_eq_mul_div]
  apply (eq_div_iff (ne_of_gt (hx t anchor))).2
  nlinarith [hm]

/-- A nonconstant projective cycle has STRICT multiplier product greater than one. -/
theorem nonconstant_cycle_product_gt_one {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j)
    (hmove : ∃ t, ¬ ∃ a : ℝ, 0 < a ∧ ∀ j, x (next t) j = a*x t j) :
    1 < ∏ t, lam t := by
  have hge := cycle_product_ge_one next x lam hK hr hc hx hlam hmass hS
  by_contra hnot
  have heq : (∏ t, lam t) = 1 := le_antisymm (le_of_not_gt hnot) hge
  obtain ⟨t,ht⟩ := hmove
  exact ht (cycle_product_eq_one_proportional next x lam hK hr hc hx hlam hmass hS heq t)

/-- For an anchored normalized cycle, any unequal adjacent phases supply strictness. -/
theorem normalized_cycle_product_gt_one {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (anchor : J) (next : T ≃ T) (x : T → J → ℝ) (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hS : ∀ t j, sinkhorn K r c (cycleInput next x t) j = lam t*x (next t) j)
    (ha : ∀ t, x t anchor = 1) (hmove : ∃ t, x (next t) ≠ x t) :
    1 < ∏ t, lam t := by
  apply nonconstant_cycle_product_gt_one next x lam hK hr hc hx hlam hmass hS
  obtain ⟨t,ht⟩ := hmove
  refine ⟨t,?_⟩
  rintro ⟨a,hapos,hscale⟩
  have hh := hscale anchor
  rw [ha,ha,mul_one] at hh
  apply ht
  funext j
  simpa only [←hh,one_mul] using hscale j

#print axioms nonconstant_cycle_product_gt_one
#print axioms normalized_cycle_product_gt_one

#print axioms cycle_entropy_identity
#print axioms cycle_product_ge_one
end
end BDRS.AuxiliaryLogDrift
