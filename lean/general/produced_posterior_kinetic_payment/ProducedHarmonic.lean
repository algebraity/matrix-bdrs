import ProducedPosteriorWindow

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 300000

def velocity (current previous : Index → ℝ) (j : Index) : ℝ := current j/previous j
def bare (current previous : Index → ℝ) (j : Index) : ℝ := (current j)^2/previous j
def nextVelocity (K : Index → Index → ℝ) (current previous : Index → ℝ) (j : Index) : ℝ :=
  ordinary K (bare current previous) j/current j
def velocityTrace (R : Index → ℝ) : ℝ := ∑ j,R j
def rowMean (K : Index → Index → ℝ) (current previous : Index → ℝ) (i : Index) : ℝ :=
  ∑ j,rowProb K current i j*velocity current previous j
def harmonicDen (K : Index → Index → ℝ) (current previous : Index → ℝ) (j : Index) : ℝ :=
  ∑ i,rowProb K current i j/rowMean K current previous i

lemma velocity_pos {current previous : Index → ℝ} (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j)
    (j : Index) : 0<velocity current previous j := div_pos (hc j) (hp j)
lemma bare_pos {current previous : Index → ℝ} (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j)
    (j : Index) : 0<bare current previous j := div_pos (sq_pos_of_pos (hc j)) (hp j)
lemma nextVelocity_pos {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    0<nextVelocity K current previous j := div_pos (ordinary_pos hK (bare_pos hc hp) j) (hc j)
lemma velocityTrace_pos {R : Index → ℝ} (hR : ∀ j,0<R j) : 0<velocityTrace R :=
  Finset.sum_pos (fun j _ => hR j) Finset.univ_nonempty
lemma velocity_le_trace {R : Index → ℝ} (hR : ∀ j,0<R j) (j : Index) : R j≤velocityTrace R :=
  Finset.single_le_sum (fun k _ => (hR k).le) (Finset.mem_univ j)
lemma rowMean_pos {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (i : Index) :
    0<rowMean K current previous i :=
  Finset.sum_pos (fun j _ => mul_pos (rowProb_pos hK hc i j) (velocity_pos hc hp j)) Finset.univ_nonempty
lemma harmonicDen_pos {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    0<harmonicDen K current previous j :=
  Finset.sum_pos (fun i _ => div_pos (rowProb_pos hK hc i j) (rowMean_pos hK hc hp i)) Finset.univ_nonempty

lemma rowMean_actual (K : Index → Index → ℝ) (current previous : Index → ℝ) (i : Index) :
    rowMean K current previous i=rowDen K (bare current previous) i/rowDen K current i := by
  unfold rowMean rowDen
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [rowProb,rowDen,velocity,bare]
  ring

lemma harmonicDen_actual {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    harmonicDen K current previous j=current j*colDen K ones (bare current previous) j := by
  unfold harmonicDen colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [rowMean_actual]
  dsimp [rowProb,ones]
  field_simp [ne_of_gt (rowDen_pos hK hc i),ne_of_gt (rowDen_pos hK (bare_pos hc hp) i)]
  <;> ring

/-- Exact same-current harmonic law for the actual positive physical map. -/
lemma actual_harmonic_velocity {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    nextVelocity K current previous j=1/harmonicDen K current previous j := by
  rw [harmonicDen_actual hK hc hp]
  unfold nextVelocity ordinary sinkhorn
  dsimp [ones]
  field_simp

lemma rowMean_upper {K : Index → Index → ℝ} {current previous : Index → ℝ} {H : ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j)
    (hR : ∀ j,velocity current previous j≤H) (i : Index) : rowMean K current previous i≤H := by
  calc
    rowMean K current previous i≤∑ j,rowProb K current i j*H :=
      Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hR j) (rowProb_pos hK hc i j).le)
    _ = H := by rw [←Finset.sum_mul,rowProb_sum hK hc,one_mul]

lemma harmonic_velocity_upper {K : Index → Index → ℝ} {current previous : Index → ℝ} {H : ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j)
    (hH : 0<H) (hR : ∀ j,velocity current previous j≤H) (j : Index) :
    nextVelocity K current previous j≤H/mass K current j := by
  have hden : mass K current j/H≤harmonicDen K current previous j := by
    unfold mass harmonicDen
    rw [Finset.sum_div]
    exact Finset.sum_le_sum (fun i _ => div_le_div_of_nonneg_left (rowProb_pos hK hc i j).le
      (rowMean_pos hK hc hp i) (rowMean_upper hK hc hR i))
  rw [actual_harmonic_velocity hK hc hp]
  have hh := one_div_le_one_div_of_le (div_pos (mass_pos hK hc j) hH) hden
  simpa only [one_div_div] using hh

/-- The actual produced-state window pays a uniform trace factor7,
without any contrast/rank/near-diagonal or incoming-velocity premise. -/
theorem actual_produced_trace_bound {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    velocityTrace (nextVelocity K (ordinary K z) previous)≤
      7*velocityTrace (velocity (ordinary K z) previous) := by
  have hc := ordinary_pos hK hz
  have hR := velocity_pos hc hp
  have hT := velocityTrace_pos hR
  have hupper (j : Index) : nextVelocity K (ordinary K z) previous j≤
      ((7:ℝ)/3)*velocityTrace (velocity (ordinary K z) previous) := by
    have hh := harmonic_velocity_upper hK hc hp hT (velocity_le_trace hR) j
    have hw := (actual_output_mass_window hK hz j).1
    have hm := mass_pos hK hc j
    have hdiv : velocityTrace (velocity (ordinary K z) previous)/mass K (ordinary K z) j≤
        ((7:ℝ)/3)*velocityTrace (velocity (ordinary K z) previous) := by
      apply (div_le_iff₀ hm).2
      nlinarith [mul_le_mul_of_nonneg_left hw hT.le]
    exact hh.trans hdiv
  have hs : (∑ j,nextVelocity K (ordinary K z) previous j)≤
      ∑ _ : Index,((7:ℝ)/3)*velocityTrace (velocity (ordinary K z) previous) :=
    Finset.sum_le_sum (fun j _ => hupper j)
  norm_num [velocityTrace] at hs ⊢
  nlinarith

#print axioms actual_harmonic_velocity
#print axioms actual_produced_trace_bound
end
end BDRS.ProducedPosterior
