import TerminalProbabilitySensitivity

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

lemma stochastic_composition_l1_bound {I J : Type*} [Fintype I] [Fintype J]
    {A Ad : I → J → ℝ} {p pd : I → ℝ} {Lp La : ℝ}
    (hA : ∀ i j,0≤A i j) (hAsum : ∀ i,∑ j,A i j=1)
    (hp : ∀ i,0≤p i) (hpsum : ∑ i,p i=1)
    (hAd : ∀ i,∑ j,|Ad i j|≤Lp) (hpd : ∑ i,|pd i|≤La) :
    ∑ j,|∑ i,(pd i*A i j+p i*Ad i j)|≤La+Lp := by
  have hweighted : (∑ i,p i*(∑ j,|Ad i j|))≤Lp := by
    calc
      (∑ i,p i*(∑ j,|Ad i j|)) ≤ ∑ i,p i*Lp :=
        Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hAd i) (hp i))
      _ = Lp := by rw [←Finset.sum_mul,hpsum,one_mul]
  calc
    (∑ j,|∑ i,(pd i*A i j+p i*Ad i j)|) ≤
        ∑ j,∑ i,(|pd i| *A i j+p i* |Ad i j|) := by
      apply Finset.sum_le_sum
      intro j _
      calc
        |∑ i,(pd i*A i j+p i*Ad i j)| ≤ ∑ i,|pd i*A i j+p i*Ad i j| :=
          Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ i,(|pd i| *A i j+p i* |Ad i j|) := by
          apply Finset.sum_le_sum
          intro i _
          calc
            |pd i*A i j+p i*Ad i j| ≤ |pd i*A i j|+|p i*Ad i j| := abs_add_le _ _
            _ = |pd i| *A i j+p i* |Ad i j| := by
              rw [abs_mul,abs_mul,abs_of_nonneg (hA i j),abs_of_nonneg (hp i)]
    _ = (∑ i,|pd i|)+(∑ i,p i*(∑ j,|Ad i j|)) := by
      rw [Finset.sum_comm]
      simp_rw [Finset.sum_add_distrib,←Finset.mul_sum,hAsum,mul_one]
    _ ≤ La+Lp := add_le_add hpd hweighted

lemma probability_difference_l1_le {J : Type*} [Fintype J]
    {a b : J → ℝ} {A B : ℝ} (ha : ∑ j,|a j|≤A) (hb : ∑ j,|b j|≤B) :
    ∑ j,|a j-b j|≤A+B := by
  calc
    (∑ j,|a j-b j|) ≤ ∑ j,(|a j|+|b j|) :=
      Finset.sum_le_sum (fun j _ => abs_sub _ _)
    _ = (∑ j,|a j|)+(∑ j,|b j|) := Finset.sum_add_distrib
    _ ≤ A+B := add_le_add ha hb

/-- Exact actual row-probability derivative on an exponential input path. -/
lemma rowProb_input_hasDerivAt {I J : Type*} [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] {K : I → J → ℝ}
    (hK : ∀ i j,0<K i j) (x v : J → ℝ) (t : ℝ) (i : I) (j : J) :
    HasDerivAt (fun u => rowProb K (expPath x v u) i j)
      (rowProb K (expPath x v t) i j*
        (v j-∑ h,rowProb K (expPath x v t) i h*v h)) t := by
  let a : ℝ → J → ℝ := fun u h => K i h*expPath x v u h
  have hden : (∑ h,a t h)≠0 := ne_of_gt (rowDen_pos hK (fun _ => Real.exp_pos _) i)
  have ha : ∀ h,HasDerivAt (fun u => a u h) (a t h*((0:ℝ)+v h)) t := by
    intro h
    convert (expPath_derivative x v t h).const_mul (K i h) using 1 <;>
      dsimp [a] <;> ring
  exact normalizedWeights_hasDerivAt hden ha j

lemma posterior_input_hasDerivAt {I J : Type*} [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] {K : I → J → ℝ} {r : I → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (x v : J → ℝ) (t : ℝ) (i : I) (j : J) :
    let A := rowProb K (expPath x v t)
    let alpha := posterior r A
    HasDerivAt (fun u => posterior r (rowProb K (expPath x v u)) i j)
      (alpha i j*((-∑ h,A i h*v h)-
        ∑ l,alpha l j*(-∑ h,A l h*v h))) t := by
  dsimp only
  let a : ℝ → I → ℝ := fun u l => r l*rowProb K (expPath x v u) l j
  let vel : I → ℝ := fun l => -∑ h,rowProb K (expPath x v t) l h*v h
  have hden : (∑ l,a t l)≠0 := ne_of_gt (Finset.sum_pos
    (fun l _ => mul_pos (hr l) (rowProb_pos hK (fun _ => Real.exp_pos _) l j)) Finset.univ_nonempty)
  have ha : ∀ l,HasDerivAt (fun u => a u l) (a t l*(v j+vel l)) t := by
    intro l
    convert (rowProb_input_hasDerivAt hK x v t l j).const_mul (r l) using 1 <;>
      dsimp [a,vel] <;> ring
  exact normalizedWeights_hasDerivAt hden ha i

#print axioms stochastic_composition_l1_bound
#print axioms rowProb_input_hasDerivAt
#print axioms posterior_input_hasDerivAt
end
end BDRS.CalibrationTerminal
