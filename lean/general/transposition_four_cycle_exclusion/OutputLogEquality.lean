import OutputLogConvexity

namespace BDRS.OutputLogEquality
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.PosteriorOverlap BDRS.NoPeriodThree
open BDRS.OutputLogConvexity
open scoped BigOperators
noncomputable section

lemma log_tangent_strict {u v : ℝ} (hu : 0 < u) (hv : 0 < v) (hne : v ≠ u) :
    Real.log v-Real.log u < (v-u)/u := by
  have hratio : v/u ≠ 1 := by
    intro h
    apply hne
    exact (div_eq_one_iff_eq (ne_of_gt hu)).1 h
  have h := Real.log_lt_sub_one_of_pos (div_pos hv hu) hratio
  rw [Real.log_div (ne_of_gt hv) (ne_of_gt hu)] at h
  have he : v/u-1 = (v-u)/u := by field_simp [ne_of_gt hu]
  rwa [he] at h

lemma weighted_log_mean_equality {T : Type*} [Fintype T] {p v : T → ℝ} {a : ℝ}
    (hp : ∀ i, 0 < p i) (hv : ∀ i, 0 < v i) (ha : 0 < a)
    (hsum : ∑ i, p i = 1) (hmean : ∑ i, p i*v i = a)
    (heq : (∑ i, p i*Real.log (v i)) = Real.log a) : ∀ i, v i = a := by
  let gap : T → ℝ := fun i => p i*((v i-a)/a-(Real.log (v i)-Real.log a))
  have hgap : ∀ i, 0 ≤ gap i := by
    intro i
    exact mul_nonneg (hp i).le (sub_nonneg.2 (log_tangent ha (hv i)))
  have htotal : ∑ i, gap i = 0 := by
    dsimp [gap]
    simp only [mul_sub,Finset.sum_sub_distrib,←Finset.sum_mul,hsum,one_mul,heq]
    have h : (∑ i, p i*((v i-a)/a)) = 0 := by
      calc
        (∑ i, p i*((v i-a)/a)) = ((∑ i, p i*v i)-a*(∑ i, p i))/a := by
          rw [Finset.mul_sum,←Finset.sum_sub_distrib,Finset.sum_div]
          apply Finset.sum_congr rfl
          intro i _
          ring
        _ = 0 := by rw [hmean,hsum]; ring
    linarith
  intro i
  have hi : gap i = 0 := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hgap j)).1 htotal i (Finset.mem_univ i)
  by_contra hne
  have hstrict := log_tangent_strict ha (hv i) hne
  have hpos : 0 < gap i := mul_pos (hp i) (sub_pos.2 hstrict)
  linarith

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma posterior_pos {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (i : I) (j : J) :
    0 < posterior r (rowProb K z) i j := by
  rw [posterior_rowProb hK hr hz]
  exact div_pos (mul_pos (hr i) (hK i j))
    (mul_pos (rowDen_pos hK hz i) (colDen_pos hK hr hz j))

lemma posterior_ratio_mean {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (j : J) :
    (∑ i, posterior r (rowProb K z) i j*(rowDen K z i/rowDen K w i)) =
      colDen K r w j/colDen K r z j := by
  change (∑ i, posterior r (rowProb K z) i j*(rowDen K z i/rowDen K w i)) =
    (∑ i, K i j*(r i/rowDen K w i))/colDen K r z j
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [posterior_rowProb hK hr hz]
  field_simp [ne_of_gt (rowDen_pos hK hz i),ne_of_gt (rowDen_pos hK hw i),
    ne_of_gt (colDen_pos hK hr hz j)]
  <;> ring

/-- Equality in the actual output-log supporting inequality forces all row-denominator ratios equal. -/
theorem output_log_equality_ratios {K : I → J → ℝ} {r : I → ℝ} {c z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (heq : (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) =
      potential K r w-potential K r z) :
    ∃ a : ℝ, 0 < a ∧ ∀ i, rowDen K z i/rowDen K w i = a := by
  let gap : J → ℝ := fun j => Real.log (colDen K r w j/colDen K r z j)-
    (∑ i, posterior r (rowProb K z) i j*Real.log (rowDen K z i/rowDen K w i))
  have hgap : ∀ j, 0 ≤ gap j := fun j => sub_nonneg.2 (posterior_log_bound hK hr hz hw j)
  have hweighted : (∑ j, (z j*colDen K r z j)*
      (∑ i, posterior r (rowProb K z) i j*Real.log (rowDen K z i/rowDen K w i))) =
      potential K r z-potential K r w := by
    simp_rw [Finset.mul_sum,←mul_assoc,posterior_weight_identity hK hr hz]
    rw [Finset.sum_comm]
    calc
      (∑ i, ∑ j, (r i*rowProb K z i j)*Real.log (rowDen K z i/rowDen K w i)) =
          ∑ i, r i*Real.log (rowDen K z i/rowDen K w i) := by
        apply Finset.sum_congr rfl
        intro i _
        calc
          (∑ j, (r i*rowProb K z i j)*Real.log (rowDen K z i/rowDen K w i)) =
              (r i*Real.log (rowDen K z i/rowDen K w i))*(∑ j, rowProb K z i j) := by
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl
            intro j _
            ring
          _ = _ := by rw [rowProb_sum hK hz]; ring
      _ = _ := (BDRS.MultiplicativeCycle.potential_log_ratio hK hw hz).symm
  have hnegative : (∑ j, (z j*colDen K r z j)*
      Real.log (colDen K r w j/colDen K r z j)) =
      -(∑ j, (z j*colDen K r z j)*
        (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    unfold sinkhorn
    rw [Real.log_div (ne_of_gt (hc j)) (ne_of_gt (colDen_pos hK hr hw j)),
      Real.log_div (ne_of_gt (hc j)) (ne_of_gt (colDen_pos hK hr hz j)),
      Real.log_div (ne_of_gt (colDen_pos hK hr hw j)) (ne_of_gt (colDen_pos hK hr hz j))]
    ring
  have htotal : ∑ j, (z j*colDen K r z j)*gap j = 0 := by
    simp only [gap,mul_sub,Finset.sum_sub_distrib]
    rw [hweighted,hnegative,heq]
    ring
  obtain ⟨j⟩ := ‹Nonempty J›
  have hj : (z j*colDen K r z j)*gap j = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun l _ =>
      mul_nonneg (mul_pos (hz l) (colDen_pos hK hr hz l)).le (hgap l))).1 htotal j (Finset.mem_univ j)
  have hzero : gap j = 0 := (mul_eq_zero.1 hj).resolve_left (ne_of_gt (mul_pos (hz j) (colDen_pos hK hr hz j)))
  refine ⟨colDen K r w j/colDen K r z j,div_pos (colDen_pos hK hr hw j) (colDen_pos hK hr hz j),?_⟩
  apply weighted_log_mean_equality (fun i => posterior_pos hK hr hz i j)
    (fun i => div_pos (rowDen_pos hK hz i) (rowDen_pos hK hw i))
    (div_pos (colDen_pos hK hr hw j) (colDen_pos hK hr hz j))
    (posterior_sum hr (rowProb_pos hK hz) j) (posterior_ratio_mean hK hr hz hw j)
  dsimp [gap] at hzero
  linarith

/-- At equal potential values, equality of output support forces identical actual Sinkhorn outputs. -/
theorem equal_potential_equality_outputs {K : I → J → ℝ} {r : I → ℝ} {c z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hpot : potential K r w = potential K r z)
    (hsupport : (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) = 0) :
    sinkhorn K r c w = sinkhorn K r c z := by
  have heq : (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) =
      potential K r w-potential K r z := by rw [hpot,hsupport]; ring
  obtain ⟨a,ha,hratio⟩ := output_log_equality_ratios hK hr hc hz hw heq
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hlog : (∑ i, r i)*Real.log a = 0 := by
    calc
      (∑ i, r i)*Real.log a = ∑ i, r i*Real.log (rowDen K z i/rowDen K w i) := by
        simp_rw [hratio]
        rw [Finset.sum_mul]
      _ = potential K r z-potential K r w := (BDRS.MultiplicativeCycle.potential_log_ratio hK hw hz).symm
      _ = 0 := by rw [hpot]; ring
  have ha1 : a = 1 := by
    have hla : Real.log a = 0 := (mul_eq_zero.1 hlog).resolve_left (ne_of_gt hR)
    have h := congrArg Real.exp hla
    simpa [Real.exp_log ha] using h
  have hrows : ∀ i, rowDen K z i = rowDen K w i := by
    intro i
    exact (div_eq_one_iff_eq (ne_of_gt (rowDen_pos hK hw i))).1 ((hratio i).trans ha1)
  funext j
  unfold sinkhorn colDen
  simp_rw [hrows]

#print axioms output_log_equality_ratios
#print axioms equal_potential_equality_outputs
end
end BDRS.OutputLogEquality
