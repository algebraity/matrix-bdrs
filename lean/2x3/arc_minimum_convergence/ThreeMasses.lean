import ArcHilbertArc

namespace BDRS.ArcMinimum
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

/-- An attained three-class partition of the actual physical column curve. -/
structure ThreeSupport (P : GlobalArc.Model J) where
  middle : ℝ
  middle_pos : 0<middle
  middle_lt_one : middle<1
  cls : J → Fin 3
  cls_surjective : Function.Surjective cls
  beta_eq : ∀ j,P.beta j=if cls j=0 then 0 else if cls j=1 then middle else 1

namespace ThreeSupport
variable {P : GlobalArc.Model J} (T : ThreeSupport P)

def mass (i : Fin 3) : ℝ := ∑ j,if T.cls j=i then P.c j else 0
def middleDen (w : ℝ) : ℝ := 1+T.middle*(Real.exp w-1)
def middleCell (w : ℝ) : ℝ := T.middle*Real.exp w/T.middleDen w
def anchorW : ℝ := Real.log (T.mass 2*(1-T.middle)/(T.mass 0*T.middle))

lemma mass_pos (i : Fin 3) : 0<T.mass i := by
  obtain ⟨j,hj⟩:=T.cls_surjective i
  have hn : ∀ j,0≤(if T.cls j=i then P.c j else 0) := by
    intro j
    split_ifs
    · exact (P.c_pos j).le
    · norm_num
  have hh:=Finset.single_le_sum (fun j _=>hn j) (Finset.mem_univ j)
  rw [if_pos hj] at hh
  exact lt_of_lt_of_le (P.c_pos j) hh

lemma grouped_sum (f : ℝ → ℝ) :
    (∑ j,P.c j*f (P.beta j))=
      T.mass 0*f 0+T.mass 1*f T.middle+T.mass 2*f 1 := by
  unfold mass
  rw [Finset.sum_mul,Finset.sum_mul,Finset.sum_mul,
    ←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [T.beta_eq]
  generalize h : T.cls j=i
  fin_cases i <;>simp

lemma masses_sum : T.mass 0+T.mass 1+T.mass 2=1 := by
  have hh:=T.grouped_sum (fun _=>1)
  simpa only [mul_one,P.mass] using hh.symm

lemma middleDen_pos (w : ℝ) : 0<T.middleDen w := by
  have hh:=mul_pos T.middle_pos (Real.exp_pos w)
  have hs:=T.middle_lt_one
  dsimp [middleDen]
  nlinarith

lemma middleCell_bounds (w : ℝ) : 0<T.middleCell w ∧ T.middleCell w<1 := by
  constructor
  · exact div_pos (mul_pos T.middle_pos (Real.exp_pos w)) (T.middleDen_pos w)
  · apply (div_lt_one (T.middleDen_pos w)).2
    dsimp [middleDen]
    nlinarith [T.middle_lt_one]

lemma actual_cell_moments (w : ℝ) :
    (∑ j,P.c j*P.endpointCell w j)=T.mass 1*T.middleCell w+T.mass 2 ∧
    (∑ j,P.c j*(P.endpointCell w j)^2)=T.mass 1*(T.middleCell w)^2+T.mass 2 := by
  let f : ℝ → ℝ:=fun b=>Real.exp w*b/(1+b*(Real.exp w-1))
  have h0 : f 0=0 := by simp [f]
  have h1 : f 1=1 := by dsimp [f];field_simp <;>ring
  have hs : f T.middle=T.middleCell w := by dsimp [f,middleCell,middleDen];ring
  have hj : ∀ j,P.endpointCell w j=f (P.beta j) := by
    intro j
    dsimp [GlobalArc.Model.endpointCell,GlobalArc.Model.u,GlobalArc.Model.L,f]
    ring
  have hf:=T.grouped_sum f
  have hsq:=T.grouped_sum (fun b=>(f b)^2)
  simp only [h0,h1,hs,mul_zero,mul_one,zero_add,zero_pow,one_pow] at hf hsq
  norm_num at hf hsq
  constructor
  · simpa only [hj] using hf
  · simpa only [hj] using hsq

lemma actual_three_variance (w : ℝ) :
    P.varianceW w=T.mass 0*T.mass 2+
      T.mass 0*T.mass 1*(T.middleCell w)^2+
      T.mass 1*T.mass 2*(1-T.middleCell w)^2 := by
  obtain ⟨h1,h2⟩:=T.actual_cell_moments w
  rw [P.varianceW_actual_cells,h1,h2]
  have hm:=T.masses_sum
  have he : T.mass 0=1-T.mass 1-T.mass 2 := by linarith
  rw [he]
  ring

lemma actual_centered_variance (w : ℝ) :
    P.varianceW w=T.mass 1*(T.mass 0+T.mass 2)*
      (T.middleCell w-T.mass 2/(T.mass 0+T.mass 2))^2+
        T.mass 0*T.mass 2/(T.mass 0+T.mass 2) := by
  rw [T.actual_three_variance]
  have hm:=T.masses_sum
  have hden:=ne_of_gt (add_pos (T.mass_pos 0) (T.mass_pos 2))
  have he : T.mass 1=1-T.mass 0-T.mass 2 := by linarith
  rw [he]
  field_simp [hden]
  <;>ring

#print axioms grouped_sum
#print axioms actual_cell_moments
#print axioms actual_centered_variance
end ThreeSupport
end
end BDRS.ArcMinimum
