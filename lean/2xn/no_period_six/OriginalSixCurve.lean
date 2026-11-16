import OriginalOneSided

namespace BDRS.TwoRow.NoSix
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.TwoRow BDRS.TwoRow.OneSided
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def scalarMatrix (k c : J → ℝ) (x : ℝ) (i : Fin 2) (j : J) : ℝ :=
  if i=0 then c j*k j*x/(1+k j*x) else c j/(1+k j*x)

lemma scaledOutput_scalarMatrix {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c z : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hz : ∀ j,0<z j) :
    scaledOutput K r c z=scalarMatrix (fun j => K 0 j/K 1 j) c (rowRatio K r z) := by
  funext i j
  have hD0 := rowDen_pos hK hz 0
  have hD1 := rowDen_pos hK hz 1
  have hcol : colDen K r z j=K 0 j*(r 0/rowDen K z 0)+K 1 j*(r 1/rowDen K z 1) := by
    simp only [colDen,Fin.sum_univ_two]
  have hcp : 0<K 0 j*(r 0/rowDen K z 0)+K 1 j*(r 1/rowDen K z 1) := by
    rw [←hcol]
    exact colDen_pos hK hr hz j
  have hpoly : 0<K 0 j*r 0*rowDen K z 1+K 1 j*r 1*rowDen K z 0 := by
    have hk0 := hK 0 j
    have hk1 := hK 1 j
    have hr0 := hr 0
    have hr1 := hr 1
    positivity
  have hden : 1+(K 0 j/K 1 j)*rowRatio K r z≠0 :=
    ne_of_gt (by nlinarith [mul_pos (div_pos (hK 0 j) (hK 1 j)) (rowRatio_pos hK hr hz)])
  fin_cases i
  · change r 0*K 0 j*(c j/colDen K r z j)/rowDen K z 0=
      c j*(K 0 j/K 1 j)*rowRatio K r z/(1+(K 0 j/K 1 j)*rowRatio K r z)
    rw [hcol]
    unfold rowRatio at hden ⊢
    field_simp [ne_of_gt hD0,ne_of_gt hD1,ne_of_gt (hr 0),ne_of_gt (hr 1),
      ne_of_gt (hK 1 j),ne_of_gt hcp,ne_of_gt hpoly,hden]
    <;> ring
  · change r 1*K 1 j*(c j/colDen K r z j)/rowDen K z 1=
      c j/(1+(K 0 j/K 1 j)*rowRatio K r z)
    rw [hcol]
    unfold rowRatio at hden ⊢
    field_simp [ne_of_gt hD0,ne_of_gt hD1,ne_of_gt (hr 0),ne_of_gt (hr 1),
      ne_of_gt (hK 1 j),ne_of_gt hcp,ne_of_gt hpoly,hden]
    <;> ring

lemma scalarMatrix_injective {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) {x y : ℝ} (hx : 0<x) (hy : 0<y)
    (heq : scalarMatrix k c x=scalarMatrix k c y) : x=y := by
  let j : J := Classical.arbitrary J
  have hh := congrFun (congrFun heq 1) j
  change c j/(1+k j*x)=c j/(1+k j*y) at hh
  have hdx : 0<1+k j*x := by nlinarith [mul_pos (hk j) hx]
  have hdy : 0<1+k j*y := by nlinarith [mul_pos (hk j) hy]
  have he := (div_eq_div_iff (ne_of_gt hdx) (ne_of_gt hdy)).1 hh
  have hp : (c j*k j)*x=(c j*k j)*y := by nlinarith
  exact mul_left_cancel₀ (ne_of_gt (mul_pos (hc j) (hk j))) hp

/-- Every actual matrix after its first update lies on this injective scalar curve. -/
theorem original_matrix_scalar_curve {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) (n : ℕ) :
    ((bdrsStep r c)^[n+1] (K,v)).1=
      scalarMatrix (fun j => K 0 j/K 1 j) c (originalScalar K r c v n) := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  have hh := congrArg Prod.fst (R3_orbit hK hr hQ hrec n)
  rw [hseed] at hh
  change ((bdrsStep r c)^[n+1] (K,v)).1=scaledOutput K r c (extrap (originalQ K r c v) n) at hh
  have hz : ∀ j,0<extrap (originalQ K r c v) n j :=
    fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  exact hh.trans (scaledOutput_scalarMatrix hK hr hz)

#print axioms scaledOutput_scalarMatrix
#print axioms scalarMatrix_injective
#print axioms original_matrix_scalar_curve
end
end BDRS.TwoRow.NoSix
