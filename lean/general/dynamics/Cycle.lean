import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Logic.Function.Iterate

namespace BDRS.Cycle
open Filter
open scoped Topology BigOperators
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Multiplication of a positive matrix by a vector. -/
def rowDen (K : I → J → ℝ) (z : J → ℝ) (i : I) : ℝ := ∑ j, K i j * z j

/-- The denominator of a Sinkhorn column scaling. -/
def colDen (K : I → J → ℝ) (r : I → ℝ) (z : J → ℝ) (j : J) : ℝ :=
  ∑ i, K i j * (r i / rowDen K z i)

def sinkhorn (K : I → J → ℝ) (r : I → ℝ) (c z : J → ℝ) (j : J) : ℝ :=
  c j / colDen K r z j

def rowUpdate (X : I → J → ℝ) (r : I → ℝ) (v : J → ℝ) (i : I) : ℝ :=
  r i / rowDen X v i

def colUpdate (X : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) (j : J) : ℝ :=
  c j / ∑ i, X i j * rowUpdate X r v i

def matrixUpdate (X : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) (i : I) (j : J) : ℝ :=
  rowUpdate X r v i * X i j * colUpdate X r c v j

lemma rowDen_pos {K : I → J → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i : I) : 0 < rowDen K z i := by
  exact Finset.sum_pos (fun j _ => mul_pos (hK i j) (hz j)) Finset.univ_nonempty

lemma colDen_pos {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (j : J) :
    0 < colDen K r z j := by
  exact Finset.sum_pos (fun i _ => mul_pos (hK i j)
    (div_pos (hr i) (rowDen_pos hK hz i))) Finset.univ_nonempty

/-- Finite sums factor exactly under arbitrary positive row/column scalings. -/
lemma rowDen_scaled (K : I → J → ℝ) (d : I → ℝ) (q qprev : J → ℝ) (s : ℝ) (i : I) :
    rowDen (fun i j => d i * K i j * q j) (fun j => s * q j / qprev j) i =
    d i * s * rowDen K (fun j => (q j)^2 / qprev j) i := by
  unfold rowDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- One original BDRS step, with the arbitrary scalar of the auxiliary vector retained. -/
theorem step_from_scalings {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {d : I → ℝ} {q qprev qnext : J → ℝ} {s α : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hd : ∀ i, 0 < d i) (hq : ∀ j, 0 < q j) (hp : ∀ j, 0 < qprev j)
    (hs : 0 < s)
    (hS : ∀ j, sinkhorn K r c (fun j => (q j)^2/qprev j) j = α*qnext j) :
    (∀ j, colUpdate (fun i j => d i*K i j*q j) r c
      (fun j => s*q j/qprev j) j = s*α*qnext j/q j) ∧
    (∀ i j, matrixUpdate (fun i j => d i*K i j*q j) r c
      (fun j => s*q j/qprev j) i j =
      α*r i*K i j*qnext j/rowDen K (fun j => (q j)^2/qprev j) i) := by
  let z : J → ℝ := fun j => (q j)^2/qprev j
  have hz : ∀ j, 0 < z j := fun j => div_pos (sq_pos_of_pos (hq j)) (hp j)
  have hD : ∀ i, rowDen K z i ≠ 0 := fun i => ne_of_gt (rowDen_pos hK hz i)
  have hC : ∀ j, colDen K r z j ≠ 0 := fun j => ne_of_gt (colDen_pos hK hr hz j)
  have hu : ∀ i, rowUpdate (fun i j => d i*K i j*q j) r
      (fun j => s*q j/qprev j) i = r i/(d i*s*rowDen K z i) := by
    intro i
    unfold rowUpdate
    rw [rowDen_scaled]
  have hvden : ∀ j, (∑ i, (d i*K i j*q j) *
      rowUpdate (fun i j => d i*K i j*q j) r (fun j => s*q j/qprev j) i) =
      q j/s*colDen K r z j := by
    intro j
    unfold colDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [hu]
    field_simp [ne_of_gt (hd i), ne_of_gt hs, hD i]
    <;> ring
  have hv : ∀ j, colUpdate (fun i j => d i*K i j*q j) r c
      (fun j => s*q j/qprev j) j = s*α*qnext j/q j := by
    intro j
    unfold colUpdate
    rw [hvden]
    have hSj : c j/colDen K r z j = α*qnext j := hS j
    calc
      c j/(q j/s*colDen K r z j) = s/q j*(c j/colDen K r z j) := by
        field_simp [ne_of_gt (hq j), ne_of_gt hs, hC j]
        <;> ring
      _ = _ := by rw [hSj]; ring
  refine ⟨hv, ?_⟩
  intro i j
  unfold matrixUpdate
  rw [hu, hv]
  change r i/(d i*s*rowDen K z i) * (d i*K i j*q j) * (s*α*qnext j/q j) =
    α*r i*K i j*qnext j/rowDen K z i
  field_simp [ne_of_gt (hd i), ne_of_gt (hq j), ne_of_gt hs, hD i]
  <;> ring

end
end BDRS.Cycle
