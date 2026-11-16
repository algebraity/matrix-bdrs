import RealCovariantSix
import OrbitBlocks

namespace BDRS.OrbitBlocksSix
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {L : Type*} [Fintype L] [Nonempty L]

instance rows_nonempty (period : L → Fin 4) : Nonempty (Rows period) := by
  let l : L := Classical.arbitrary L
  exact ⟨⟨l,0⟩⟩

/-- Exact real block-response equations imply a valid actual six-cycle for every mixture of1/2/3/6orbits. -/
theorem positive_real_block_counterexample (q : C6 → ℝ) (period : L → Fin 4)
    (s : (l : L) → Fin (periodLength (period l)) → ℝ) (w : L → ℝ)
    (hq : ∀ j, 0<q j) (hrot : Function.Injective (fun k : C6 => RealRotatingSix.rot k q))
    (hs : ∀ l j, 0<s l j) (hw : ∀ l, 0<w l)
    (hbalance : ∀ j, (∑ l, w l*response period s (RealRotatingSix.z q) l j)=RealRotatingSix.target q j) :
    RealRotatingSix.CertifiedKernel q (kernel period s) (rowMass period w) := by
  apply RealRotatingSix.positive_covariant_counterexample hq hrot (kernel_pos hs) (rowMass_pos hw)
    (rowPerm period) (kernel_covariant period s) (mass_covariant period w)
  intro j
  rw [balance_identity]
  exact hbalance j

/-- Probability normalization of block weights is a consequence of the six exact equations. -/
theorem weights_sum_one (q : C6 → ℝ) (period : L → Fin 4)
    (s : (l : L) → Fin (periodLength (period l)) → ℝ) (w : L → ℝ)
    (hq : ∀ j, 0<q j) (hs : ∀ l j, 0<s l j)
    (hbalance : ∀ j, (∑ l, w l*response period s (RealRotatingSix.z q) l j)=RealRotatingSix.target q j) : (∑ l, w l)=1 := by
  rw [←rowMass_sum period w]
  apply RealRotatingSix.row_mass_of_balance hq (kernel_pos hs)
  intro j
  rw [balance_identity]
  exact hbalance j

def periods18 (_ : Fin 3) : Fin 4 := 3
def periods23 : Fin 5 → Fin 4 := ![2,3,1,3,3]
def periods24 : Fin 6 → Fin 4 := ![2,3,1,3,3,0]
def periods30 (_ : Fin 5) : Fin 4 := 3
def periods42 (_ : Fin 7) : Fin 4 := 3
def periods44 (l : Fin 8) : Fin 4 := if l=7 then 1 else 3
def periods48 (_ : Fin 8) : Fin 4 := 3

lemma rows18 : Fintype.card (Rows periods18)=18 := by
  rw [card_rows]
  norm_num [periods18,periodLength,Fin.sum_univ_succ]
lemma rows23 : Fintype.card (Rows periods23)=23 := by
  rw [card_rows]
  norm_num [periods23,periodLength,Fin.sum_univ_succ]
lemma rows24 : Fintype.card (Rows periods24)=24 := by
  rw [card_rows]
  norm_num [periods24,periodLength,Fin.sum_univ_succ]
lemma rows30 : Fintype.card (Rows periods30)=30 := by
  rw [card_rows]
  norm_num [periods30,periodLength,Fin.sum_univ_succ]
lemma rows42 : Fintype.card (Rows periods42)=42 := by
  rw [card_rows]
  norm_num [periods42,periodLength,Fin.sum_univ_succ]
lemma rows44 : Fintype.card (Rows periods44)=44 := by
  rw [card_rows]
  norm_num [periods44,periodLength,Fin.sum_univ_succ]
lemma rows48 : Fintype.card (Rows periods48)=48 := by
  rw [card_rows]
  norm_num [periods48,periodLength,Fin.sum_univ_succ]

#print axioms positive_real_block_counterexample
#print axioms weights_sum_one
end
end BDRS.OrbitBlocksSix
