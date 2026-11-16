import NoPeriodTwo
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace BDRS.NoPeriodThree
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def potential (K : I → J → ℝ) (r : I → ℝ) (z : J → ℝ) : ℝ :=
  ∑ i, r i*Real.log (rowDen K z i)

lemma log_tangent {u v : ℝ} (hu : 0 < u) (hv : 0 < v) :
    Real.log v-Real.log u ≤ (v-u)/u := by
  have h := Real.log_le_sub_one_of_pos (div_pos hv hu)
  rw [Real.log_div (ne_of_gt hv) (ne_of_gt hu)] at h
  have he : v/u-1 = (v-u)/u := by field_simp [ne_of_gt hu]
  rwa [he] at h

lemma potential_tangent {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    potential K r w-potential K r z ≤ ∑ j, colDen K r z j*(w j-z j) := by
  have he : (∑ j, colDen K r z j*(w j-z j)) =
      ∑ i, r i*(rowDen K w i-rowDen K z i)/rowDen K z i := by
    unfold colDen
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    calc
      (∑ j, K i j*(r i/rowDen K z i)*(w j-z j)) =
          (r i/rowDen K z i)*(rowDen K w i-rowDen K z i) := by
        unfold rowDen
        rw [←Finset.sum_sub_distrib,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by ring
  rw [he]
  unfold potential
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_le_sum
  intro i _
  have h := mul_le_mul_of_nonneg_left (log_tangent (rowDen_pos hK hz i) (rowDen_pos hK hw i)) (hr i).le
  convert h using 1 <;> ring

def gap (a b d : ℝ) : ℝ := a^3+b^3+d^3-a^2*b-b^2*d-d^2*a
lemma gap_sos (a b d : ℝ) : 3*gap a b d =
    (a-b)^2*(2*a+b)+(b-d)^2*(2*b+d)+(d-a)^2*(2*d+a) := by unfold gap; ring
lemma gap_nonneg {a b d : ℝ} (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) : 0 ≤ gap a b d := by
  have h := gap_sos a b d
  have h1 : 0 ≤ (a-b)^2*(2*a+b) := by positivity
  have h2 : 0 ≤ (b-d)^2*(2*b+d) := by positivity
  have h3 : 0 ≤ (d-a)^2*(2*d+a) := by positivity
  linarith
lemma gap_zero {a b d : ℝ} (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (hg : gap a b d = 0) : a = b ∧ b = d := by
  have h := gap_sos a b d
  rw [hg] at h
  have h1 : 0 ≤ (a-b)^2*(2*a+b) := by positivity
  have h2 : 0 ≤ (b-d)^2*(2*b+d) := by positivity
  have h3 : 0 ≤ (d-a)^2*(2*d+a) := by positivity
  have he1 : (a-b)^2 = 0 := by
    have hh : (a-b)^2*(2*a+b) = 0 := by linarith
    exact (mul_eq_zero.1 hh).resolve_right (ne_of_gt (by positivity))
  have he2 : (b-d)^2 = 0 := by
    have hh : (b-d)^2*(2*b+d) = 0 := by linarith
    exact (mul_eq_zero.1 hh).resolve_right (ne_of_gt (by positivity))
  constructor <;> nlinarith [sq_nonneg (a-b),sq_nonneg (b-d)]

lemma balanced_three_cycle_constant {K : I → J → ℝ} {r : I → ℝ} {c a b d : J → ℝ} {L : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hd : ∀ j, 0 < d j) (hL : 0 < L)
    (hSa : ∀ j, sinkhorn K r c (fun j => (a j)^2/d j) j = L*b j)
    (hSb : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = L*d j)
    (hSd : ∀ j, sinkhorn K r c (fun j => (d j)^2/b j) j = L*a j) : a = b ∧ b = d := by
  let z0 : J → ℝ := fun j => (a j)^2/d j
  let z1 : J → ℝ := fun j => (b j)^2/a j
  let z2 : J → ℝ := fun j => (d j)^2/b j
  have hz0 : ∀ j, 0 < z0 j := fun j => div_pos (sq_pos_of_pos (ha j)) (hd j)
  have hz1 : ∀ j, 0 < z1 j := fun j => div_pos (sq_pos_of_pos (hb j)) (ha j)
  have hz2 : ∀ j, 0 < z2 j := fun j => div_pos (sq_pos_of_pos (hd j)) (hb j)
  have ht0 := potential_tangent hK hr hz0 hz1
  have ht1 := potential_tangent hK hr hz1 hz2
  have ht2 := potential_tangent hK hr hz2 hz0
  have hcyc : 0 ≤ ∑ j, (colDen K r z0 j*(z1 j-z0 j)+colDen K r z1 j*(z2 j-z1 j)+
      colDen K r z2 j*(z0 j-z2 j)) := by
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib]
    linarith
  have hD0 := colDen_of_sinkhorn hK hr hz0 hb hL hSa
  have hD1 := colDen_of_sinkhorn hK hr hz1 hd hL hSb
  have hD2 := colDen_of_sinkhorn hK hr hz2 ha hL hSd
  simp only [hD0,hD1,hD2] at hcyc
  have hid : ∀ j, c j/(L*b j)*(z1 j-z0 j)+c j/(L*d j)*(z2 j-z1 j)+
      c j/(L*a j)*(z0 j-z2 j) = -c j*gap (a j) (b j) (d j)/(L*a j*b j*d j) := by
    intro j
    dsimp [z0,z1,z2,gap]
    field_simp [ne_of_gt (ha j),ne_of_gt (hb j),ne_of_gt (hd j),ne_of_gt hL]
    <;> ring
  simp only [hid] at hcyc
  have hnonneg : ∀ j ∈ (Finset.univ : Finset J),
      0 ≤ c j*gap (a j) (b j) (d j)/(L*a j*b j*d j) := by
    intro j _
    exact div_nonneg (mul_nonneg (hc j).le (gap_nonneg (ha j) (hb j) (hd j)))
      (mul_pos (mul_pos (mul_pos hL (ha j)) (hb j)) (hd j)).le
  have hsumzero : (∑ j, c j*gap (a j) (b j) (d j)/(L*a j*b j*d j)) = 0 := by
    have hsum := Finset.sum_nonneg hnonneg
    have hneg : (∑ j, -c j*gap (a j) (b j) (d j)/(L*a j*b j*d j)) =
        -(∑ j, c j*gap (a j) (b j) (d j)/(L*a j*b j*d j)) := by
      rw [←Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [hneg] at hcyc
    linarith
  have heach := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).1 hsumzero
  have hgap : ∀ j, gap (a j) (b j) (d j) = 0 := by
    intro j
    have he := heach j (Finset.mem_univ _)
    have hn : L*a j*b j*d j ≠ 0 := ne_of_gt (mul_pos (mul_pos (mul_pos hL (ha j)) (hb j)) (hd j))
    have hh := (div_eq_zero_iff).1 he
    have hz : c j*gap (a j) (b j) (d j) = 0 := hh.resolve_right hn
    exact (mul_eq_zero.1 hz).resolve_left (ne_of_gt (hc j))
  constructor
  · funext j
    exact (gap_zero (ha j) (hb j) (hd j) (hgap j)).1
  · funext j
    exact (gap_zero (ha j) (hb j) (hd j) (hgap j)).2

lemma positive_cubic_scale {x : ℝ} (hx : 0 < x) : ∃ a : ℝ, 0 < a ∧ a^3*x = 1 := by
  let a : ℝ := (1/x)^(1/3:ℝ)
  have hp : 0 < 1/x := one_div_pos.2 hx
  have ha : 0 < a := Real.rpow_pos_of_pos hp _
  have hcube : a^3 = 1/x := by
    dsimp [a]
    have h := Real.rpow_mul hp.le (1/3:ℝ) 3
    norm_num at h
    simpa only [one_div] using h.symm
  refine ⟨a,ha,?_⟩
  rw [hcube]
  field_simp [ne_of_gt hx]

theorem no_projective_three_cycle {K : I → J → ℝ} {r : I → ℝ} {c a b d : J → ℝ}
    {lam eta theta : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hd : ∀ j, 0 < d j)
    (hlam : 0 < lam) (heta : 0 < eta) (htheta : 0 < theta)
    (hSa : ∀ j, sinkhorn K r c (fun j => (a j)^2/d j) j = lam*b j)
    (hSb : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = eta*d j)
    (hSd : ∀ j, sinkhorn K r c (fun j => (d j)^2/b j) j = theta*a j) :
    ∃ t u : ℝ, 0 < t ∧ 0 < u ∧ (∀ j, a j = t*b j) ∧ (∀ j, b j = u*d j) := by
  obtain ⟨α,hα,hα3⟩ := positive_cubic_scale hlam
  obtain ⟨β,hβ,hβ3⟩ := positive_cubic_scale heta
  obtain ⟨γ,hγ,hγ3⟩ := positive_cubic_scale htheta
  let A : J → ℝ := fun j => α*a j
  let B : J → ℝ := fun j => β*b j
  let D : J → ℝ := fun j => γ*d j
  let L : ℝ := 1/(α*β*γ)
  have hA : ∀ j, 0 < A j := fun j => mul_pos hα (ha j)
  have hB : ∀ j, 0 < B j := fun j => mul_pos hβ (hb j)
  have hD : ∀ j, 0 < D j := fun j => mul_pos hγ (hd j)
  have hL : 0 < L := one_div_pos.2 (mul_pos (mul_pos hα hβ) hγ)
  have hz0 : ∀ j, 0 < (a j)^2/d j := fun j => div_pos (sq_pos_of_pos (ha j)) (hd j)
  have hz1 : ∀ j, 0 < (b j)^2/a j := fun j => div_pos (sq_pos_of_pos (hb j)) (ha j)
  have hz2 : ∀ j, 0 < (d j)^2/b j := fun j => div_pos (sq_pos_of_pos (hd j)) (hb j)
  have h1 : ∀ j, sinkhorn K r c (fun j => (A j)^2/D j) j = L*B j := by
    intro j
    have he : (fun j => (A j)^2/D j) = (fun j => (α^2/γ)*((a j)^2/d j)) := by
      funext j
      dsimp [A,D]
      field_simp [ne_of_gt hγ,ne_of_gt (hd j)]
      <;> ring
    rw [he,sinkhorn_homogeneous (ne_of_gt (div_pos (sq_pos_of_pos hα) hγ))
      (fun i => ne_of_gt (rowDen_pos hK hz0 i)) (fun j => ne_of_gt (colDen_pos hK hr hz0 j)),hSa]
    dsimp [L,B]
    field_simp [ne_of_gt hα,ne_of_gt hβ,ne_of_gt hγ]
    have hh := congrArg (fun v : ℝ => v*b j) hα3
    nlinarith [hh]
  have h2 : ∀ j, sinkhorn K r c (fun j => (B j)^2/A j) j = L*D j := by
    intro j
    have he : (fun j => (B j)^2/A j) = (fun j => (β^2/α)*((b j)^2/a j)) := by
      funext j
      dsimp [B,A]
      field_simp [ne_of_gt hα,ne_of_gt (ha j)]
      <;> ring
    rw [he,sinkhorn_homogeneous (ne_of_gt (div_pos (sq_pos_of_pos hβ) hα))
      (fun i => ne_of_gt (rowDen_pos hK hz1 i)) (fun j => ne_of_gt (colDen_pos hK hr hz1 j)),hSb]
    dsimp [L,D]
    field_simp [ne_of_gt hα,ne_of_gt hβ,ne_of_gt hγ]
    have hh := congrArg (fun v : ℝ => v*d j) hβ3
    nlinarith [hh]
  have h3 : ∀ j, sinkhorn K r c (fun j => (D j)^2/B j) j = L*A j := by
    intro j
    have he : (fun j => (D j)^2/B j) = (fun j => (γ^2/β)*((d j)^2/b j)) := by
      funext j
      dsimp [D,B]
      field_simp [ne_of_gt hβ,ne_of_gt (hb j)]
      <;> ring
    rw [he,sinkhorn_homogeneous (ne_of_gt (div_pos (sq_pos_of_pos hγ) hβ))
      (fun i => ne_of_gt (rowDen_pos hK hz2 i)) (fun j => ne_of_gt (colDen_pos hK hr hz2 j)),hSd]
    dsimp [L,A]
    field_simp [ne_of_gt hα,ne_of_gt hβ,ne_of_gt hγ]
    have hh := congrArg (fun v : ℝ => v*a j) hγ3
    nlinarith [hh]
  have heq := balanced_three_cycle_constant hK hr hc hA hB hD hL h1 h2 h3
  refine ⟨β/α,γ/β,div_pos hβ hα,div_pos hγ hβ,?_,?_⟩
  · intro j
    have hh : α*a j = β*b j := congrFun heq.1 j
    field_simp [ne_of_gt hα]
    nlinarith [hh]
  · intro j
    have hh : β*b j = γ*d j := congrFun heq.2 j
    field_simp [ne_of_gt hβ]
    nlinarith [hh]

#print axioms no_projective_three_cycle
end
end BDRS.NoPeriodThree
