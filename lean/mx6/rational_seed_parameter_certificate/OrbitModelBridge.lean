import ModelBounds
import NormalizedRows
import OrbitBlocks

namespace BDRS.RationalRoot
open BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
variable {L : Type*} [Fintype L]

def blockSeeds (periods : L → Fin 4) (center : L → Fin 6 → ℝ)
    (controls : L → Fin 6 → Option (Fin 6)) (t : Fin 6 → ℝ)
    (l : L) (k : Fin (periodLength (periods l))) : ℝ :=
  center l (k.val:Fin 6)*factor (controls l (k.val:Fin 6)) t
def blockRaw (periods : L → Fin 4) (center : L → Fin 6 → ℝ) (z : Fin 6 → ℝ)
    (i : Rows periods) (j : Fin 6) : ℝ :=
  center i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)*z j
def blockSeedControls (periods : L → Fin 4) (controls : L → Fin 6 → Option (Fin 6))
    (i : Rows periods) (j : Fin 6) : Option (Fin 6) :=
  controls i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)

lemma blockRaw_positive {periods : L → Fin 4} {center : L → Fin 6 → ℝ} {z : Fin 6 → ℝ}
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) : ∀ i j, 0<blockRaw periods center z i j :=
  fun i j => mul_pos (hc _ _) (hz j)

lemma block_numerator_eq (periods : L → Fin 4) (center : L → Fin 6 → ℝ)
    (controls : L → Fin 6 → Option (Fin 6)) (z t : Fin 6 → ℝ) (i : Rows periods) (j : Fin 6) :
    blockRaw periods center z i j*factor (blockSeedControls periods controls i j) t=
      kernel periods (blockSeeds periods center controls t) i j*z j := by
  unfold blockRaw blockSeedControls kernel blockSeeds
  ring

lemma normalized_block_posterior_eq {periods : L → Fin 4} {center : L → Fin 6 → ℝ}
    {controls : L → Fin 6 → Option (Fin 6)} {z t : Fin 6 → ℝ}
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) (ht : ∀ h, 0<t h)
    (i : Rows periods) (j : Fin 6) :
    posterior (normalizeRow (blockRaw periods center z i)) (blockSeedControls periods controls i) t j=
      kernel periods (blockSeeds periods center controls t) i j*z j/
        BDRS.Cycle.rowDen (kernel periods (blockSeeds periods center controls t)) z i := by
  rw [normalized_posterior_eq (blockRaw_positive hc hz i) ht]
  rw [block_numerator_eq]
  congr 1
  unfold BDRS.Cycle.rowDen
  apply Finset.sum_congr rfl
  intro h _
  exact block_numerator_eq periods center controls z t i h

/-- The normalized finite mixture is exactly the orbit certificate residual.
This proof covers every divisor orbit length, including the proper two-row block. -/
theorem normalized_block_model_eq {periods : L → Fin 4} {center : L → Fin 6 → ℝ}
    {controls : L → Fin 6 → Option (Fin 6)} {z t : Fin 6 → ℝ}
    (bw : L → ℝ) (cm : L → Option (Fin 6)) (target : Fin 6 → ℝ)
    (hc : ∀ l j, 0<center l j) (hz : ∀ j, 0<z j) (ht : ∀ h, 0<t h) (j : Fin 6) :
    model (fun i => normalizeRow (blockRaw periods center z i)) (blockSeedControls periods controls)
      (rowMass periods bw) (fun i => cm i.1) target t j=
      (∑ l, (bw l*factor (cm l) t)*response periods (blockSeeds periods center controls t) z l j)-target j := by
  unfold model
  simp_rw [normalized_block_posterior_eq hc hz ht]
  congr 1
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro l _
  unfold response
  rw [Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [rowDen_kernel]
  unfold rowMass kernel
  ring

#print axioms normalized_block_model_eq
end
end BDRS.RationalRoot
