import TraceOffAlgebra

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000

def physicalPrior (K : Index → Index → ℝ) (z : Index → ℝ) (i : Index) : ℝ := 1/rowDen K z i
lemma physicalPrior_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i : Index) : 0<physicalPrior K z i :=
  one_div_pos.2 (rowDen_pos hK hz i)
lemma dualSum_physicalPrior (K : Index → Index → ℝ) (z : Index → ℝ) (j : Index) :
    dualSum K (physicalPrior K z) j=colDen K ones z j := rfl
lemma currentFromPrior_actual (K : Index → Index → ℝ) (z : Index → ℝ) :
    currentFromPrior K (physicalPrior K z)=ordinary K z := rfl
lemma priorTrace_pos {K : Index → Index → ℝ} {w previous : Index → ℝ}
    (hw : ∀ i,0<w i) (hp : ∀ i,0<previous i) : 0<priorTrace K w previous :=
  Finset.sum_pos (fun j _ => one_div_pos.2 (mul_pos (hp j) (hw j))) Finset.univ_nonempty
lemma priorTrace_physical {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    priorTrace K (physicalPrior K z) previous=∑ j,rowDen K z j/previous j := by
  unfold priorTrace
  apply Finset.sum_congr rfl
  intro j _
  dsimp [physicalPrior]
  field_simp [ne_of_gt (hp j),ne_of_gt (rowDen_pos hK hz j)]
lemma nextTrace_as_physical {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) :
    nextTrace K current previous=priorTrace K (physicalPrior K (bare current previous)) current :=
  (priorTrace_physical hK (bare_pos hc hp) hc).symm
lemma rowDen_upper_sum {K : Index → Index → ℝ} {z : Index → ℝ}
    (hbound : ∀ i j,K i j≤1) (hz : ∀ j,0<z j) (i : Index) : rowDen K z i≤∑ j,z j := by
  unfold rowDen
  apply Finset.sum_le_sum
  intro j _
  have hh := mul_le_mul_of_nonneg_right (hbound i j) (hz j).le
  simpa only [one_mul] using hh
lemma rowDen_lower_sum {K : Index → Index → ℝ} {z : Index → ℝ}
    (hbound : ∀ i j,alpha K≤K i j) (hz : ∀ j,0<z j) (i : Index) :
    alpha K*(∑ j,z j)≤rowDen K z i := by
  unfold rowDen
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_right (hbound i j) (hz j).le)

/-- The ratio bound is derived from the SAME actual inverse row input. -/
lemma actual_prior_ratio {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hz : ∀ j,0<z j) (i j : Index) : physicalPrior K z i≤physicalPrior K z j/alpha K := by
  have hb := criterion_entry_bounds hK hdiag hcrit
  have hu := rowDen_upper_sum (fun i j => (hb i j).2) hz j
  have hl := rowDen_lower_sum (fun i j => (hb i j).1) hz i
  have hh : alpha K*rowDen K z j≤rowDen K z i :=
    (mul_le_mul_of_nonneg_left hu (alpha_pos hK).le).trans hl
  have hr := one_div_le_one_div_of_le (mul_pos (alpha_pos hK) (rowDen_pos hK hz j)) hh
  simpa only [physicalPrior,div_div,mul_comm] using hr

theorem actual_trace_growth {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    nextTrace K (ordinary K z) previous≤(1+4*chi K)*priorTrace K (physicalPrior K z) previous := by
  let w := physicalPrior K z
  have hw : ∀ i,0<w i := physicalPrior_pos hK hz
  have hc : ∀ j,0<currentFromPrior K w j := currentFromPrior_pos hK hw
  have hR := velocity_pos hc hp
  have hchi : 0≤4*chi K := mul_nonneg (by norm_num) (chi_pos hK).le
  have hidentity := exact_signed_trace_identity hK hdiag hw hp
  have hbound (j : Index) :
      velocity (currentFromPrior K w) previous j/(w j*dualSum K w j)*
        (w j*offSquared K w j-offSum K w j^2)≤4*chi K*velocity (currentFromPrior K w) previous j := by
    have hg := offSquared_coarse_bound hK hw (actual_prior_ratio hK hdiag hcrit hz) j
    have hd := dualSum_ge_prior hK hdiag hw j
    have hh : w j*offSquared K w j-offSum K w j^2≤4*chi K*(w j*dualSum K w j) := by
      have hg' := mul_le_mul_of_nonneg_left hg (hw j).le
      have hd' := mul_le_mul_of_nonneg_left hd (mul_nonneg hchi (hw j).le)
      nlinarith [sq_nonneg (offSum K w j)]
    have hdiv := (div_le_iff₀ (mul_pos (hw j) (dualSum_pos hK hw j))).2 hh
    calc
      _ = velocity (currentFromPrior K w) previous j*
          ((w j*offSquared K w j-offSum K w j^2)/(w j*dualSum K w j)) := by ring
      _ ≤velocity (currentFromPrior K w) previous j*(4*chi K) :=
        mul_le_mul_of_nonneg_left hdiv (hR j).le
      _ =_ := by ring
  have hs : (∑ j,velocity (currentFromPrior K w) previous j/(w j*dualSum K w j)*
        (w j*offSquared K w j-offSum K w j^2))≤
      4*chi K*velocityTrace (velocity (currentFromPrior K w) previous) := by
    calc
      _ ≤∑ j,4*chi K*velocity (currentFromPrior K w) previous j :=
        Finset.sum_le_sum (fun j _ => hbound j)
      _ =_ := by rw [←Finset.mul_sum]; rfl
  have hT := priorTrace_ge_velocity hK hdiag hw hp
  have hT' := mul_le_mul_of_nonneg_left hT hchi
  have hh : nextTrace K (currentFromPrior K w) previous≤(1+4*chi K)*priorTrace K w previous := by
    linarith
  exact hh

#print axioms actual_prior_ratio
#print axioms actual_trace_growth
end
end BDRS.DiagonalTrace
