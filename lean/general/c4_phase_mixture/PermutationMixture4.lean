import C4RowMixture

namespace BDRS.PermutationMixture4
open BDRS.Cycle BDRS.GradientOrder BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
abbrev T := Fin 4
variable {J : Type*} [Fintype J] [Nonempty J]

def phase (per : T → J ≃ J) (v : J → ℝ) (t : T) (j : J) : ℝ := v ((per t).symm j)
def L (per : T → J ≃ J) (Z s : J → ℝ) (t : T) : ℝ := ∑ j, Z j*s (per t j)
def response (per : T → J ≃ J) (Z s : J → ℝ) (j : J) : ℝ :=
  Z j/4*∑ t, s (per t j)/L per Z s t
def alpha (c Z q : J → ℝ) : ℝ := ∑ j, c j*Z j/q j
def target (c Z q : J → ℝ) (j : J) : ℝ := c j*Z j/(alpha c Z q*q j)
def separator (Y v : J → ℝ) : ℝ := ∑ j, Y j*v j

lemma alpha_pos {c Z q : J → ℝ} (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j) :
    0 < alpha c Z q :=
  Finset.sum_pos (fun j _ => div_pos (mul_pos (hc j) (hZ j)) (hq j)) Finset.univ_nonempty

lemma L_pos (per : T → J ≃ J) {Z s : J → ℝ} (hZ : ∀ j, 0 < Z j)
    (hs : ∀ j, 0 < s j) (t : T) : 0 < L per Z s t :=
  Finset.sum_pos (fun j _ => mul_pos (hZ j) (hs _)) Finset.univ_nonempty

lemma phase_normalizer (per : T → J ≃ J) (c Z q : J → ℝ)
    (hinv : ∀ t j, c (per t j)=c j) (t : T) :
    (∑ j, c j*phase per Z t j/phase per q t j)=alpha c Z q := by
  unfold phase alpha
  calc
    (∑ j, c j*Z ((per t).symm j)/q ((per t).symm j))=
        ∑ j, c (per t j)*Z ((per t).symm (per t j))/q ((per t).symm (per t j)) :=
      (Equiv.sum_comp (per t) _).symm
    _ = ∑ j, c j*Z j/q j := by simp only [Equiv.symm_apply_apply,hinv]

variable {I : Type*} [Fintype I] [Nonempty I]

lemma rowDen_reindex (per : T → J ≃ J) (K : I → J → ℝ) (Z : J → ℝ) (i : I) (t : T) :
    L per Z (K i) t=rowDen K (phase per Z t) i := by
  unfold L rowDen phase
  calc
    (∑ j, Z j*K i (per t j))=∑ j, K i (per t j)*Z ((per t).symm (per t j)) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Equiv.symm_apply_apply]
      ring
    _ = ∑ j, K i j*Z ((per t).symm j) :=
      Equiv.sum_comp (per t) (fun j => K i j*Z ((per t).symm j))

/-- Four actual positive phase equations give the common posterior mixture
for any finite column type and four marginal-preserving permutations. -/
theorem actual_phase_mixture (per : T → J ≃ J) {K : I → J → ℝ} {r : I → ℝ} {c Z q : J → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (per t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (phase per Z t) j=lam t*phase per q t j) :
    ∀ j, ∑ i, (r i/(∑ h, r h))*response per Z (K i) j=target c Z q j := by
  have hgradient : ∀ t j, colDen K r (phase per Z t) (per t j)/(∑ i, r i)=target c Z q j/Z j := by
    intro t j
    have hh := normalized_gradient_target hK hr hc (fun j => hZ ((per t).symm j))
      (fun j => hq ((per t).symm j)) (hlam t) (hS t) (per t j)
    change colDen K r (phase per Z t) (per t j)/(∑ i, r i)=
      (c (per t j)/phase per q t (per t j))/(∑ h, c h*phase per Z t h/phase per q t h) at hh
    rw [phase_normalizer per c Z q hinv t] at hh
    change colDen K r (phase per Z t) (per t j)/(∑ i, r i)=
      (c (per t j)/q ((per t).symm (per t j)))/alpha c Z q at hh
    rw [Equiv.symm_apply_apply,hinv] at hh
    have heq : (c j/q j)/alpha c Z q=target c Z q j/Z j := by
      unfold target
      field_simp [ne_of_gt (hq j),ne_of_gt (hZ j),ne_of_gt (alpha_pos hc hZ hq)]
      <;> ring
    exact hh.trans heq
  have hresponse (j : J) :
      (∑ i, (r i/(∑ h, r h))*response per Z (K i) j)=
        Z j/4*∑ t, colDen K r (phase per Z t) (per t j)/(∑ i, r i) := by
    unfold response colDen
    simp_rw [Finset.mul_sum,Finset.sum_div]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro t _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [←rowDen_reindex per K Z i t]
    ring
  intro j
  rw [hresponse]
  simp_rw [hgradient]
  norm_num [Fin.sum_univ_succ]
  field_simp [ne_of_gt (hZ j)]
  <;> ring

lemma separator_mixture (per : T → J ≃ J) (Y Z : J → ℝ) (w : I → ℝ) (s : I → J → ℝ) :
    (∑ i, w i*separator Y (response per Z (s i)))=
      separator Y (fun j => ∑ i, w i*response per Z (s i) j) := by
  unfold separator
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem no_actual_phase_of_response (per : T → J ≃ J) {K : I → J → ℝ} {r : I → ℝ} {c Z q Y : J → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (per t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hresponse : ∀ s : J → ℝ, (∀ j, 0 < s j) → 0 ≤ separator Y (response per Z s))
    (htarget : separator Y (target c Z q) < 0) :
    ¬ (∀ t j, sinkhorn K r c (phase per Z t) j=lam t*phase per q t j) := by
  intro hS
  have hmix := actual_phase_mixture per lam hK hr hc hZ hq hinv hlam hS
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hh : 0 ≤ ∑ i, (r i/(∑ h, r h))*separator Y (response per Z (K i)) :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (div_pos (hr i) hR).le (hresponse (K i) (hK i)))
  have hlin := separator_mixture per Y Z (fun i => r i/(∑ h, r h)) K
  have hp : (fun j => ∑ i, (r i/(∑ h, r h))*response per Z (K i) j)=target c Z q := funext hmix
  rw [hp] at hlin
  rw [hlin] at hh
  linarith

theorem scaled_phase_equations (per : T → J ≃ J) {K : I → J → ℝ} {r : I → ℝ} {c Z z q : J → ℝ} {a : ℝ}
    (lam : T → ℝ) (ha : 0 < a) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hscale : ∀ j, Z j=a*z j)
    (hS : ∀ t j, sinkhorn K r c (phase per z t) j=lam t*phase per q t j) :
    ∀ t j, sinkhorn K r c (phase per Z t) j=(a*lam t)*phase per q t j := by
  intro t j
  have hf : phase per Z t=(fun j => a*phase per z t j) := by funext j; exact hscale ((per t).symm j)
  rw [hf,sinkhorn_homogeneous (K:=K) (r:=r) (c:=c) (z:=phase per z t) (s:=a) (ne_of_gt ha)
    (fun i => ne_of_gt (rowDen_pos hK (fun j => hz ((per t).symm j)) i))
    (fun j => ne_of_gt (colDen_pos hK hr (fun j => hz ((per t).symm j)) j))]
  rw [hS t j]
  ring

#print axioms actual_phase_mixture
#print axioms no_actual_phase_of_response
end
end BDRS.PermutationMixture4
