import LogPath
import NoPeriodThree
import MultiplicativeCycle

namespace BDRS.OutputLogConvexity
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.PosteriorOverlap BDRS.NoPeriodThree
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma weighted_log_mean {T : Type*} [Fintype T] {p v : T → ℝ} {a : ℝ}
    (hp : ∀ i, 0 < p i) (hv : ∀ i, 0 < v i) (ha : 0 < a)
    (hsum : ∑ i, p i = 1) (hmean : ∑ i, p i*v i = a) :
    (∑ i, p i*Real.log (v i)) ≤ Real.log a := by
  have h := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => mul_le_mul_of_nonneg_left (log_tangent ha (hv i)) (hp i).le)
  have hl : (∑ i, p i*(Real.log (v i)-Real.log a)) = (∑ i, p i*Real.log (v i))-Real.log a := by
    simp only [mul_sub,Finset.sum_sub_distrib,←Finset.sum_mul,hsum,one_mul]
  have hr : (∑ i, p i*((v i-a)/a)) = 0 := by
    calc
      (∑ i, p i*((v i-a)/a)) = ((∑ i, p i*v i)-a*(∑ i, p i))/a := by
        rw [Finset.mul_sum,←Finset.sum_sub_distrib,Finset.sum_div]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = 0 := by rw [hmean,hsum]; ring
  rw [hl,hr] at h
  linarith

lemma posterior_log_bound {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (j : J) :
    (∑ i, posterior r (rowProb K z) i j*Real.log (rowDen K z i/rowDen K w i)) ≤
      Real.log (colDen K r w j/colDen K r z j) := by
  have hD0 := colDen_pos hK hr hz j
  have hD1 := colDen_pos hK hr hw j
  have hA := rowProb_pos hK hz
  have hpostpos : ∀ i, 0 < posterior r (rowProb K z) i j := by
    intro i
    apply div_pos (mul_pos (hr i) (hA i j))
    exact Finset.sum_pos (fun l _ => mul_pos (hr l) (hA l j)) Finset.univ_nonempty
  have hmean : (∑ i, posterior r (rowProb K z) i j*(rowDen K z i/rowDen K w i)) =
      colDen K r w j/colDen K r z j := by
    change (∑ i, posterior r (rowProb K z) i j*(rowDen K z i/rowDen K w i)) =
      (∑ i, K i j*(r i/rowDen K w i))/colDen K r z j
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [posterior_rowProb hK hr hz]
    field_simp [ne_of_gt (rowDen_pos hK hz i),ne_of_gt (rowDen_pos hK hw i),ne_of_gt hD0]
    <;> ring
  exact weighted_log_mean hpostpos
    (fun i => div_pos (rowDen_pos hK hz i) (rowDen_pos hK hw i))
    (div_pos hD1 hD0) (posterior_sum hr hA j) hmean

lemma posterior_weight_identity {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (i : I) (j : J) :
    (z j*colDen K r z j)*posterior r (rowProb K z) i j = r i*rowProb K z i j := by
  rw [posterior_rowProb hK hr hz]
  unfold rowProb
  field_simp [ne_of_gt (rowDen_pos hK hz i),ne_of_gt (colDen_pos hK hr hz j)]
  <;> ring

/-- Actual sum-log matrix potential has a convex supporting inequality at output-log directions. -/
theorem output_log_support {K : I → J → ℝ} {r : I → ℝ} {c z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) ≤
      potential K r w-potential K r z := by
  have hsum := Finset.sum_le_sum (s := Finset.univ)
    (fun j _ => mul_le_mul_of_nonneg_left (posterior_log_bound hK hr hz hw j)
      (mul_pos (hz j) (colDen_pos hK hr hz j)).le)
  have hlhs : (∑ j, (z j*colDen K r z j)*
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
  rw [hlhs] at hsum
  have hneg : (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) =
      -(∑ j, (z j*colDen K r z j)*Real.log (colDen K r w j/colDen K r z j)) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    unfold sinkhorn
    rw [Real.log_div (ne_of_gt (hc j)) (ne_of_gt (colDen_pos hK hr hw j)),
      Real.log_div (ne_of_gt (hc j)) (ne_of_gt (colDen_pos hK hr hz j)),
      Real.log_div (ne_of_gt (colDen_pos hK hr hw j)) (ne_of_gt (colDen_pos hK hr hz j))]
    ring
  rw [hneg]
  linarith

lemma gradient_weight_mass {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) :
    (∑ j, z j*colDen K r z j) = ∑ i, r i :=
  marginal_mass_identity (fun i => ne_of_gt (rowDen_pos hK hz i))

theorem output_log_orbit_support {K : I → J → ℝ} {r : I → ℝ} {c z w q u : J → ℝ}
    {lam eta : ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (hq : ∀ j, 0 < q j) (hu : ∀ j, 0 < u j)
    (hlam : 0 < lam) (heta : 0 < eta)
    (hSz : ∀ j, sinkhorn K r c z j = lam*q j) (hSw : ∀ j, sinkhorn K r c w j = eta*u j) :
    (∑ i, r i)*Real.log (eta/lam)+
      (∑ j, (z j*colDen K r z j)*Real.log (u j/q j)) ≤ potential K r w-potential K r z := by
  have h := output_log_support hK hr hc hz hw
  have hlog : ∀ j, Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j) =
      Real.log (eta/lam)+Real.log (u j/q j) := by
    intro j
    rw [hSw,hSz,Real.log_mul (ne_of_gt heta) (ne_of_gt (hu j)),
      Real.log_mul (ne_of_gt hlam) (ne_of_gt (hq j)),
      Real.log_div (ne_of_gt heta) (ne_of_gt hlam),Real.log_div (ne_of_gt (hu j)) (ne_of_gt (hq j))]
    ring
  have heq : (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) =
      (∑ i, r i)*Real.log (eta/lam)+(∑ j, (z j*colDen K r z j)*Real.log (u j/q j)) := by
    simp_rw [hlog,mul_add,Finset.sum_add_distrib]
    rw [←Finset.sum_mul,gradient_weight_mass hK hz]
  rwa [heq] at h

lemma relative_log_ratio_nonneg {T : Type*} [Fintype T] {a b : T → ℝ}
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hmass : ∑ j, a j = ∑ j, b j) :
    0 ≤ ∑ j, a j*Real.log (a j/b j) := by
  have hterms : ∀ j, a j*(Real.log (b j)-Real.log (a j)) ≤ b j-a j := by
    intro j
    have hh := mul_le_mul_of_nonneg_left (log_tangent (ha j) (hb j)) (ha j).le
    convert hh using 1
    field_simp [ne_of_gt (ha j)]
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun j _ => hterms j)
  rw [Finset.sum_sub_distrib,hmass,sub_self] at hsum
  have hid : (∑ j, a j*Real.log (a j/b j)) = -(∑ j, a j*(Real.log (b j)-Real.log (a j))) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rw [Real.log_div (ne_of_gt (ha j)) (ne_of_gt (hb j))]
    ring
  rw [hid]
  linarith

/-- The output-log lower support dominates the ordinary input-log lower support. -/
theorem output_support_dominates_input {K : I → J → ℝ} {r : I → ℝ} {c z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    (∑ j, (z j*colDen K r z j)*(Real.log (w j)-Real.log (z j))) ≤
    (∑ j, (z j*colDen K r z j)*
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))) := by
  have hDz := colDen_pos hK hr hz
  have hDw := colDen_pos hK hr hw
  have hmass : (∑ j, z j*colDen K r z j) = ∑ j, w j*colDen K r w j :=
    (gradient_weight_mass hK hz).trans (gradient_weight_mass hK hw).symm
  have hent := relative_log_ratio_nonneg
    (fun j => mul_pos (hz j) (hDz j)) (fun j => mul_pos (hw j) (hDw j)) hmass
  have hid : ∀ j, Real.log ((z j*colDen K r z j)/(w j*colDen K r w j)) =
      (Real.log (sinkhorn K r c w j)-Real.log (sinkhorn K r c z j))-
      (Real.log (w j)-Real.log (z j)) := by
    intro j
    unfold sinkhorn
    rw [Real.log_div (ne_of_gt (mul_pos (hz j) (hDz j))) (ne_of_gt (mul_pos (hw j) (hDw j))),
      Real.log_mul (ne_of_gt (hz j)) (ne_of_gt (hDz j)),Real.log_mul (ne_of_gt (hw j)) (ne_of_gt (hDw j)),
      Real.log_div (ne_of_gt (hc j)) (ne_of_gt (hDw j)),Real.log_div (ne_of_gt (hc j)) (ne_of_gt (hDz j))]
    ring
  simp_rw [hid,mul_sub,Finset.sum_sub_distrib] at hent
  simp only [mul_sub,Finset.sum_sub_distrib]
  linarith

lemma transition_mass_identity {K : I → J → ℝ} {r : I → ℝ} {c z q : J → ℝ} {lam : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hq : ∀ j, 0 < q j) (hlam : 0 < lam)
    (hS : ∀ j, sinkhorn K r c z j = lam*q j) :
    (∑ j, c j*z j/q j) = lam*(∑ i, r i) := by
  have hD := BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz hq hlam hS
  calc
    (∑ j, c j*z j/q j) = ∑ j, lam*(z j*colDen K r z j) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [hD]
      field_simp [ne_of_gt (hq j),ne_of_gt hlam]
      <;> ring
    _ = lam*(∑ i, r i) := by rw [←Finset.mul_sum,gradient_weight_mass hK hz]

/-- Pure rational orbit data determine the output-log support constants; only the potential values remain. -/
theorem output_log_data_support {K : I → J → ℝ} {r : I → ℝ} {c z w q u : J → ℝ}
    {lam eta : ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (hq : ∀ j, 0 < q j) (hu : ∀ j, 0 < u j)
    (hlam : 0 < lam) (heta : 0 < eta)
    (hSz : ∀ j, sinkhorn K r c z j = lam*q j) (hSw : ∀ j, sinkhorn K r c w j = eta*u j) :
    Real.log ((∑ j, c j*w j/u j)/(∑ j, c j*z j/q j))+
      (∑ j, ((c j*z j/q j)/(∑ h, c h*z h/q h))*Real.log (u j/q j)) ≤
      (potential K r w-potential K r z)/(∑ i, r i) := by
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hCz := transition_mass_identity hK hr hz hq hlam hSz
  have hCw := transition_mass_identity hK hr hw hu heta hSw
  have hD := BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz hq hlam hSz
  have hratio : (∑ j, c j*w j/u j)/(∑ j, c j*z j/q j) = eta/lam := by
    rw [hCz,hCw]
    field_simp [ne_of_gt hR,ne_of_gt hlam]
  have hweight : ∀ j, ((c j*z j/q j)/(∑ h, c h*z h/q h))*(∑ i, r i) = z j*colDen K r z j := by
    intro j
    rw [hCz,hD]
    field_simp [ne_of_gt hR,ne_of_gt hlam,ne_of_gt (hq j)]
    <;> ring
  apply (le_div_iff₀ hR).2
  have hrewrite :
      (Real.log ((∑ j, c j*w j/u j)/(∑ j, c j*z j/q j))+
        (∑ j, ((c j*z j/q j)/(∑ h, c h*z h/q h))*Real.log (u j/q j)))*(∑ i, r i) =
      (∑ i, r i)*Real.log (eta/lam)+(∑ j, (z j*colDen K r z j)*Real.log (u j/q j)) := by
    rw [hratio,add_mul,Finset.sum_mul]
    congr 1
    · ring
    · apply Finset.sum_congr rfl
      intro j _
      rw [show ((c j*z j/q j)/(∑ h, c h*z h/q h))*Real.log (u j/q j)*(∑ i, r i) =
        (((c j*z j/q j)/(∑ h, c h*z h/q h))*(∑ i, r i))*Real.log (u j/q j) by ring]
      rw [hweight]
  rw [hrewrite]
  exact output_log_orbit_support hK hr hc hz hw hq hu hlam heta hSz hSw

#print axioms output_log_data_support
#print axioms output_log_orbit_support
#print axioms output_support_dominates_input
#print axioms output_log_support
end
end BDRS.OutputLogConvexity
