import PosteriorOverlap

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 250000

abbrev Index := Fin 3
def ones : Index → ℝ := fun _ => 1
def ordinary (K : Index → Index → ℝ) (z : Index → ℝ) : Index → ℝ :=
  sinkhorn K ones ones z
def mass (K : Index → Index → ℝ) (z : Index → ℝ) (j : Index) : ℝ :=
  ∑ i,rowProb K z i j
def columnProjection (K : Index → Index → ℝ) (z : Index → ℝ) (i j : Index) : ℝ :=
  rowProb K z i j/mass K z j
def projectedRowMass (K : Index → Index → ℝ) (z : Index → ℝ) (i : Index) : ℝ :=
  ∑ j,columnProjection K z i j

lemma ones_pos (j : Index) : 0<ones j := by norm_num [ones]
lemma mass_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) : 0<mass K z j :=
  Finset.sum_pos (fun i _ => rowProb_pos hK hz i j) Finset.univ_nonempty
lemma ordinary_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) : 0<ordinary K z j :=
  div_pos (ones_pos j) (colDen_pos hK ones_pos hz j)
lemma mass_sum {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) : ∑ j,mass K z j=3 := by
  unfold mass
  rw [Finset.sum_comm]
  simp_rw [rowProb_sum hK hz]
  norm_num
lemma posterior_le_mass {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i j : Index) : rowProb K z i j≤mass K z j :=
  Finset.single_le_sum (fun l _ => (rowProb_pos hK hz l j).le) (Finset.mem_univ i)
lemma mass_le_three {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) : mass K z j≤3 := by
  have hh := Finset.single_le_sum (fun l _ => (mass_pos hK hz l).le) (Finset.mem_univ j)
  simpa only [mass_sum hK hz] using hh

lemma mass_eq_colDen (K : Index → Index → ℝ) (z : Index → ℝ) (j : Index) :
    mass K z j=z j*colDen K ones z j := by
  unfold mass colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  dsimp [rowProb,ones]
  ring
lemma ordinary_eq_div_mass {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) :
    ordinary K z j=z j/mass K z j := by
  rw [mass_eq_colDen]
  change 1/colDen K ones z j=z j/(z j*colDen K ones z j)
  field_simp [ne_of_gt (hz j),ne_of_gt (colDen_pos hK ones_pos hz j)]

lemma columnProjection_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i j : Index) :
    0<columnProjection K z i j := div_pos (rowProb_pos hK hz i j) (mass_pos hK hz j)
lemma projectedRowMass_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i : Index) :
    0<projectedRowMass K z i :=
  Finset.sum_pos (fun j _ => columnProjection_pos hK hz i j) Finset.univ_nonempty
lemma columnProjection_sum {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) :
    ∑ i,columnProjection K z i j=1 := by
  unfold columnProjection
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (mass_pos hK hz j))

lemma columnProjection_actual {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i j : Index) :
    columnProjection K z i j=K i j*ordinary K z j/rowDen K z i := by
  rw [ordinary_eq_div_mass hK hz]
  unfold columnProjection rowProb
  ring
lemma projectedRowMass_actual {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i : Index) :
    projectedRowMass K z i=rowDen K (ordinary K z) i/rowDen K z i := by
  unfold projectedRowMass
  simp_rw [columnProjection_actual hK hz]
  rw [←Finset.sum_div]
  rfl

/-- The next row projection is the ACTUAL SAME-kernel projection at S(z). -/
lemma actual_next_posterior {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i j : Index) :
    rowProb K (ordinary K z) i j=columnProjection K z i j/projectedRowMass K z i := by
  rw [columnProjection_actual hK hz,projectedRowMass_actual hK hz]
  unfold rowProb
  field_simp [ne_of_gt (rowDen_pos hK hz i),ne_of_gt (rowDen_pos hK (ordinary_pos hK hz) i)]

#print axioms actual_next_posterior
end
end BDRS.ProducedPosterior
