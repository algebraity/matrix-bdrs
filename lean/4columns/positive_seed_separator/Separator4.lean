import Cycle

namespace BDRS.Separator4
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev C4 := Fin 4
def Z : C4 → ℝ := ![512,2048,1,16]
def y : C4 → ℝ := ![-1,1,64,-1]
def p : C4 → ℝ := ![1024/2305,1024/2305,1/2305,256/2305]
def q : C4 → ℝ := ![8,32,16,1]
def z : C4 → ℝ := ![64,256,1/8,2]
def alpha : ℝ := 2305/512
def L (s : C4 → ℝ) (i : C4) : ℝ := ∑ j, Z j*s (j-i)
def N (s : C4 → ℝ) (i : C4) : ℝ := ∑ j, y j*Z j*s (j-i)
def P (s : C4 → ℝ) : ℝ :=
  N s 0*L s 1*L s 2*L s 3+N s 1*L s 0*L s 2*L s 3+
  N s 2*L s 0*L s 1*L s 3+N s 3*L s 0*L s 1*L s 2
def response (s : C4 → ℝ) (j : C4) : ℝ :=
  Z j/4*∑ i, s (j-i)/L s i
def separator (v : C4 → ℝ) : ℝ := -v 0+v 1+64*v 2-v 3

lemma Z_pos (j : C4) : 0 < Z j := by fin_cases j <;> norm_num [Z]
lemma L_pos {s : C4 → ℝ} (hs : ∀ j, 0 < s j) (i : C4) : 0 < L s i :=
  Finset.sum_pos (fun j _ => mul_pos (Z_pos j) (hs (j-i))) Finset.univ_nonempty
lemma polynomial_identity (s : C4 → ℝ) : P s =
    1056964608*(s 3)^4 +
    423100416*(s 2)^1*(s 3)^3 +
    122451787776*(s 2)^2*(s 3)^2 +
    37649104896*(s 2)^3*(s 3)^1 +
    1056964608*(s 2)^4 +
    122418757632*(s 1)^1*(s 3)^3 +
    8862801942528*(s 1)^1*(s 2)^1*(s 3)^2 +
    287553223680*(s 1)^1*(s 2)^2*(s 3)^1 +
    423100416*(s 1)^1*(s 2)^3 +
    2390785536*(s 1)^2*(s 3)^2 +
    26607619056*(s 1)^2*(s 2)^1*(s 3)^1 +
    122451787776*(s 1)^2*(s 2)^2 +
    122418757632*(s 1)^3*(s 3)^1 +
    37649104896*(s 1)^3*(s 2)^1 +
    1056964608*(s 1)^4 +
    37649104896*(s 0)^1*(s 3)^3 +
    287553223680*(s 0)^1*(s 2)^1*(s 3)^2 +
    26607619056*(s 0)^1*(s 2)^2*(s 3)^1 +
    122418757632*(s 0)^1*(s 2)^3 +
    26607619056*(s 0)^1*(s 1)^1*(s 3)^2 +
    70583607099648*(s 0)^1*(s 1)^1*(s 2)^1*(s 3)^1 +
    8862801942528*(s 0)^1*(s 1)^1*(s 2)^2 +
    8862801942528*(s 0)^1*(s 1)^2*(s 3)^1 +
    287553223680*(s 0)^1*(s 1)^2*(s 2)^1 +
    423100416*(s 0)^1*(s 1)^3 +
    122451787776*(s 0)^2*(s 3)^2 +
    8862801942528*(s 0)^2*(s 2)^1*(s 3)^1 +
    2390785536*(s 0)^2*(s 2)^2 +
    287553223680*(s 0)^2*(s 1)^1*(s 3)^1 +
    26607619056*(s 0)^2*(s 1)^1*(s 2)^1 +
    122451787776*(s 0)^2*(s 1)^2 +
    423100416*(s 0)^3*(s 3)^1 +
    122418757632*(s 0)^3*(s 2)^1 +
    37649104896*(s 0)^3*(s 1)^1 +
    1056964608*(s 0)^4 := by
  norm_num [P,N,L,Z,y,Fin.sum_univ_succ]
  simp only [show (-1:C4) = 3 by decide,show (-2:C4) = 2 by decide,show (-3:C4) = 1 by decide]
  ring

lemma polynomial_pos {s : C4 → ℝ} (hs : ∀ j, 0 < s j) : 0 < P s := by
  rw [polynomial_identity]
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  have h3 := hs 3
  positivity

lemma denominator_identity {s : C4 → ℝ} (hs : ∀ j, 0 < s j) :
    4*separator (response s)*(L s 0*L s 1*L s 2*L s 3) = P s := by
  have h0 := ne_of_gt (L_pos hs 0)
  have h1 := ne_of_gt (L_pos hs 1)
  have h2 := ne_of_gt (L_pos hs 2)
  have h3 := ne_of_gt (L_pos hs 3)
  norm_num [separator,response,P,N,Z,y,Fin.sum_univ_succ]
  simp only [show (-1:C4) = 3 by decide,show (-2:C4) = 2 by decide,show (-3:C4) = 1 by decide]
  field_simp [h0,h1,h2,h3]
  ring

lemma response_separator_pos {s : C4 → ℝ} (hs : ∀ j, 0 < s j) :
    0 < separator (response s) := by
  have hpoly := polynomial_pos hs
  have hidentity := denominator_identity hs
  have hprod : 0 < L s 0*L s 1*L s 2*L s 3 := by
    have h0 := L_pos hs 0
    have h1 := L_pos hs 1
    have h2 := L_pos hs 2
    have h3 := L_pos hs 3
    positivity
  have hmul : 0 < 4*separator (response s) := by
    apply (mul_pos_iff_of_pos_right hprod).1
    rw [hidentity]
    exact hpoly
  linarith

lemma target_separator : separator p = -192/2305 := by norm_num [separator,p]
lemma Z_scale (j : C4) : Z j = 8*z j := by fin_cases j <;> norm_num [Z,z]
lemma z_from_q (j : C4) : z j = (q (j+1))^2/q (j+2) := by
  fin_cases j <;> norm_num [z,q]
lemma target_relation (j : C4) : p j/Z j = (1/4)/(8*alpha*q j) := by
  fin_cases j <;> norm_num [p,Z,alpha,q]

theorem no_positive_seed_mixture {I : Type*} [Fintype I] [Nonempty I]
    (w : I → ℝ) (s : I → C4 → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∀ i j, 0 < s i j) :
    ¬ (∀ j, ∑ i, w i*response (s i) j = p j) := by
  intro hmatch
  have hpos : 0 < ∑ i, w i*separator (response (s i)) :=
    Finset.sum_pos (fun i _ => mul_pos (hw i) (response_separator_pos (hs i))) Finset.univ_nonempty
  have hlinear : (∑ i, w i*separator (response (s i))) =
      separator (fun j => ∑ i, w i*response (s i) j) := by
    simp only [separator,mul_sub,mul_add,mul_neg,Finset.sum_sub_distrib,
      Finset.sum_add_distrib,Finset.sum_neg_distrib]
    rw [Finset.mul_sum]
    apply congrArg₂ (fun a b : ℝ => a-b) _ rfl
    ring
  have hfun : (fun j => ∑ i, w i*response (s i) j) = p := funext hmatch
  rw [hfun,target_separator] at hlinear
  linarith

open BDRS.Cycle

def circulantK {I : Type*} (s : I → C4 → ℝ) (i : I × C4) (j : C4) : ℝ := s i.1 (j-i.2)
def blockR {I : Type*} (w : I → ℝ) (i : I × C4) : ℝ := w i.1/4
def uniformC (_ : C4) : ℝ := 1/4

lemma colDen_mixture {I : Type*} [Fintype I] [Nonempty I]
    (w : I → ℝ) (s : I → C4 → ℝ) (hs : ∀ i j, 0 < s i j) (j : C4) :
    colDen (circulantK s) (blockR w) Z j = (∑ i, w i*response (s i) j)/Z j := by
  unfold colDen
  rw [Fintype.sum_prod_type,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  unfold response
  rw [←mul_assoc,Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro h _
  have hL : rowDen (circulantK s) Z (i,h) = L (s i) h := by
    unfold rowDen L
    apply Finset.sum_congr rfl
    intro j _
    dsimp [circulantK]
    ring
  rw [hL]
  change s i (j-h)*(w i/4/L (s i) h) = (w i*(Z j/4)*(s i (j-h)/L (s i) h))/Z j
  field_simp [ne_of_gt (Z_pos j),ne_of_gt (L_pos (hs i) h)]
  <;> ring

theorem no_circulant_sinkhorn_relation {I : Type*} [Fintype I] [Nonempty I]
    (w : I → ℝ) (s : I → C4 → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∀ i j, 0 < s i j) :
    ¬ (∀ j, sinkhorn (circulantK s) (blockR w) uniformC Z j = 8*alpha*q j) := by
  intro horbit
  apply no_positive_seed_mixture w s hw hs
  intro j
  have hK : ∀ (i : I × C4) (j : C4), 0 < circulantK s i j := fun i j => hs i.1 (j-i.2)
  have hr : ∀ (i : I × C4), 0 < blockR w i := fun i => div_pos (hw i.1) (by norm_num)
  have hden : 0 < colDen (circulantK s) (blockR w) Z j :=
    colDen_pos hK hr Z_pos j
  have hmass : (∑ i, w i*response (s i) j) =
      Z j*colDen (circulantK s) (blockR w) Z j := by
    rw [colDen_mixture w s hs]
    field_simp [ne_of_gt (Z_pos j)]
  have hq : 0 < q j := by fin_cases j <;> norm_num [q]
  have ha : 0 < alpha := by norm_num [alpha]
  have heq := horbit j
  unfold sinkhorn uniformC at heq
  have ht := target_relation j
  rw [hmass]
  apply (div_eq_div_iff (ne_of_gt (Z_pos j)) (ne_of_gt (mul_pos (mul_pos (by norm_num) ha) hq))).1 at ht
  have heq' := (div_eq_iff (ne_of_gt hden)).1 heq
  apply mul_right_cancel₀ (ne_of_gt (mul_pos (mul_pos (by norm_num : (0:ℝ)<8) ha) hq))
  calc
    (Z j*colDen (circulantK s) (blockR w) Z j)*(8*alpha*q j) =
        Z j*((8*alpha*q j)*colDen (circulantK s) (blockR w) Z j) := by ring
    _ = Z j*(1/4) := by rw [←heq']
    _ = p j*(8*alpha*q j) := by rw [ht]; ring

theorem no_proportional_sinkhorn_relation {I : Type*} [Fintype I] [Nonempty I]
    (w : I → ℝ) (s : I → C4 → ℝ) {β : ℝ}
    (hw : ∀ i, 0 < w i) (hs : ∀ i j, 0 < s i j) (hβ : 0 < β) :
    ¬ (∀ j, sinkhorn (circulantK s) (blockR w) uniformC Z j = β*q j) := by
  intro horbit
  have ha : 0 < alpha := by norm_num [alpha]
  let t := β/(8*alpha)
  have ht : 0 < t := div_pos hβ (mul_pos (by norm_num) ha)
  apply no_circulant_sinkhorn_relation (fun i => t*w i) s
    (fun i => mul_pos ht (hw i)) hs
  intro j
  have hscale : colDen (circulantK s) (blockR (fun i => t*w i)) Z j =
      t*colDen (circulantK s) (blockR w) Z j := by
    unfold colDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    unfold blockR
    ring
  have hK : ∀ (i : I × C4) (j : C4), 0 < circulantK s i j := fun i j => hs i.1 (j-i.2)
  have hr : ∀ (i : I × C4), 0 < blockR w i := fun i => div_pos (hw i.1) (by norm_num)
  have hd := ne_of_gt (colDen_pos hK hr Z_pos j)
  have hbase : (1/4)/colDen (circulantK s) (blockR w) Z j = β*q j := horbit j
  unfold sinkhorn uniformC
  rw [hscale]
  calc
    (1/4)/(t*colDen (circulantK s) (blockR w) Z j) =
        ((1/4)/colDen (circulantK s) (blockR w) Z j)/t := by
      field_simp [hd,ne_of_gt ht]
    _ = β*q j/t := by rw [hbase]
    _ = 8*alpha*q j := by dsimp [t]; field_simp [ne_of_gt hβ,ne_of_gt ha]

#print axioms no_proportional_sinkhorn_relation
#print axioms no_positive_seed_mixture
#print axioms no_circulant_sinkhorn_relation
end
end BDRS.Separator4
