import ShootingModel

namespace BDRS.Shooting
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

def selectorInt (c : Option H) (h : H) : ℤ := if c=some h then 1 else 0
@[simp] lemma selectorInt_cast (c : Option H) (h : H) : (selectorInt c h : ℝ) = selector c h := by
  unfold selectorInt selector
  split_ifs <;> norm_num

def centerInt (p : I → J → ℤ) (wa wb : I → ℤ) (cur prev : J → Option H)
    (next : Option H) (L : ℤ) (h : H) : ℤ :=
  (∑ i, (wb i-wa i)*(∑ j, p i j*(2*selectorInt (cur j) h-selectorInt (prev j) h)))-
    selectorInt next h*L^2

lemma row_center_integer (p : J → ℤ) (cur prev : J → Option H) (L : ℤ) (h : H) :
    rowDCenter (fun j => (p j : ℝ)/(L : ℝ)) cur prev h =
      ((∑ j, p j*(2*selectorInt (cur j) h-selectorInt (prev j) h) : ℤ) : ℝ)/(L : ℝ) := by
  unfold rowDCenter rawCenter
  push_cast
  simp only [selectorInt_cast]
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma mix_center_integer (p : I → J → ℤ) (w : I → ℤ) (cur prev : J → Option H)
    (L : ℤ) (h : H) :
    mixCenter (fun i j => (p i j : ℝ)/(L : ℝ)) (fun i => (w i : ℝ)/(L : ℝ)) cur prev h =
      -(((∑ i, w i*(∑ j, p i j*(2*selectorInt (cur j) h-selectorInt (prev j) h)) : ℤ) : ℝ)/(L : ℝ)^2) := by
  unfold mixCenter
  simp_rw [row_center_integer]
  push_cast
  congr 1
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- A dyadic center expression is exactly one integer polynomial divided by L². -/
theorem equationCenter_integer (p : I → J → ℤ) (wa wb : I → ℤ) (cur prev : J → Option H)
    (next : Option H) (L : ℤ) (h : H) (hL : (L : ℝ) ≠ 0) :
    equationCenter (fun i j => (p i j : ℝ)/(L : ℝ))
      (fun i => (wa i : ℝ)/(L : ℝ)) (fun i => (wb i : ℝ)/(L : ℝ)) cur prev next 1 h =
      (centerInt p wa wb cur prev next L h : ℝ)/(L : ℝ)^2 := by
  let d : I → ℤ := fun i => ∑ j, p i j*(2*selectorInt (cur j) h-selectorInt (prev j) h)
  have hn : (centerInt p wa wb cur prev next L h : ℝ) =
      (∑ i, (wb i : ℝ)*(d i : ℝ))-(∑ i, (wa i : ℝ)*(d i : ℝ))-
      (selectorInt next h : ℝ)*(L : ℝ)^2 := by
    change (((∑ i, (wb i-wa i)*d i)-selectorInt next h*L^2 : ℤ) : ℝ) = _
    push_cast
    simp_rw [sub_mul, Finset.sum_sub_distrib]
  unfold equationCenter
  rw [mix_center_integer, mix_center_integer, hn]
  dsimp only [d]
  push_cast
  simp only [selectorInt_cast]
  field_simp [hL]
  <;> ring

#print axioms equationCenter_integer
end
end BDRS.Shooting
