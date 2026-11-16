import OrbitResponse5
import GradientOrder

namespace BDRS.C4RowMixture
open BDRS.Cycle BDRS.GradientOrder BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

lemma back_idx (t : T) (j : C) : back t (idx t j)=j := BDRS.PartialRotation5.back_idx t j
lemma idx_back (t : T) (j : C) : idx t (back t j)=j := BDRS.PartialRotation5.idx_back t j

def alpha (c Z q : C → ℝ) : ℝ := ∑ j, c j*Z j/q j
def target (c Z q : C → ℝ) (j : C) : ℝ := c j*Z j/(alpha c Z q*q j)
lemma alpha_pos {c Z q : C → ℝ} (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j) :
    0 < alpha c Z q := Finset.sum_pos (fun j _ => div_pos (mul_pos (hc j) (hZ j)) (hq j)) Finset.univ_nonempty

lemma phase_normalizer (c Z q : C → ℝ)
    (hinv : ∀ t j, c (idx t j)=c j) (t : T) :
    (∑ j, c j*phase Z t j/phase q t j)=alpha c Z q := by
  unfold phase alpha
  calc
    (∑ j, c j*Z (back t j)/q (back t j))=
        ∑ j, c (idx t j)*Z (back t (idx t j))/q (back t (idx t j)) :=
      (Equiv.sum_comp (rowPerm t) (fun j => c j*Z (back t j)/q (back t j))).symm
    _ = ∑ j, c j*Z j/q j := by
      apply Finset.sum_congr rfl
      intro j _
      rw [back_idx,hinv]

variable {I : Type*} [Fintype I] [Nonempty I]

lemma rowDen_reindex (K : I → C → ℝ) (Z : C → ℝ) (i : I) (t : T) :
    L Z (K i) t=rowDen K (phase Z t) i := by
  unfold L rowDen phase
  calc
    (∑ j, Z j*K i (idx t j))=∑ j, K i (idx t j)*Z (back t (idx t j)) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [back_idx]
      ring
    _ = ∑ j, K i j*Z (back t j) := Equiv.sum_comp (rowPerm t) (fun j => K i j*Z (back t j))

/-- The complete positive-Z C4 mixture interface. Actual phase gauges and
the total row mass cancel, without covariance or row normalization. -/
theorem actual_phase_mixture {K : I → C → ℝ} {r : I → ℝ} {c Z q : C → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (phase Z t) j=lam t*phase q t j) :
    ∀ j, ∑ i, (r i/(∑ h, r h))*response Z (K i) j=target c Z q j := by
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hgradient : ∀ t j, colDen K r (phase Z t) (idx t j)/(∑ i, r i)=target c Z q j/Z j := by
    intro t j
    have hh := normalized_gradient_target hK hr hc (fun j => hZ (back t j))
      (fun j => hq (back t j)) (hlam t) (hS t) (idx t j)
    change colDen K r (phase Z t) (idx t j)/(∑ i, r i)=
      (c (idx t j)/phase q t (idx t j))/(∑ h, c h*phase Z t h/phase q t h) at hh
    rw [phase_normalizer c Z q hinv t] at hh
    change colDen K r (phase Z t) (idx t j)/(∑ i, r i)=
      (c (idx t j)/q (back t (idx t j)))/alpha c Z q at hh
    rw [back_idx,hinv] at hh
    have heq : (c j/q j)/alpha c Z q=target c Z q j/Z j := by
      unfold target
      field_simp [ne_of_gt (hq j),ne_of_gt (hZ j),ne_of_gt (alpha_pos hc hZ hq)]
      <;> ring
    exact hh.trans heq
  have hresponse (j : C) :
      (∑ i, (r i/(∑ h, r h))*response Z (K i) j)=
        Z j/4*∑ t, colDen K r (phase Z t) (idx t j)/(∑ i, r i) := by
    unfold response colDen
    simp_rw [Finset.mul_sum,Finset.sum_div]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro t _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [←rowDen_reindex K Z i t]
    ring
  intro j
  rw [hresponse]
  simp_rw [hgradient]
  norm_num [Fin.sum_univ_succ]
  field_simp [ne_of_gt (hZ j)]
  <;> ring

theorem no_actual_phase_mixture {K : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hnum : ∀ s : C → ℝ, (∀ j, 0 < s j) → 0 ≤ numerator Y Z s)
    (htarget : separator Y (target c Z q) < 0) :
    ¬ (∀ t j, sinkhorn K r c (phase Z t) j=lam t*phase q t j) := by
  intro hS
  have hmix := actual_phase_mixture lam hK hr hc hZ hq hinv hlam hS
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hh : 0 ≤ ∑ i, (r i/(∑ h, r h))*separator Y (response Z (K i)) :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (div_pos (hr i) hR).le
      (response_separator_nonnegative Y hZ (hK i) (hnum (K i) (hK i))))
  have hlin := separator_mixture Y Z (fun i => r i/(∑ h, r h)) K
  have hp : (fun j => ∑ i, (r i/(∑ h, r h))*response Z (K i) j)=target c Z q := funext hmix
  rw [hp] at hlin
  rw [hlin] at hh
  linarith

theorem no_actual_phase_mixture_weak_target {K : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hnum : ∀ s : C → ℝ, (∀ j, 0 < s j) → 0 < numerator Y Z s)
    (htarget : separator Y (target c Z q) ≤ 0) :
    ¬ (∀ t j, sinkhorn K r c (phase Z t) j=lam t*phase q t j) := by
  intro hS
  have hmix := actual_phase_mixture lam hK hr hc hZ hq hinv hlam hS
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hh : 0 < ∑ i, (r i/(∑ h, r h))*separator Y (response Z (K i)) :=
    Finset.sum_pos (fun i _ => mul_pos (div_pos (hr i) hR)
      (response_separator_positive Y hZ (hK i) (hnum (K i) (hK i)))) Finset.univ_nonempty
  have hlin := separator_mixture Y Z (fun i => r i/(∑ h, r h)) K
  have hp : (fun j => ∑ i, (r i/(∑ h, r h))*response Z (K i) j)=target c Z q := funext hmix
  rw [hp] at hlin
  rw [hlin] at hh
  linarith

theorem scaled_phase_equations {K : I → C → ℝ} {r : I → ℝ} {c Z z q : C → ℝ} {a : ℝ}
    (lam : T → ℝ) (ha : 0 < a) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hscale : ∀ j, Z j=a*z j)
    (hS : ∀ t j, sinkhorn K r c (phase z t) j=lam t*phase q t j) :
    ∀ t j, sinkhorn K r c (phase Z t) j=(a*lam t)*phase q t j := by
  intro t j
  have hf : phase Z t=(fun j => a*phase z t j) := by funext j; exact hscale (back t j)
  rw [hf,sinkhorn_homogeneous (K:=K) (r:=r) (c:=c) (z:=phase z t) (s:=a) (ne_of_gt ha)
    (fun i => ne_of_gt (rowDen_pos hK (fun j => hz (back t j)) i))
    (fun j => ne_of_gt (colDen_pos hK hr (fun j => hz (back t j)) j))]
  rw [hS t j]
  ring

#print axioms actual_phase_mixture
#print axioms no_actual_phase_mixture
#print axioms no_actual_phase_mixture_weak_target
end
end BDRS.C4RowMixture
