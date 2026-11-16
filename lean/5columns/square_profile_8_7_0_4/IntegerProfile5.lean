import SquareCone5

namespace BDRS.IntegerSquareProfile5
open BDRS.CyclicQuartic BDRS.CyclicQuarticSquares BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Frozen integer packet SHA256: 19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d
def q : C → ℝ := ![256,128,1,16,1]
def c : C → ℝ := ![(1/6),(1/6),(1/6),(1/6),(1/3)]
def Z : C → ℝ := ![262144,1,16,8192,16]
def Y : C → ℝ := ![7,184767,5,-19,6]
def z : C → ℝ := ![16384,1/16,1,512,1]
def alpha : K → ℝ := ![32547874808,19840629930560,1126612067375376,13700845145010192,1152294916147140,3318187857420633132640,7869375060991849396,97364259372552476128,302053614699928150016,132641937912324583016188,6360578043936768,203137368547828769,211507444929558784,16007099668426752,8000277813812710704,826659747989,470229626147774,505729288818296,1858106751,92996]
def weights : Fin 7 → ℝ := ![52001658135010235256,3453063545043617216,51998694661690290202,6348272712996872,5994023899422,25711011039,369967]
def beta : Fin 7 → C → ℕ := ![![0,1,0,1,0],![0,0,1,1,0],![0,0,0,2,0],![0,0,0,2,0],![0,0,0,0,2],![0,0,0,1,1],![0,0,0,0,2]]
def left : Fin 7 → C := ![1,1,0,2,0,2,0]
def right : Fin 7 → C := ![3,2,2,3,2,4,4]

lemma alpha_positive (k : K) : 0 < alpha k := by
  fin_cases k <;> norm_num [alpha]
lemma weights_positive (g : Fin 7) : 0 < weights g := by
  fin_cases g <;> norm_num [weights]

theorem numerator_decomposition (s : C → ℝ) :
    BDRS.C4RowMixture.numerator Y Z s=
      cone alpha weights (fun _ => 0) beta left right (fun _ => 1) s := by
  norm_num [BDRS.C4RowMixture.numerator,BDRS.C4RowMixture.N,BDRS.C4RowMixture.L,
    cone,squareGenerator,alpha,weights,beta,left,right,Y,Z,
    BDRS.CyclicQuartic.term,BDRS.CyclicQuartic.rotatedMonomial,BDRS.CyclicQuartic.monomial,
    BDRS.CyclicQuartic.exponents,BDRS.CyclicQuartic.multiplicity,
    BDRS.PartialRotation5.idx,Fin.prod_univ_succ,Fin.sum_univ_succ]
  ring

lemma q_positive (j : C) : 0 < q j := by fin_cases j <;> norm_num [q]
lemma Z_positive (j : C) : 0 < Z j := by fin_cases j <;> norm_num [Z]
lemma z_positive (j : C) : 0 < z j := by fin_cases j <;> norm_num [z]
lemma c_positive (j : C) : 0 < c j := by fin_cases j <;> norm_num [c]
lemma c_invariant (k : T) (j : C) : c (BDRS.C4RowMixture.idx k j)=c j := by
  fin_cases k <;> fin_cases j <;> norm_num [c,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx]
lemma scaled_input (j : C) : Z j=16*z j := by fin_cases j <;> norm_num [Z,z]
lemma target_value : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q)=(-108097:ℝ)/202753 := by
  norm_num [BDRS.C4RowMixture.separator,BDRS.C4RowMixture.target,BDRS.C4RowMixture.alpha,
    Y,c,Z,q,Fin.sum_univ_succ]

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The separately certified integer SOS separator excludes this point
for every positive actual kernel and row mass, without covariance. -/
theorem no_integer_profile_scaled {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase Z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  apply no_actual_phase_of_square_cone beta left right (fun _ => 1)
    (fun k => (alpha_positive k).le) (fun g => (weights_positive g).le)
    (fun _ => le_rfl) (fun _ => by norm_num) numerator_decomposition
    lam hM hr c_positive Z_positive q_positive c_invariant hlam
  rw [target_value]
  norm_num

theorem no_integer_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  intro hS
  have hh := BDRS.C4RowMixture.scaled_phase_equations lam
    (by norm_num : (0:ℝ)<16) hM hr z_positive scaled_input hS
  exact no_integer_profile_scaled (fun k => 16*lam k) hM hr
    (fun k => mul_pos (by norm_num) (hlam k)) hh

lemma phase_input_from_q (k : T) (j : C) :
    BDRS.C4RowMixture.phase z k j=
      (BDRS.C4RowMixture.phase q (k+1) j)^2/BDRS.C4RowMixture.phase q (k+2) j := by
  fin_cases k <;> fin_cases j <;>
    norm_num [BDRS.C4RowMixture.phase,BDRS.C4RowMixture.back,BDRS.PartialRotation5.back,q,z]

theorem no_integer_recurrence_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c
      (fun h => (BDRS.C4RowMixture.phase q (k+1) h)^2/BDRS.C4RowMixture.phase q (k+2) h) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  intro hS
  apply no_integer_profile lam hM hr hlam
  intro k j
  have hf := funext (phase_input_from_q k)
  rw [hf]
  exact hS k j

#print axioms numerator_decomposition
#print axioms no_integer_profile
#print axioms no_integer_recurrence_profile
end
end BDRS.IntegerSquareProfile5
