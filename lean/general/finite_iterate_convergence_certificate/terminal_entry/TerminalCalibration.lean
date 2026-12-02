import PhysicalLogDerivative
import AnchoredPairDerivative

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.PosteriorOverlap
open BDRS.RankTwoNeighborhood Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

abbrev Col := Fin 3
abbrev LogPair := PairState Col (2:Col)

def base : Col → Col → ℝ :=
  ![![1,11/2,10],![11/2,11/2,11/2],![10,11/2,1]]
def kernel (d : Col → ℝ) (i j : Col) : ℝ := base i j+if i=j then d i else 0

def delta0 : ℝ := 1/32768
def terminalRatio : ℝ := 10001/10000
def radius : ℝ := Real.log terminalRatio
def admissible (d : Col → ℝ) : Prop := ∀ i,0≤d i ∧ d i≤delta0

def ordinary (d : Col → ℝ) := logColumnMap (kernel d) (fun _ => 1) (fun _ => 1) (2:Col)
def dynamics (d : Col → ℝ) := logPairMap (kernel d) (fun _ => 1) (fun _ => 1) (2:Col)
def logBasin : Set LogPair := Metric.closedBall 0 radius

def coefficient (K : Col → Col → ℝ) (w : Col → ℝ) (j h : Fin 2) : ℝ :=
  logJacobian K (fun _ => 1) w j.castSucc h.castSucc-
    logJacobian K (fun _ => 1) w (2:Col) h.castSucc

def baseCoefficient (j h : Fin 2) : ℝ :=
  if j=0 then (if h=0 then 36/121 else 0) else (if h=0 then 18/121 else 0)

lemma base_ge_one (i j : Col) : 1≤base i j := by
  fin_cases i <;> fin_cases j <;> norm_num [base]
lemma base_pos (i j : Col) : 0<base i j := lt_of_lt_of_le (by norm_num) (base_ge_one i j)

lemma kernel_ge_one {d : Col → ℝ} (hd : ∀ i,0≤d i) (i j : Col) : 1≤kernel d i j := by
  unfold kernel
  have hh : 0≤(if i=j then d i else 0) := by
    split_ifs
    · exact hd i
    · exact le_rfl
  linarith [base_ge_one i j]
lemma kernel_pos {d : Col → ℝ} (hd : ∀ i,0≤d i) (i j : Col) : 0<kernel d i j :=
  lt_of_lt_of_le (by norm_num) (kernel_ge_one hd i j)

lemma base_row_sum (i : Col) : ∑ j,base i j=(33:ℝ)/2 := by
  fin_cases i <;> norm_num [base,Fin.sum_univ_succ]
lemma base_col_sum (j : Col) : ∑ i,base i j=(33:ℝ)/2 := by
  fin_cases j <;> norm_num [base,Fin.sum_univ_succ]
lemma kernel_row_sum (d : Col → ℝ) (i : Col) : ∑ j,kernel d i j=(33:ℝ)/2+d i := by
  fin_cases i <;> simp [kernel,base,Fin.sum_univ_succ] <;> ring
lemma kernel_col_sum (d : Col → ℝ) (j : Col) : ∑ i,kernel d i j=(33:ℝ)/2+d j := by
  fin_cases j <;> simp [kernel,base,Fin.sum_univ_succ] <;> ring

lemma radius_bounds : (1:ℝ)/10001≤radius ∧ radius≤(1:ℝ)/10000 := by
  have ht : (0:ℝ)<terminalRatio := by norm_num [terminalRatio]
  have hlo := Real.one_sub_inv_le_log_of_pos ht
  have hhi := Real.log_le_sub_one_of_pos ht
  norm_num [terminalRatio] at hlo hhi
  exact ⟨hlo,hhi⟩
lemma radius_pos : 0<radius := lt_of_lt_of_le (by norm_num) radius_bounds.1
lemma delta0_pos : 0<delta0 := by norm_num [delta0]
lemma delta0_le_half : delta0≤(1:ℝ)/2 := by norm_num [delta0]
lemma local_derivative_arithmetic :
    (36:ℝ)/121+24/10000+12*delta0<5/16 := by norm_num [delta0]
lemma center_drift_arithmetic : 32*(delta0/((33:ℝ)/2))<radius := by
  have hh : 32*(delta0/((33:ℝ)/2))<(1:ℝ)/10001 := by norm_num [delta0]
  exact hh.trans_le radius_bounds.1

/-- The literal actual anchored Jacobian table is derived by exact arithmetic. -/
lemma base_coefficient (j h : Fin 2) :
    coefficient base (fun _ => 0) j h=baseCoefficient j h := by
  fin_cases j <;> fin_cases h <;>
    norm_num [coefficient,baseCoefficient,logJacobian,jacobianRows,posterior,
      posteriorDen,rowProb,rowDen,base,Fin.sum_univ_succ]

lemma base_coefficient_row_bound (j : Fin 2) :
    ∑ h,|coefficient base (fun _ => 0) j h|≤(36:ℝ)/121 := by
  simp_rw [base_coefficient]
  fin_cases j <;> norm_num [baseCoefficient,Fin.sum_univ_succ]

/-- Common scaling of BOTH target families cancels in the actual column map. -/
lemma sinkhorn_common_target_scale {I J : Type*} [Fintype I] [Fintype J]
    (K : I → J → ℝ) (r : I → ℝ) (c z : J → ℝ) {l : ℝ} (hl : l≠0) :
    sinkhorn K (fun i => l*r i) (fun j => l*c j) z=sinkhorn K r c z := by
  funext j
  have hd : colDen K (fun i => l*r i) z j=l*colDen K r z j := by
    unfold colDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  change (l*c j)/colDen K (fun i => l*r i) z j=c j/colDen K r z j
  rw [hd]
  exact mul_div_mul_left (c j) (colDen K r z j) hl

#print axioms base_coefficient
#print axioms sinkhorn_common_target_scale
end
end BDRS.CalibrationTerminal
