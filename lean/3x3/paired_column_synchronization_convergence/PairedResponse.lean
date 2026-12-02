import SectorParameters
import PairedHalfLog

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 650000

def pairedKernel (a e : ℝ) (i j : Col) : ℝ :=
  ![![a,1,1],![1,a,1],![1,1,e]] i j
def uniformTargets (C : ℝ) : Col → ℝ:=fun _=>C/3
def pairedOrdinary (a e : ℝ) (z : Col → ℝ) : Col → ℝ:=
  sinkhorn (pairedKernel a e) (fun _=>1) (fun _=>1) z
def firstDen (a : ℝ) (z : Col → ℝ) : ℝ:=a*z 0+z 1+z 2
def secondDen (a : ℝ) (z : Col → ℝ) : ℝ:=z 0+a*z 1+z 2
def thirdDen (e : ℝ) (z : Col → ℝ) : ℝ:=z 0+z 1+e*z 2

lemma pairedKernel_pos {a e : ℝ} (ha : 0<a) (he : 0<e) :
    ∀ i j,0<pairedKernel a e i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [pairedKernel,ha,he]
lemma uniformTargets_pos {C : ℝ} (hC : 0<C) : ∀ j,0<uniformTargets C j:=
  fun _=>div_pos hC (by norm_num)
lemma firstDen_pos {a : ℝ} {z : Col → ℝ} (ha : 0<a) (hz : ∀ j,0<z j) :
    0<firstDen a z:=add_pos (add_pos (mul_pos ha (hz 0)) (hz 1)) (hz 2)
lemma secondDen_pos {a : ℝ} {z : Col → ℝ} (ha : 0<a) (hz : ∀ j,0<z j) :
    0<secondDen a z:=add_pos (add_pos (hz 0) (mul_pos ha (hz 1))) (hz 2)
lemma thirdDen_pos {e : ℝ} {z : Col → ℝ} (he : 0<e) (hz : ∀ j,0<z j) :
    0<thirdDen e z:=add_pos (add_pos (hz 0) (hz 1)) (mul_pos he (hz 2))

lemma rowDen_paired (a e : ℝ) (z : Col → ℝ) (i : Col) :
    rowDen (pairedKernel a e) z i=![firstDen a z,secondDen a z,thirdDen e z] i := by
  fin_cases i <;> norm_num [rowDen,pairedKernel,Fin.sum_univ_succ,firstDen,secondDen,thirdDen] <;> ring

lemma colDen_paired_zero (a e : ℝ) (z : Col → ℝ) :
    colDen (pairedKernel a e) (fun _=>1) z 0=
      a/firstDen a z+1/secondDen a z+1/thirdDen e z := by
  unfold colDen
  simp_rw [rowDen_paired]
  norm_num [Fin.sum_univ_succ,pairedKernel,div_eq_mul_inv]
  ring
lemma colDen_paired_one (a e : ℝ) (z : Col → ℝ) :
    colDen (pairedKernel a e) (fun _=>1) z 1=
      1/firstDen a z+a/secondDen a z+1/thirdDen e z := by
  unfold colDen
  simp_rw [rowDen_paired]
  norm_num [Fin.sum_univ_succ,pairedKernel,div_eq_mul_inv]
  ring

lemma pairedOrdinary_ratio (a e : ℝ) (z : Col → ℝ) :
    pairedOrdinary a e z 0/pairedOrdinary a e z 1=
      (1/firstDen a z+a/secondDen a z+1/thirdDen e z)/
        (a/firstDen a z+1/secondDen a z+1/thirdDen e z) := by
  change (1/colDen (pairedKernel a e) (fun _=>1) z 0)/
    (1/colDen (pairedKernel a e) (fun _=>1) z 1)=_
  rw [colDen_paired_zero,colDen_paired_one]
  simp only [one_div,inv_div_inv]

lemma uniform_response {a e C : ℝ} {z : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C) (hz : ∀ j,0<z j) :
    sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C) z=pairedOrdinary a e z := by
  have hden (j : Col) : colDen (pairedKernel a e) (uniformTargets C) z j=
      (C/3)*colDen (pairedKernel a e) (fun _=>1) z j := by
    unfold colDen uniformTargets
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  funext j
  change (C/3)/colDen (pairedKernel a e) (uniformTargets C) z j=
    1/colDen (pairedKernel a e) (fun _=>1) z j
  rw [hden]
  field_simp [ne_of_gt (div_pos hC (by norm_num : (0 : ℝ)<3)),
    ne_of_gt (colDen_pos (r:=fun _ : Col=>1) (pairedKernel_pos ha he)
      (fun _=>by norm_num) hz j)]

lemma halfLog_of_ratio {a X Y : ℝ} (ha : 0<a) (hX : 0<X) (hY : 0<Y) :
    halfLog a (Real.log (X/Y))=Real.log ((a*X+Y)/(X+a*Y)) := by
  simp only [halfLog,Real.exp_log (div_pos hX hY)]
  rw [←Real.log_div
    (ne_of_gt (add_pos (by norm_num : (0 : ℝ)<1) (mul_pos ha (div_pos hX hY))))
    (ne_of_gt (add_pos ha (div_pos hX hY)))]
  congr 1
  field_simp [ne_of_gt hY]
  ring

lemma paired_numerator_difference {a e : ℝ} {z : Col → ℝ}
    (ha : 0<a) (hz : ∀ j,0<z j) :
    (1/firstDen a z+a/secondDen a z+1/thirdDen e z)-
      (a/firstDen a z+1/secondDen a z+1/thirdDen e z)=
        (a-1)^2*(z 0-z 1)/(firstDen a z*secondDen a z) := by
  calc
    _ =(a-1)*(1/secondDen a z-1/firstDen a z) := by ring
    _ =_ := by
      field_simp [ne_of_gt (firstDen_pos ha hz),ne_of_gt (secondDen_pos ha hz)]
      dsimp [firstDen,secondDen]
      ring

lemma paired_gap_sign {a e : ℝ} {z : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hz : ∀ j,0<z j) :
    (z 1≤z 0 → 0≤pairGap (pairedOrdinary a e z)) ∧
    (z 0≤z 1 → pairGap (pairedOrdinary a e z)≤0) := by
  have hD : 0<a/firstDen a z+1/secondDen a z+1/thirdDen e z := by
    rw [←colDen_paired_zero]
    exact colDen_pos (pairedKernel_pos ha he) (fun _=>by norm_num) hz 0
  have hratio : 0<pairedOrdinary a e z 0/pairedOrdinary a e z 1 :=
    div_pos (positive_response (pairedKernel_pos ha he) (fun _=>by norm_num)
      (fun _=>by norm_num) hz 0)
      (positive_response (pairedKernel_pos ha he) (fun _=>by norm_num) (fun _=>by norm_num) hz 1)
  constructor
  · intro horder
    have hnum : 0≤(a-1)^2*(z 0-z 1)/(firstDen a z*secondDen a z) :=
      div_nonneg (mul_nonneg (sq_nonneg _) (sub_nonneg.2 horder))
        (mul_pos (firstDen_pos ha hz) (secondDen_pos ha hz)).le
    rw [←paired_numerator_difference (e:=e) ha hz] at hnum
    apply Real.log_nonneg
    rw [pairedOrdinary_ratio]
    exact (le_div_iff₀ hD).2 (by linarith)
  · intro horder
    have hnum : (a-1)^2*(z 0-z 1)/(firstDen a z*secondDen a z)≤0 :=
      div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _)
        (sub_nonpos.2 horder)) (mul_pos (firstDen_pos ha hz) (secondDen_pos ha hz)).le
    rw [←paired_numerator_difference (e:=e) ha hz] at hnum
    have hh : pairedOrdinary a e z 0/pairedOrdinary a e z 1≤1 := by
      rw [pairedOrdinary_ratio]
      exact (div_le_iff₀ hD).2 (by linarith)
    simpa only [pairGap,Real.log_one] using Real.log_le_log hratio hh

theorem paired_gap_abs_le {a e : ℝ} {z : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hz : ∀ j,0<z j) :
    |pairGap (pairedOrdinary a e z)|≤(pairKappa a)^2*|pairGap z| := by
  let m0:=firstDen a z
  let m1:=secondDen a z
  let m2:=thirdDen e z
  have hm0 : 0<m0:=firstDen_pos ha hz
  have hm1 : 0<m1:=secondDen_pos ha hz
  have hm2 : 0<m2:=thirdDen_pos he hz
  have hk : 0≤pairKappa a:=div_nonneg (abs_nonneg _) (by linarith : 0≤a+1)
  have hfirst : |Real.log (m0/m1)|≤pairKappa a*|pairGap z| := by
    have hh:=log_ratio_common_add_bound (X:=a*z 0+z 1) (Y:=z 0+a*z 1)
      (w:=z 2) (add_pos (mul_pos ha (hz 0)) (hz 1))
      (add_pos (hz 0) (mul_pos ha (hz 1))) (hz 2).le
    have heq : Real.log ((a*z 0+z 1)/(z 0+a*z 1))=halfLog a (pairGap z) :=
      (halfLog_of_ratio ha (hz 0) (hz 1)).symm
    change |Real.log (m0/m1)|≤_ at hh
    rw [heq] at hh
    exact hh.trans (abs_halfLog_le ha (pairGap z))
  have hsecond : |pairGap (pairedOrdinary a e z)|≤
      pairKappa a*|Real.log (m0/m1)| := by
    have hh:=log_ratio_common_add_bound (X:=1/m0+a/m1) (Y:=a/m0+1/m1)
      (w:=1/m2) (add_pos (one_div_pos.2 hm0) (div_pos ha hm1))
      (add_pos (div_pos ha hm0) (one_div_pos.2 hm1)) (one_div_pos.2 hm2).le
    have heq : Real.log ((1/m0+a/m1)/(a/m0+1/m1))=halfLog a (Real.log (m0/m1)) := by
      rw [halfLog_of_ratio ha hm0 hm1]
      congr 1
      field_simp [ne_of_gt hm0,ne_of_gt hm1,
        ne_of_gt (add_pos hm0 (mul_pos ha hm1))]
      ring
    have hratio : pairGap (pairedOrdinary a e z)=
        Real.log ((1/m0+a/m1+1/m2)/(a/m0+1/m1+1/m2)) := by
      rw [pairGap,pairedOrdinary_ratio]
    rw [←hratio,heq] at hh
    exact hh.trans (abs_halfLog_le ha (Real.log (m0/m1)))
  calc
    |pairGap (pairedOrdinary a e z)|≤pairKappa a*|Real.log (m0/m1)|:=hsecond
    _ ≤pairKappa a*(pairKappa a*|pairGap z|):=mul_le_mul_of_nonneg_left hfirst hk
    _ =(pairKappa a)^2*|pairGap z|:=by ring

/-- The global physical sector is derived for every positive input, including
both reversing half maps a<1, ties and all positive third diagonal entries. -/
theorem paired_global_sector {a e C : ℝ} (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (pairKappa a)^2≤tubeR) :
    GlobalPairSector (pairedKernel a e) (uniformTargets C) (uniformTargets C) := by
  intro z hz
  rw [uniform_response ha he hC hz]
  have hbound : |pairGap (pairedOrdinary a e z)|≤tubeR*|pairGap z|:=
    (paired_gap_abs_le ha he hz).trans (mul_le_mul_of_nonneg_right hgain (abs_nonneg _))
  constructor
  · intro hgap
    have horder : z 1≤z 0 := by
      have hh:=(Real.log_nonneg_iff (div_pos (hz 0) (hz 1))).1 hgap
      have hh':= (le_div_iff₀ (hz 1)).1 hh
      simpa only [one_mul] using hh'
    have hout:=(paired_gap_sign ha he hz).1 horder
    rw [abs_of_nonneg hout,abs_of_nonneg hgap] at hbound
    exact ⟨hout,hbound⟩
  · intro hgap
    have horder : z 0≤z 1 := by
      have hh : z 0/z 1≤1 :=
        (Real.log_le_log_iff (div_pos (hz 0) (hz 1)) (by norm_num : (0 : ℝ)<1)).1
          (by simpa only [pairGap,Real.log_one] using hgap)
      have hh':=(div_le_iff₀ (hz 1)).1 hh
      simpa only [one_mul] using hh'
    have hout:=(paired_gap_sign ha he hz).2 horder
    rw [abs_of_nonpos hout,abs_of_nonpos hgap] at hbound
    exact ⟨by linarith,hout⟩

#print axioms paired_gap_abs_le
#print axioms paired_global_sector
end
end BDRS.PairedColumnSynchronization
