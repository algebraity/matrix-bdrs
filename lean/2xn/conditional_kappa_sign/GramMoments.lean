import HankelAlgebra
import Mathlib.Analysis.Matrix.PosDef

namespace BDRS.ConditionalMoments
open Matrix
open scoped BigOperators ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

def moment (w k : J → ℝ) (n : ℕ) : ℝ := ∑ j,w j*(k j)^n
def monomialRows (k : J → ℝ) (q : ℕ) : Matrix J (Fin q) ℝ :=
  fun j r => (k j)^r.val
def gram (w k : J → ℝ) (q : ℕ) : Matrix (Fin q) (Fin q) ℝ :=
  fun r s => moment w k (r.val+s.val)

lemma gram_identity (w k : J → ℝ) (q : ℕ) :
    (monomialRows k q)ᴴ*Matrix.diagonal w*monomialRows k q=gram w k q := by
  classical
  rw [Matrix.mul_assoc]
  ext r s
  rw [Matrix.mul_apply]
  simp only [Matrix.diagonal_mul,Matrix.conjTranspose_apply,
    star_trivial,gram,moment,monomialRows]
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_add]
  ring

theorem gram_posSemidef {w k : J → ℝ} (hw : ∀ j,0≤w j) (q : ℕ) :
    (gram w k q).PosSemidef := by
  classical
  have hh := (Matrix.PosSemidef.diagonal hw).conjTranspose_mul_mul_same (monomialRows k q)
  rw [gram_identity] at hh
  exact hh

lemma gram_two_det (w k : J → ℝ) : (gram w k 2).det=minor (moment w k) 0 := by
  rw [Matrix.det_fin_two]
  unfold gram minor
  norm_num
  ring

lemma gram_three_det (w k : J → ℝ) : (gram w k 3).det=hankel (moment w k) := by
  rw [Matrix.det_fin_three]
  unfold gram hankel
  norm_num
  ring

theorem minor_nonneg {w k : J → ℝ} (hw : ∀ j,0≤w j) : 0≤minor (moment w k) 0 := by
  rw [←gram_two_det]
  exact (gram_posSemidef hw 2).det_nonneg

theorem hankel_nonneg {w k : J → ℝ} (hw : ∀ j,0≤w j) : 0≤hankel (moment w k) := by
  rw [←gram_three_det]
  exact (gram_posSemidef hw 3).det_nonneg

lemma monomialRows_two_apply (k : J → ℝ) (u : Fin 2 → ℝ) (j : J) :
    (monomialRows k 2 *ᵥ u) j=u 0+u 1*k j := by
  simp only [Matrix.mulVec,dotProduct,Fin.sum_univ_two,monomialRows,
    Fin.val_zero,Fin.val_one,pow_zero,pow_one,one_mul]
  ring

lemma monomialRows_three_apply (k : J → ℝ) (u : Fin 3 → ℝ) (j : J) :
    (monomialRows k 3 *ᵥ u) j=u 0+u 1*k j+u 2*(k j)^2 := by
  simp only [Matrix.mulVec,dotProduct,Fin.sum_univ_three,monomialRows,
    Fin.val_zero,Fin.val_one,Fin.val_two,pow_zero,pow_one,one_mul]
  ring

lemma monomialRows_two_injective {k : J → ℝ} {i j : J} (hij : k i≠k j) :
    Function.Injective (monomialRows k 2).mulVec := by
  intro u v huv
  have hi := congrFun huv i
  have hj := congrFun huv j
  rw [monomialRows_two_apply,monomialRows_two_apply] at hi hj
  have he : (k i-k j)*(u 1-v 1)=0 := by nlinarith
  have h1 : u 1=v 1 := sub_eq_zero.1 ((mul_eq_zero.1 he).resolve_left (sub_ne_zero.2 hij))
  have h0 : u 0=v 0 := by rw [h1] at hi; linarith
  funext r
  fin_cases r
  · exact h0
  · exact h1

lemma three_roots_zero {a b c u v w : ℝ} (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (ha : u+v*a+w*a^2=0) (hb : u+v*b+w*b^2=0) (hc : u+v*c+w*c^2=0) :
    u=0 ∧ v=0 ∧ w=0 := by
  have he1 : (a-b)*(v+w*(a+b))=0 := by nlinarith
  have he2 : (a-c)*(v+w*(a+c))=0 := by nlinarith
  have hl1 : v+w*(a+b)=0 := (mul_eq_zero.1 he1).resolve_left (sub_ne_zero.2 hab)
  have hl2 : v+w*(a+c)=0 := (mul_eq_zero.1 he2).resolve_left (sub_ne_zero.2 hac)
  have hw : w*(b-c)=0 := by nlinarith
  have hw0 : w=0 := (mul_eq_zero.1 hw).resolve_right (sub_ne_zero.2 hbc)
  have hv0 : v=0 := by simpa only [hw0,zero_mul,add_zero] using hl1
  have hu0 : u=0 := by simpa only [hv0,hw0,zero_mul,add_zero] using ha
  exact ⟨hu0,hv0,hw0⟩

lemma monomialRows_three_injective {k : J → ℝ} {i j l : J}
    (hij : k i≠k j) (hil : k i≠k l) (hjl : k j≠k l) :
    Function.Injective (monomialRows k 3).mulVec := by
  intro u v huv
  have hi := congrFun huv i
  have hj := congrFun huv j
  have hl := congrFun huv l
  rw [monomialRows_three_apply,monomialRows_three_apply] at hi hj hl
  obtain ⟨h0,h1,h2⟩ := three_roots_zero (u:=u 0-v 0) (v:=u 1-v 1) (w:=u 2-v 2)
    hij hil hjl (by nlinarith) (by nlinarith) (by nlinarith)
  funext r
  fin_cases r
  · exact sub_eq_zero.1 h0
  · exact sub_eq_zero.1 h1
  · exact sub_eq_zero.1 h2

theorem minor_pos {w k : J → ℝ} (hw : ∀ j,0<w j)
    (hrich : ∃ i j,k i≠k j) : 0<minor (moment w k) 0 := by
  classical
  obtain ⟨i,j,hij⟩ := hrich
  have hd := Matrix.PosDef.diagonal hw
  have hh := hd.conjTranspose_mul_mul_same (monomialRows_two_injective hij)
  rw [gram_identity] at hh
  rw [←gram_two_det]
  exact hh.det_pos

theorem hankel_pos {w k : J → ℝ} (hw : ∀ j,0<w j)
    (hrich : ∃ i j l,k i≠k j ∧ k i≠k l ∧ k j≠k l) :
    0<hankel (moment w k) := by
  classical
  obtain ⟨i,j,l,hij,hil,hjl⟩ := hrich
  have hd := Matrix.PosDef.diagonal hw
  have hh := hd.conjTranspose_mul_mul_same (monomialRows_three_injective hij hil hjl)
  rw [gram_identity] at hh
  rw [←gram_three_det]
  exact hh.det_pos

#print axioms gram_posSemidef
#print axioms minor_pos
#print axioms hankel_nonneg
#print axioms hankel_pos
end
end BDRS.ConditionalMoments
