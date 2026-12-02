import PairedResponse
import SectorAllPairs
import Mathlib.Analysis.Real.Sqrt

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 650000

def pairedRoot (a e : ℝ) : ℝ:=(Real.sqrt (1+4*e*(a+1))-1)/(2*e)
def pairedProfile (a e : ℝ) : Col → ℝ:=![1,1,pairedRoot a e]
def pairedScale (a e : ℝ) : ℝ:=a+1+pairedRoot a e
def normalizedPairedProfile (a e : ℝ) : Col → ℝ:=normalize (2 : Col) (pairedProfile a e)
def pairedLimit (a e C : ℝ) (i j : Col) : ℝ:=
  (C/(3*pairedScale a e))*pairedProfile a e i*pairedKernel a e i j*pairedProfile a e j

lemma pairedRoot_pos {a e : ℝ} (ha : 0<a) (he : 0<e) : 0<pairedRoot a e := by
  have hdisc : (1 : ℝ)<1+4*e*(a+1) := by
    have hp : 0<4*e*(a+1):=mul_pos (mul_pos (by norm_num) he) (by linarith)
    linarith
  have hs : (1 : ℝ)<Real.sqrt (1+4*e*(a+1)) := by
    simpa only [Real.sqrt_one] using Real.sqrt_lt_sqrt (by norm_num : (0 : ℝ)≤1) hdisc
  exact div_pos (sub_pos.2 hs) (mul_pos (by norm_num) he)

lemma pairedRoot_equation {a e : ℝ} (ha : 0<a) (he : 0<e) :
    e*(pairedRoot a e)^2+pairedRoot a e=a+1 := by
  have hs:=Real.sq_sqrt (show 0≤1+4*e*(a+1) by positivity)
  have hnum : (Real.sqrt (1+4*e*(a+1))-1)^2+
      2*(Real.sqrt (1+4*e*(a+1))-1)=4*e*(a+1) := by nlinarith
  calc
    e*(pairedRoot a e)^2+pairedRoot a e=
        ((Real.sqrt (1+4*e*(a+1))-1)^2+
          2*(Real.sqrt (1+4*e*(a+1))-1))/(4*e) := by
      unfold pairedRoot
      field_simp [ne_of_gt he]
      ring
    _ =a+1 := by rw [hnum]; field_simp [ne_of_gt he]

lemma pairedRoot_unique {a e R : ℝ} (ha : 0<a) (he : 0<e) (hR : 0<R)
    (heq : e*R^2+R=a+1) : R=pairedRoot a e := by
  have hstar:=pairedRoot_equation ha he
  have hstarPos:=pairedRoot_pos ha he
  have hfac : (R-pairedRoot a e)*(e*(R+pairedRoot a e)+1)=0 := by nlinarith
  have hpos : 0<e*(R+pairedRoot a e)+1 := by positivity
  exact sub_eq_zero.1 ((mul_eq_zero.1 hfac).resolve_right (ne_of_gt hpos))

lemma pairedProfile_pos {a e : ℝ} (ha : 0<a) (he : 0<e) :
    ∀ j,0<pairedProfile a e j := by
  intro j
  fin_cases j <;> norm_num [pairedProfile,pairedRoot_pos ha he]
lemma pairedScale_pos {a e : ℝ} (ha : 0<a) (he : 0<e) : 0<pairedScale a e :=
  add_pos (add_pos ha (by norm_num)) (pairedRoot_pos ha he)
lemma pairedKernel_symmetric (a e : ℝ) (i j : Col) : pairedKernel a e i j=pairedKernel a e j i := by
  fin_cases i <;> fin_cases j <;> rfl

lemma paired_balance_relation {a e : ℝ} (ha : 0<a) (he : 0<e) (i : Col) :
    pairedProfile a e i*rowDen (pairedKernel a e) (pairedProfile a e) i=pairedScale a e := by
  have hr:=pairedRoot_equation ha he
  fin_cases i <;>
    norm_num [rowDen,pairedKernel,pairedProfile,pairedScale,Fin.sum_univ_succ] <;> nlinarith

lemma paired_profile_rowDen {a e : ℝ} (ha : 0<a) (he : 0<e) (i : Col) :
    rowDen (pairedKernel a e) (pairedProfile a e) i=pairedScale a e/pairedProfile a e i := by
  apply (eq_div_iff (ne_of_gt (pairedProfile_pos ha he i))).2
  nlinarith [paired_balance_relation ha he i]

lemma paired_profile_fixed {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C) :
    ∀ j,sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C) (pairedProfile a e) j=
      pairedProfile a e j := by
  have hS:=pairedScale_pos ha he
  have hq:=pairedProfile_pos ha he
  have hden (j : Col) : colDen (pairedKernel a e) (uniformTargets C) (pairedProfile a e) j=
      (C/(3*pairedScale a e))*rowDen (pairedKernel a e) (pairedProfile a e) j := by
    change (∑ i,pairedKernel a e i j*(uniformTargets C i/
      rowDen (pairedKernel a e) (pairedProfile a e) i))=
      (C/(3*pairedScale a e))*(∑ i,pairedKernel a e j i*pairedProfile a e i)
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [paired_profile_rowDen ha he i,pairedKernel_symmetric a e i j]
    unfold uniformTargets
    field_simp [ne_of_gt hS,ne_of_gt (hq i)]
  intro j
  unfold sinkhorn
  rw [hden,paired_profile_rowDen ha he j]
  unfold uniformTargets
  field_simp [ne_of_gt hC,ne_of_gt hS,ne_of_gt (hq j)]

lemma normalizedPairedProfile_pos {a e : ℝ} (ha : 0<a) (he : 0<e) :
    ∀ j,0<normalizedPairedProfile a e j:=
  fun j=>div_pos (pairedProfile_pos ha he j) (pairedProfile_pos ha he 2)
lemma normalizedPairedProfile_one {a e : ℝ} (ha : 0<a) (he : 0<e) :
    normalizedPairedProfile a e 2=1:=div_self (ne_of_gt (pairedProfile_pos ha he 2))
lemma normalizedPairedProfile_scale (a e : ℝ) : normalizedPairedProfile a e=
    fun j=>(pairedProfile a e 2)⁻¹*pairedProfile a e j := by
  funext j
  simp only [normalizedPairedProfile,BDRS.ProjectiveReduction.normalize,div_eq_mul_inv]
  ring

lemma normalizedPairedProfile_fixed {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C) :
    ∀ j,sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C)
      (normalizedPairedProfile a e) j=normalizedPairedProfile a e j := by
  rw [normalizedPairedProfile_scale]
  intro j
  rw [sinkhorn_homogeneous (inv_ne_zero (ne_of_gt (pairedProfile_pos ha he 2)))
    (fun i=>ne_of_gt (rowDen_pos (pairedKernel_pos ha he) (pairedProfile_pos ha he) i))
    (fun j=>ne_of_gt (colDen_pos (pairedKernel_pos ha he) (uniformTargets_pos hC)
      (pairedProfile_pos ha he) j)),paired_profile_fixed ha he hC]

theorem paired_all_pairs_attracted {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (pairKappa a)^2≤tubeR) (p : ThreePair) :
    Tendsto (fun n=>(logPairMap (pairedKernel a e) (uniformTargets C) (uniformTargets C) 2)^[n] p)
      atTop (𝓝 (anchoredLog 2 (normalizedPairedProfile a e),anchoredLog 2 (normalizedPairedProfile a e))) := by
  obtain ⟨u,hu,hu0,hfix,hatt⟩:=sector_all_pairs_attracted (pairedKernel_pos ha he)
    (uniformTargets_pos hC) (uniformTargets_pos hC) rfl (paired_global_sector ha he hC hgain)
  have huq : u=normalizedPairedProfile a e:=normalized_fixed_column_unique (2 : Col)
    (pairedKernel_pos ha he) (uniformTargets_pos hC) hu (normalizedPairedProfile_pos ha he)
    hu0 (normalizedPairedProfile_one ha he) hfix (normalizedPairedProfile_fixed ha he hC)
  rw [huq] at hatt
  exact hatt p

lemma paired_output_profile {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C) :
    scaledOutput (pairedKernel a e) (uniformTargets C) (uniformTargets C) (pairedProfile a e)=
      pairedLimit a e C := by
  funext i j
  unfold scaledOutput
  rw [paired_profile_fixed ha he hC,paired_profile_rowDen ha he i]
  unfold uniformTargets pairedLimit
  field_simp [ne_of_gt (pairedScale_pos ha he),ne_of_gt (pairedProfile_pos ha he i)]

lemma paired_output_normalized_profile {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C) :
    scaledOutput (pairedKernel a e) (uniformTargets C) (uniformTargets C)
      (normalizedPairedProfile a e)=pairedLimit a e C := by
  rw [normalizedPairedProfile_scale,output_homogeneous
    (inv_ne_zero (ne_of_gt (pairedProfile_pos ha he 2)))
    (fun i=>ne_of_gt (rowDen_pos (pairedKernel_pos ha he) (pairedProfile_pos ha he) i))
    (fun j=>ne_of_gt (colDen_pos (pairedKernel_pos ha he) (uniformTargets_pos hC)
      (pairedProfile_pos ha he) j))]
  exact paired_output_profile ha he hC

#print axioms paired_profile_fixed
#print axioms paired_all_pairs_attracted
#print axioms paired_output_normalized_profile
end
end BDRS.PairedColumnSynchronization
