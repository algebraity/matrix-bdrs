import OverlapPrimitives
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Data.Finset.Lattice.Fold

namespace BDRS.Oscillation
open Filter
open scoped BigOperators Topology
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

def osc (v : J → ℝ) : ℝ := Finset.univ.sup' Finset.univ_nonempty
  (fun p : J × J => v p.1-v p.2)

lemma difference_le_osc (v : J → ℝ) (j l : J) : v j-v l ≤ osc v :=
  Finset.le_sup' (fun p : J × J => v p.1-v p.2) (Finset.mem_univ (j,l))
lemma osc_le {v : J → ℝ} {b : ℝ} (h : ∀ j l, v j-v l ≤ b) : osc v ≤ b :=
  Finset.sup'_le Finset.univ_nonempty _ (fun p _ => h p.1 p.2)
lemma osc_nonneg (v : J → ℝ) : 0 ≤ osc v := by
  have h := difference_le_osc v (Classical.arbitrary J) (Classical.arbitrary J)
  simpa using h
lemma osc_congr {v w : J → ℝ} (h : ∀ j l, v j-v l = w j-w l) : osc v = osc w := by
  exact Finset.sup'_congr Finset.univ_nonempty rfl (fun p _ => h p.1 p.2)
lemma norm_le_osc {v : J → ℝ} (j0 : J) (h0 : v j0 = 0) : ‖v‖ ≤ osc v := by
  apply (pi_norm_le_iff_of_nonneg (osc_nonneg v)).2
  intro j
  have h1 := difference_le_osc v j j0
  have h2 := difference_le_osc v j0 j
  rw [h0] at h1 h2
  rw [Real.norm_eq_abs,abs_le]
  constructor <;> linarith
lemma osc_le_two_norm (v : J → ℝ) : osc v ≤ 2*‖v‖ := by
  apply osc_le
  intro j l
  have h1 := norm_le_pi_norm v j
  have h2 := norm_le_pi_norm v l
  rw [Real.norm_eq_abs,abs_le] at h1 h2
  linarith
lemma osc_inertial (v w : J → ℝ) : osc (fun j => 2*v j-w j) ≤ 2*osc v+osc w := by
  apply osc_le
  intro j l
  have h1 := difference_le_osc v j l
  have h2 := difference_le_osc w l j
  nlinarith

/-- A normalized oscillation contraction with κ<1/3 has a fixed point and every inertial orbit converges. -/
theorem normalized_inertial_converges {G : (J → ℝ) → J → ℝ} {κ : ℝ} {x : ℕ → J → ℝ}
    (j0 : J) (hκ : 0 ≤ κ) (hκ3 : κ < 1/3)
    (hnorm : ∀ v, G v j0 = 0)
    (hcontract : ∀ v w, osc (G v-G w) ≤ κ*osc (v-w))
    (hrec : ∀ n, x (n+2) = G (fun j => 2*x (n+1) j-x n j)) :
    ∃ s : J → ℝ, G s = s ∧ Tendsto x atTop (𝓝 s) := by
  let k : NNReal := ⟨2*κ,by positivity⟩
  have hk : (k:ℝ) < 1 := by change 2*κ < 1; linarith
  have hLip : LipschitzWith k G := by
    apply LipschitzWith.of_dist_le_mul
    intro v w
    rw [dist_eq_norm,dist_eq_norm]
    calc
      ‖G v-G w‖ ≤ osc (G v-G w) := norm_le_osc j0 (by simp [hnorm])
      _ ≤ κ*osc (v-w) := hcontract v w
      _ ≤ κ*(2*‖v-w‖) := mul_le_mul_of_nonneg_left (osc_le_two_norm _) hκ
      _ = (k:ℝ)*‖v-w‖ := by change κ*(2*‖v-w‖) = (2*κ)*‖v-w‖; ring
  have hG : ContractingWith k G := ⟨hk,hLip⟩
  let s := hG.fixedPoint G
  have hs : G s = s := hG.fixedPoint_isFixedPt
  have hs0 : s j0 = 0 := by rw [←hs]; exact hnorm s
  let e : ℕ → ℝ := fun n => osc (x n-s)
  have he : ∀ n, 0 ≤ e n := fun n => osc_nonneg _
  have her : ∀ n, e (n+2) ≤ κ*(2*e (n+1)+e n) := by
    intro n
    dsimp [e]
    rw [hrec n]
    calc
      osc (G (fun j => 2*x (n+1) j-x n j)-s) =
          osc (G (fun j => 2*x (n+1) j-x n j)-G s) := by rw [hs]
      _ ≤
          κ*osc ((fun j => 2*x (n+1) j-x n j)-s) := hcontract _ _
      _ = κ*osc (fun j => 2*(x (n+1) j-s j)-(x n j-s j)) := by
        congr 2
        ext j
        simp only [Pi.sub_apply]
        ring
      _ ≤ κ*(2*osc (x (n+1)-s)+osc (x n-s)) :=
        mul_le_mul_of_nonneg_left (osc_inertial _ _) hκ
  have hezero := BDRS.OverlapPrimitives.inertial_error_tendsto_zero hκ hκ3 he her
  have hnzero : Tendsto (fun n => ‖x (n+2)-s‖) atTop (𝓝 0) := by
    have htail := hezero.comp (tendsto_add_atTop_nat 2)
    have hb : ∀ n, ‖x (n+2)-s‖ ≤ e (n+2) := by
      intro n
      apply norm_le_osc j0
      simp only [Pi.sub_apply,hrec n,hnorm,hs0,sub_self]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds htail
      (fun n => norm_nonneg _) hb
  have ht : Tendsto (fun n => x (n+2)) atTop (𝓝 s) := tendsto_iff_norm_sub_tendsto_zero.2 hnzero
  exact ⟨s,hs,(tendsto_add_atTop_iff_nat 2).1 ht⟩

#print axioms normalized_inertial_converges
end
end BDRS.Oscillation
