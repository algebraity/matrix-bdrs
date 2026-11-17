import Mathlib.Tactic

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section

def modeEnergy0 (l x y : ℝ) : ℝ := x^2-2*l*x*y+l*y^2
def modeEnergy (l d x y : ℝ) : ℝ := modeEnergy0 l x y+d*y^2

lemma modeEnergy0_square_identity (l x y : ℝ) :
    modeEnergy0 l x y=(1-l)*x^2+l*(x-y)^2 := by
  unfold modeEnergy0
  ring

lemma modeEnergy0_lower {l mu x y : ℝ} (hl : 0≤l) (hlmu : l≤mu) :
    (1-mu)*x^2≤modeEnergy0 l x y := by
  rw [modeEnergy0_square_identity]
  nlinarith [mul_nonneg hl (sq_nonneg (x-y)),mul_nonneg (sub_nonneg.2 hlmu) (sq_nonneg x)]

lemma modeEnergy0_nonneg {l x y : ℝ} (hl : 0≤l) (hl1 : l≤1) :
    0≤modeEnergy0 l x y := by
  rw [modeEnergy0_square_identity]
  positivity

lemma modeEnergy0_actual_linear_step (l x y : ℝ) :
    modeEnergy0 l (2*l*x-l*y) x=l*modeEnergy0 l x y := by
  unfold modeEnergy0
  ring

/-- Uniform local contraction for one real self-adjoint mode; l=0 is included. -/
theorem modeEnergy_contract {l mu rho d x y : ℝ}
    (hl : 0≤l) (hlmu : l≤mu) (hmu1 : mu<1) (hmurho : mu<rho)
    (hd : 0≤d) (hdb : d≤(rho-mu)*(1-mu)) :
    modeEnergy l d (2*l*x-l*y) x≤rho*modeEnergy l d x y := by
  have hl1 : l≤1 := hlmu.trans hmu1.le
  have he0 := modeEnergy0_nonneg (x:=x) (y:=y) hl hl1
  have hlow := modeEnergy0_lower (x:=x) (y:=y) hl hlmu
  have hdx : d*x^2≤(rho-mu)*modeEnergy0 l x y := by
    calc
      d*x^2≤((rho-mu)*(1-mu))*x^2 := mul_le_mul_of_nonneg_right hdb (sq_nonneg x)
      _ =(rho-mu)*((1-mu)*x^2) := by ring
      _ ≤(rho-mu)*modeEnergy0 l x y :=
        mul_le_mul_of_nonneg_left hlow (sub_nonneg.2 hmurho.le)
  have hrho : 0≤rho := (hl.trans hlmu).trans hmurho.le
  unfold modeEnergy
  rw [modeEnergy0_actual_linear_step]
  calc
    l*modeEnergy0 l x y+d*x^2≤mu*modeEnergy0 l x y+d*x^2 :=
      by linarith [mul_le_mul_of_nonneg_right hlmu he0]
    _ ≤mu*modeEnergy0 l x y+(rho-mu)*modeEnergy0 l x y := by linarith
    _ =rho*modeEnergy0 l x y := by ring
    _ ≤rho*(modeEnergy0 l x y+d*y^2) := mul_le_mul_of_nonneg_left
      (le_add_of_nonneg_right (mul_nonneg hd (sq_nonneg y))) hrho

lemma modeEnergy_coordinate_square (l d x y : ℝ) :
    modeEnergy l d x y=(x-l*y)^2+(l*(1-l)+d)*y^2 := by
  unfold modeEnergy modeEnergy0
  ring

theorem modeEnergy_positive {l mu d x y : ℝ} (hl : 0≤l) (hlmu : l≤mu)
    (hmu1 : mu<1) (hd : 0<d) (hne : x≠0 ∨ y≠0) : 0<modeEnergy l d x y := by
  have hlow := modeEnergy0_lower (x:=x) (y:=y) hl hlmu
  have hzero := modeEnergy0_nonneg (x:=x) (y:=y) hl (hlmu.trans hmu1.le)
  unfold modeEnergy
  rcases hne with hx|hy
  · have hpos := mul_pos (sub_pos.2 hmu1) (sq_pos_of_ne_zero hx)
    nlinarith [mul_nonneg hd.le (sq_nonneg y)]
  · have hpos := mul_pos hd (sq_pos_of_ne_zero hy)
    linarith

def modalEnergy {N : Type*} [Fintype N] (l : N → ℝ) (d : ℝ)
    (p : (N → ℝ) × (N → ℝ)) : ℝ := ∑ i,modeEnergy (l i) d (p.1 i) (p.2 i)

def modalPairStep {N : Type*} (l : N → ℝ)
    (p : (N → ℝ) × (N → ℝ)) : (N → ℝ) × (N → ℝ) :=
  (fun i => 2*l i*p.1 i-l i*p.2 i,p.1)

theorem modalEnergy_contract {N : Type*} [Fintype N] {l : N → ℝ} {mu rho d : ℝ}
    (hl : ∀ i,0≤l i) (hlmu : ∀ i,l i≤mu) (hmu1 : mu<1) (hmurho : mu<rho)
    (hd : 0≤d) (hdb : d≤(rho-mu)*(1-mu)) (p : (N → ℝ) × (N → ℝ)) :
    modalEnergy l d (modalPairStep l p)≤rho*modalEnergy l d p := by
  unfold modalEnergy modalPairStep
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun i _ => modeEnergy_contract (hl i) (hlmu i) hmu1 hmurho hd hdb)

#print axioms modeEnergy_contract
#print axioms modeEnergy_positive
#print axioms modalEnergy_contract
end
end BDRS.RankTwoNeighborhood
