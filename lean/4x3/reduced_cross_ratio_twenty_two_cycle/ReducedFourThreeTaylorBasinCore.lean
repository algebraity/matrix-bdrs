import ReducedFourThreeTaylorTransport
import ReducedFourThreeTaylorOrthant

namespace BDRS.ReducedFourThree
open BDRS.ProjectiveCycle Filter Metric Set Taylor
open scoped Topology Matrix.Norms.Operator BigOperators
noncomputable section

private def axes : List Powers := [⟨1,0,0,0⟩,⟨0,1,0,0⟩,⟨0,0,1,0⟩,⟨0,0,0,1⟩]

def initialPolynomial (n d : ℤ) (i : State) : Poly :=
  List.ofFn fun j : State =>
    (axes[j.val]'(by simpa only [axes, List.length_cons, List.length_nil] using j.isLt),
      (n*chartNum i j*unit)/(d*chartDen))

private lemma initial_valid (n d : ℤ) (i : State) : Valid (initialPolynomial n d i) := by
  intro t ht
  obtain ⟨j, rfl⟩ := List.mem_ofFn.1 ht
  fin_cases j <;> change 0 < (1 : ℕ) <;> decide

structure TaylorBasinData where
  periods : ℕ
  radiusNum : ℤ
  radiusDen : ℤ
  degree : ℕ
  poly : Fin (22*periods+1) → State → Poly
  phaseError : Fin (22*periods+1) → State → ℤ
  defect : Fin (22*periods+1) → State → ℤ
  stepError : Fin (22*periods) → State → ℤ
  terminal : State → Model
  orthantCap : State → ℤ
  bound : ℤ

def TaylorBasinData.horizon (a : TaylorBasinData) : ℕ := 22*a.periods

def TaylorBasinData.finalIndex (a : TaylorBasinData) : Fin (a.horizon+1) := ⟨a.horizon, by omega⟩

def TaylorBasinData.phaseModelInput (a : TaylorBasinData) (n : Fin (a.horizon+1)) (i : State) : Model :=
  ⟨a.poly n i,a.phaseError n i⟩

def TaylorBasinData.defectAt (a : TaylorBasinData) (n : ℕ) (i : State) : ℤ :=
  a.defect (phaseIndex a.horizon n) i

structure TaylorBasinData.Checked (a : TaylorBasinData) : Prop where
  periods_pos : 0 < a.periods
  radiusNum_pos : 0 < a.radiusNum
  radiusDen_pos : 0 < a.radiusDen
  radius_le_one : a.radiusNum ≤ a.radiusDen
  degree_ge_two : 2 ≤ a.degree
  initial : ∀ i, a.poly 0 i = initialPolynomial a.radiusNum a.radiusDen i
  seedDefect : ∀ i, (25 : ℤ) ≤ a.defect 0 i
  phase : ∀ (t : Fin a.horizon) i,
    phaseModel a.degree (stepTime t.val) (a.phaseModelInput t.castSucc) i =
      some ⟨a.poly t.succ i,a.stepError t i⟩
  stepDefect : ∀ (t : Fin a.horizon) i,
    phaseDefect (a.phaseModelInput t.castSucc) i ⟨a.poly t.succ i,a.stepError t i⟩ ≤
      a.defect t.succ i
  error : ∀ (n : Fin (a.horizon+1)) i, errorCost a.defectAt n.val i ≤ a.phaseError n i
  error_nonneg : ∀ n i, 0 ≤ a.phaseError n i
  phaseCap : ∀ n i, (a.phaseModelInput n i).cap ≤ unit/5
  terminalCheck : ∀ i, chartPolynomial (a.poly a.finalIndex) i = some (a.terminal i)
  orthants : ∀ (i : State) (o : Orthant),
    positiveMass (a.terminal i).poly o ≤ a.orthantCap i ∧
      negativeMass (a.terminal i).poly o ≤ a.orthantCap i
  terminalBound : ∀ i, a.orthantCap i+(a.terminal i).error+chartErrorCost a.defectAt a.horizon i+200 ≤ a.bound
  contraction : a.bound*a.radiusDen < unit*a.radiusNum
  bound_nonneg : 0 ≤ a.bound

def TaylorBasinData.ballRadius (a : TaylorBasinData) : ℝ :=
  (a.radiusNum : ℝ)/a.radiusDen

def TaylorBasinData.factor (a : TaylorBasinData) : ℝ := amount a.bound/a.ballRadius

def initialDeviation (u : Controls → ℝ) (v : Coordinates) : Coordinates :=
  fun i => v i/phaseCoords u 0 i

private lemma phase_coordinate_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (i : State) : 0 < phaseCoords u 0 i := by
  have hs := (abs_le.1 (phaseCoords_bound hu 0 i)).1
  norm_num [rootTol] at hs
  linarith

private lemma initial_approximation {a : TaylorBasinData}
    (ha : a.Checked) {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (b : Domain) (i : State) :
    |initialDeviation u (a.ballRadius • asLinear chart b.x) i-eval (a.poly 0 i) b.x| ≤
      amount 25*b.size := by
  let n := a.radiusNum
  let d := a.radiusDen
  have hd := mul_pos ha.radiusDen_pos chartDen_pos
  have hd' : (0 : ℝ) < (d : ℝ)*chartDen := by exact_mod_cast hd
  let q := (a.ballRadius • asLinear chart b.x) i
  have hq : q = ∑ j : State, (((n*chartNum i j*unit : ℤ) : ℝ)/(d*chartDen : ℤ))/unit*b.x j := by
    simp only [q, Pi.smul_apply, smul_eq_mul, asLinear_apply,
      TaylorBasinData.ballRadius, chart, scaled, Matrix.of_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    push_cast
    dsimp only [n,d]
    field_simp [unit_pos.ne', (by exact_mod_cast ha.radiusDen_pos.ne' : (a.radiusDen : ℝ) ≠ 0),
      (by exact_mod_cast chartDen_pos.ne' : (chartDen : ℝ) ≠ 0)]
  have hp : eval (a.poly 0 i) b.x =
      ∑ j : State, (((n*chartNum i j*unit/(d*chartDen) : ℤ) : ℝ)/unit)*b.x j := by
    rw [ha.initial]
    simp only [eval, rawEval, initialPolynomial, List.map_ofFn, List.sum_ofFn, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    fin_cases j <;> simp [axes, evalTerm, Powers.eval] <;> ring
  have hround : |q-eval (a.poly 0 i) b.x| ≤ amount 4*b.size := by
    rw [hq,hp, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc
      _ ≤ ∑ _ : State, (1/(unit : ℝ))*b.size := by
        apply Finset.sum_le_sum
        intro j _
        have hr := rounding_error (n*chartNum i j*unit) 1 (d*chartDen) hd
        rw [mul_one, Int.cast_one, mul_one, abs_sub_comm] at hr
        rw [← sub_mul, ← sub_div, abs_mul, abs_div, abs_of_pos unit_pos]
        exact mul_le_mul ((div_le_div_iff_of_pos_right unit_pos).2 hr) (b.bound j)
          (abs_nonneg _) (one_div_nonneg.mpr unit_pos.le)
      _ = _ := by simp [amount]; ring
  have hbox : ‖b.x‖ ≤ b.size := (pi_norm_le_iff_of_nonneg b.nonneg).2
    (fun i => by simpa only [Real.norm_eq_abs] using b.bound i)
  have hj : |asLinear chart b.x i| ≤ 4*b.size := by
    calc
      _ ≤ ‖asLinear chart b.x‖ := by simpa only [Real.norm_eq_abs] using norm_le_pi_norm (asLinear chart b.x) i
      _ ≤ ‖asLinear chart‖*‖b.x‖ := (asLinear chart).le_opNorm b.x
      _ ≤ 4*b.size := mul_le_mul (by rw [asLinear_norm]; exact chart_norm) hbox (norm_nonneg _) (by norm_num)
  have hr0 : 0 ≤ a.ballRadius := div_nonneg (by exact_mod_cast ha.radiusNum_pos.le)
    (by exact_mod_cast ha.radiusDen_pos.le)
  have hr1 : a.ballRadius ≤ 1 := by
    unfold TaylorBasinData.ballRadius
    exact (div_le_one (by exact_mod_cast ha.radiusDen_pos)).2 (by exact_mod_cast ha.radius_le_one)
  have hqsize : |q| ≤ 4*b.size := by
    simp only [q, Pi.smul_apply, smul_eq_mul, abs_mul, abs_of_nonneg hr0]
    exact (mul_le_mul_of_nonneg_left hj hr0).trans
      (mul_le_of_le_one_left (mul_nonneg (by norm_num) b.nonneg) hr1)
  have hdg := BDRS.RationalRoot.inverse_variation (by norm_num [rootTol])
    (by norm_num [rootTol]) (phaseCoords_bound hu 0 i)
  have herr : |initialDeviation u (a.ballRadius • asLinear chart b.x) i-q| ≤ amount 21*b.size := by
    change |q/phaseCoords u 0 i-q| ≤ _
    rw [show q/phaseCoords u 0 i-q = (1/phaseCoords u 0 i-1)*q by ring, abs_mul]
    calc
      _ ≤ (2*rootTol)*(4*b.size) := mul_le_mul hdg hqsize (abs_nonneg _) (by norm_num [rootTol])
      _ ≤ _ := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right (by norm_num [rootTol, amount, unit]) b.nonneg
  refine (abs_sub_le _ q _).trans ((add_le_add herr hround).trans_eq ?_)
  rw [← add_mul, ← amount_add]
  rfl

def rootOrbit (u : Controls → ℝ) (v : Coordinates) : ℕ → Coordinates
  | 0 => v
  | t+1 =>
    rootStep (rootRow u (stepTime t)) (rootCol u (stepTime t)) (rootOrbit u v t)

private theorem taylor_orbit_bounds {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (b : Domain) :
    let v := rootOrbit u (initialDeviation u (a.ballRadius • asLinear chart b.x))
    let p := fun n i => eval (a.poly (phaseIndex a.horizon n) i) b.x
    let f := fun n => v n-p n
    ∀ n ≤ a.horizon, (∀ i, (a.phaseModelInput (phaseIndex a.horizon n) i).Contains b (v n i)) ∧
      (∀ i, |localDefect f n i| ≤ amount (a.defectAt n i)*b.size) := by
  dsimp only
  let v := rootOrbit u (initialDeviation u (a.ballRadius • asLinear chart b.x))
  let p := fun n i => eval (a.poly (phaseIndex a.horizon n) i) b.x
  let f := fun n => v n-p n
  change ∀ n ≤ a.horizon, (∀ i, (a.phaseModelInput (phaseIndex a.horizon n) i).Contains b (v n i)) ∧
    (∀ i, |localDefect f n i| ≤ amount (a.defectAt n i)*b.size)
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    have aux : (∀ i, Valid (a.poly (phaseIndex a.horizon n) i)) ∧
        (∀ i, |localDefect f n i| ≤ amount (a.defectAt n i)*b.size) := by
      cases n with
      | zero =>
        constructor
        · intro i
          change Valid (a.poly 0 i)
          rw [ha.initial]
          exact initial_valid _ _ _
        · intro i
          exact (initial_approximation ha hu b i).trans
            (mul_le_mul_of_nonneg_right (amount_mono (ha.seedDefect i)) b.nonneg)
      | succ n =>
        let t : Fin a.horizon := ⟨n,by omega⟩
        have h₁ : phaseIndex a.horizon n = t.castSucc := Fin.ext (Nat.mod_eq_of_lt (by omega))
        have h₂ : phaseIndex a.horizon (n+1) = t.succ := Fin.ext (Nat.mod_eq_of_lt (by omega))
        have h := (ih n (by omega) (by omega)).1
        rw [h₁] at h
        have hv (i : State) : -1 < v n i := by
          have hcap := (h i).cap_all.trans (amount_mono (ha.phaseCap t.castSucc i))
          have hh : amount (unit/5) < 1 := by norm_num [amount, unit]
          linarith [(abs_le.1 hcap).1]
        have hg (i : State) := phaseModel_sound ha.degree_ge_two hu (stepTime n) h hv i (ha.phase t i)
        constructor
        · intro i
          rw [h₂]
          exact (hg i).1
        · intro i
          change |v (n+1) i-p (n+1) i-asLinear (approxStep (stepTime n)) (f n) i| ≤ _
          simp only [v, rootOrbit, p, f, h₁, h₂, TaylorBasinData.defectAt]
          exact (hg i).2.trans (mul_le_mul_of_nonneg_right (amount_mono (ha.stepDefect t i)) b.nonneg)
    refine ⟨fun i => ⟨aux.1 i, ha.error_nonneg _ i, ?_⟩, aux.2⟩
    have hc (s : ℕ) (hs : s ≤ n) (j : State) :
        |localDefect f s j| ≤ amount (a.defectAt s j)*b.size := by
      rcases lt_or_eq_of_le hs with hlt | rfl
      · exact (ih s hlt (by omega)).2 j
      · exact aux.2 j
    have h := phase_error_transport f a.defectAt n b.nonneg hc i
    have he : (phaseIndex a.horizon n).val = n := Nat.mod_eq_of_lt (by omega)
    have hh := ha.error (phaseIndex a.horizon n) i
    rw [he] at hh
    exact h.trans (mul_le_mul_of_nonneg_right (amount_mono hh) b.nonneg)

private lemma terminal_approximation {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (b : Domain) (i : State) :
    let v := rootOrbit u (initialDeviation u (a.ballRadius • asLinear chart b.x)) a.horizon
    |asLinear invChart (fun h => phaseCoords u 0 h*v h) i| ≤ amount a.bound*b.size := by
  dsimp only
  let v := rootOrbit u (initialDeviation u (a.ballRadius • asLinear chart b.x))
  let p := fun n j => eval (a.poly (phaseIndex a.horizon n) j) b.x
  let f := fun n => v n-p n
  have hc := taylor_orbit_bounds ha hu b
  have ht := chart_error_transport f a.defectAt a.horizon b.nonneg (fun s hs => (hc s hs).2) i
  have hi : phaseIndex a.horizon a.horizon = a.finalIndex :=
    Fin.ext (Nat.mod_eq_of_lt (by omega))
  have hf := (hc a.horizon le_rfl).1
  rw [hi] at hf
  have hpoly := chartPolynomial_sound (a.poly a.finalIndex)
    (fun j => (hf j).1) b i _ (ha.terminalCheck i)
  have horth := eval_orthants hpoly.1 (ha.orthants i) b
  have hnom : |asLinear invChart (p a.horizon) i| ≤
      (amount (a.orthantCap i)+amount (a.terminal i).error)*b.size := by
    have h := abs_sub_le (asLinear invChart (p a.horizon) i) (eval (a.terminal i).poly b.x) 0
    rw [sub_zero, sub_zero] at h
    have he : |asLinear invChart (p a.horizon) i-eval (a.terminal i).poly b.x| ≤
        amount (a.terminal i).error*b.size := by
      simpa only [p, hi] using hpoly.2.2
    exact h.trans ((add_le_add he horth).trans_eq (by ring))
  have hv : |asLinear invChart (v a.horizon) i| ≤
      (amount (a.orthantCap i)+amount (a.terminal i).error+amount (chartErrorCost a.defectAt a.horizon i))*b.size := by
    have h := abs_sub_le (asLinear invChart (v a.horizon) i) (asLinear invChart (p a.horizon) i) 0
    rw [sub_zero, sub_zero] at h
    have he : asLinear invChart (v a.horizon) i-asLinear invChart (p a.horizon) i =
        asLinear invChart (f a.horizon) i := by simp only [f, map_sub, Pi.sub_apply]
    rw [he] at h
    exact h.trans ((add_le_add ht hnom).trans_eq (by ring))
  have hsmall (j : State) : |v a.horizon j| ≤ b.size := by
    have h := (hf j).cap
    refine h.trans (mul_le_of_le_one_left b.nonneg ?_)
    exact (amount_mono (ha.phaseCap a.finalIndex j)).trans (by norm_num [amount, unit])
  let d : Coordinates := fun h => (phaseCoords u 0 h-1)*v a.horizon h
  have hdelta : ‖d‖ ≤ rootTol*b.size := by
    apply (pi_norm_le_iff_of_nonneg (mul_nonneg (by norm_num [rootTol]) b.nonneg)).2
    intro j
    rw [Real.norm_eq_abs]
    change |(phaseCoords u 0 j-1)*v a.horizon j| ≤ _
    rw [abs_mul]
    exact mul_le_mul (phaseCoords_bound hu 0 j) (hsmall j) (abs_nonneg _) (by norm_num [rootTol])
  have hchart : |asLinear invChart d i| ≤ amount 200*b.size := by
    calc
      _ ≤ ‖asLinear invChart d‖ := by simpa only [Real.norm_eq_abs] using norm_le_pi_norm (asLinear invChart d) i
      _ ≤ ‖asLinear invChart‖*‖d‖ := (asLinear invChart).le_opNorm _
      _ ≤ 76*(rootTol*b.size) := mul_le_mul (by rw [asLinear_norm]; exact inv_chart_norm)
        hdelta (norm_nonneg _) (by norm_num)
      _ ≤ _ := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right (by norm_num [rootTol, amount, unit]) b.nonneg
  change |asLinear invChart (fun h => phaseCoords u 0 h*v a.horizon h) i| ≤ _
  rw [show (fun h => phaseCoords u 0 h*v a.horizon h) = v a.horizon+d by
    funext h; dsimp [d]; ring, map_add, Pi.add_apply]
  exact (abs_add_le _ _).trans ((add_le_add hv hchart).trans (by
    rw [← add_mul, ← amount_add, ← amount_add, ← amount_add]
    exact mul_le_mul_of_nonneg_right (amount_mono (ha.terminalBound i)) b.nonneg))

def TaylorBasinData.returnMap (a : TaylorBasinData) (u : Controls → ℝ)
    (x : Coordinates) : Coordinates :=
  chartCoordinates u+asLinear invChart (fun i => phaseCoords u 0 i*
    rootOrbit u (initialDeviation u (asLinear chart (x-chartCoordinates u))) a.horizon i)

private lemma TaylorBasinData.Checked.radius_pos {a : TaylorBasinData} (h : a.Checked) :
    0 < a.ballRadius :=
  div_pos (by exact_mod_cast h.radiusNum_pos) (by exact_mod_cast h.radiusDen_pos)

private lemma TaylorBasinData.Checked.factor_nonneg {a : TaylorBasinData} (h : a.Checked) :
    0 ≤ a.factor := div_nonneg (amount_nonneg h.bound_nonneg) h.radius_pos.le

private lemma TaylorBasinData.Checked.factor_lt_one {a : TaylorBasinData} (h : a.Checked) :
    a.factor < 1 := by
  have hd : (0 : ℝ) < a.radiusDen := by exact_mod_cast h.radiusDen_pos
  have hc : (a.bound : ℝ)*a.radiusDen < (unit : ℝ)*a.radiusNum := by exact_mod_cast h.contraction
  apply (div_lt_one h.radius_pos).2
  unfold TaylorBasinData.ballRadius amount
  rw [div_lt_div_iff₀ unit_pos hd]
  simpa only [mul_comm] using hc

private def normalizedBox {a : TaylorBasinData} (ha : a.Checked) (u : Controls → ℝ)
    (x : Coordinates) (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) : Domain where
  x := a.ballRadius⁻¹ • (x-chartCoordinates u)
  size := dist x (chartCoordinates u)/a.ballRadius
  nonneg := div_nonneg dist_nonneg ha.radius_pos.le
  le_one := (div_le_one ha.radius_pos).2 hx
  bound i := by
    have h : |(x-chartCoordinates u) i| ≤ dist x (chartCoordinates u) := by
      rw [dist_eq_norm]
      simpa only [Real.norm_eq_abs] using norm_le_pi_norm (x-chartCoordinates u) i
    simpa only [Pi.smul_apply, smul_eq_mul, abs_mul, abs_inv, abs_of_pos ha.radius_pos,
      div_eq_inv_mul] using mul_le_mul_of_nonneg_left h (inv_nonneg.mpr ha.radius_pos.le)

private lemma normalizedBox_chart {a : TaylorBasinData} (ha : a.Checked) (u : Controls → ℝ)
    (x : Coordinates) (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) :
    a.ballRadius • asLinear chart (normalizedBox ha u x hx).x = asLinear chart (x-chartCoordinates u) := by
  simp [normalizedBox, map_smul, smul_smul, ha.radius_pos.ne']

/-- A radial contraction bound in the rational similarity chart. -/
theorem TaylorBasinData.Checked.radial_contraction {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) :
    dist (a.returnMap u x) (chartCoordinates u) ≤ a.factor*dist x (chartCoordinates u) := by
  let b := normalizedBox ha u x hx
  have ht (i : State) := terminal_approximation ha hu b i
  rw [dist_eq_norm]
  unfold TaylorBasinData.returnMap
  rw [add_sub_cancel_left]
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg ha.factor_nonneg dist_nonneg)).2
  intro i
  rw [Real.norm_eq_abs]
  simp only [b, normalizedBox_chart ha u x hx] at ht
  refine (ht i).trans_eq ?_
  change amount a.bound*(dist x (chartCoordinates u)/a.ballRadius) = _
  unfold TaylorBasinData.factor
  ring

private lemma TaylorBasinData.Checked.forward_invariant {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) :
    MapsTo (a.returnMap u) (closedBall (chartCoordinates u) a.ballRadius)
      (closedBall (chartCoordinates u) a.ballRadius) := by
  intro x hx
  exact mem_closedBall.2 ((ha.radial_contraction hu hx).trans
    ((mul_le_of_le_one_left dist_nonneg ha.factor_lt_one.le).trans hx))

private lemma rootState_initial {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    (x : Coordinates) :
    rootState u 0 (initialDeviation u (asLinear chart (x-chartCoordinates u))) = stateInChart x := by
  rw [rootState_scaled, stateInChart]
  congr 1
  funext i
  simp only [initialDeviation, map_sub, Pi.sub_apply, chartCoordinates_actual]
  field_simp [(phase_coordinate_pos hu i).ne']
  ring

lemma TaylorBasinData.Checked.physical_return {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) :
    (positiveStateStep K r c 2)^[a.horizon] (stateInChart x) = stateInChart (a.returnMap u x) := by
  let v := rootOrbit u (initialDeviation u (asLinear chart (x-chartCoordinates u)))
  let b := normalizedBox ha u x hx
  have hbounds := taylor_orbit_bounds ha hu b
  rw [show a.ballRadius • asLinear chart b.x = _ from normalizedBox_chart ha u x hx] at hbounds
  have hv (n : ℕ) (hn : n ≤ a.horizon) (i : State) : -1 < v n i := by
    have hcap := ((hbounds n hn).1 i).cap_all.trans (amount_mono (ha.phaseCap (phaseIndex a.horizon n) i))
    have hh : amount (unit/5) < 1 := by norm_num [amount, unit]
    linarith [(abs_le.1 hcap).1]
  have hp (n : ℕ) (hn : n ≤ a.horizon) : (positiveStateStep K r c 2)^[n] (stateInChart x) =
      rootState u (stepTime n) (v n) := by
    induction n with
    | zero => exact (rootState_initial hu x).symm
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih (by omega), rootState_step hu hF _ (hv n (by omega))]
      have he : stepTime (n+1) = stepTime n+1 := timeOf_succ n
      rw [he]
      rfl
  have ht : stepTime a.horizon = 0 := by
    apply Fin.ext
    simp [stepTime, TaylorBasinData.horizon]
  rw [hp a.horizon le_rfl, ht, rootState_scaled]
  unfold stateInChart TaylorBasinData.returnMap
  rw [map_add, chartCoordinates_actual, apply_chart_inverse]
  congr 1
  funext i
  change _ = phaseCoords u 0 i+phaseCoords u 0 i*v a.horizon i
  ring

private theorem TaylorBasinData.Checked.chart_convergence {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) :
    Tendsto (fun n : ℕ => (a.returnMap u)^[n] x) atTop (𝓝 (chartCoordinates u)) := by
  have hbound (n : ℕ) : dist ((a.returnMap u)^[n] x) (chartCoordinates u) ≤
      a.factor^n*dist x (chartCoordinates u) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', pow_succ']
      exact (ha.radial_contraction hu ((ha.forward_invariant hu).iterate n hx)).trans
        ((mul_le_mul_of_nonneg_left ih ha.factor_nonneg).trans_eq (by ring))
  apply tendsto_iff_dist_tendsto_zero.2
  exact squeeze_zero (fun _ => dist_nonneg) hbound (by
    simpa only [zero_mul] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one ha.factor_nonneg ha.factor_lt_one).mul_const
        (dist x (chartCoordinates u)))

private theorem TaylorBasinData.Checked.converges_offset {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) (j : ℕ) :
    Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[a.horizon*n+j] (stateInChart x))
      atTop (𝓝 (phaseState u (timeOf j))) := by
  let y := a.returnMap u
  have hz : Tendsto (fun n => y^[n] x) atTop (𝓝 (chartCoordinates u)) :=
    ha.chart_convergence hu hx
  have hiter (n : ℕ) : ((positiveStateStep K r c 2)^[a.horizon])^[n] (stateInChart x) =
      stateInChart (y^[n] x) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, ha.physical_return hu hF
        ((ha.forward_invariant hu).iterate n hx), Function.iterate_succ_apply']
  have hsy : Tendsto (fun n => asLinear chart (y^[n] x)) atTop (𝓝 (phaseCoords u 0)) := by
    rw [← chartCoordinates_actual]
    exact (asLinear chart).continuous.continuousAt.tendsto.comp hz
  have hphase : (fun n : ℕ => (positiveStateStep K r c 2)^[a.horizon*n+j] (stateInChart x)) =ᶠ[atTop]
      fun n => scaledState (timeOf j) (relativePrefix j (asLinear chart (y^[n] x))) := by
    have hu' (h : Controls) :
        |u h-1| ≤ 1/100000000000000000000000000000000000000000000000000000000000000000 := by
      have hh := hu h
      norm_num [rootTol] at hh ⊢
      exact hh
    filter_upwards [hsy.eventually (physicalPrefix hu' hF j)] with n hn
    rw [Nat.add_comm (a.horizon*n) j, Function.iterate_add_apply, Function.iterate_mul, hiter]
    exact hn
  have hs (h : Controls) : |u h-1| ≤ radius := (hu h).trans (by norm_num [rootTol, radius])
  have hp := (relativePrefix_derivative hs hF j).continuousAt.tendsto.comp hsy
  have hc := (scaledState_continuous (timeOf j)).continuousAt.tendsto.comp hp
  rw [relativePrefix_phase hs hF, scaledState_phase] at hc
  exact hc.congr' hphase.symm

/-- All twenty-two phase subsequences converge from the closed chart ball. -/
theorem TaylorBasinData.Checked.converges {a : TaylorBasinData} (ha : a.Checked)
    {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ rootTol) (hF : ∀ o, model.F u o = 0)
    {x : Coordinates} (hx : x ∈ closedBall (chartCoordinates u) a.ballRadius) (t : Times) :
    Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x))
      atTop (𝓝 (phaseState u t)) := by
  let f := positiveStateStep K r c 2
  have ht (k : Fin a.periods) : timeOf (22*k.val+t.val) = t := by
    apply Fin.ext
    dsimp [timeOf]
    omega
  have hres (k : Fin a.periods) : Tendsto
      (fun n : ℕ => f^[a.horizon*n+(22*k.val+t.val)] (stateInChart x))
      atTop (𝓝 (phaseState u t)) := by
    simpa only [ht k] using ha.converges_offset hu hF hx (22*k.val+t.val)
  apply Metric.tendsto_atTop.2
  intro ε hε
  have hnear (k : Fin a.periods) : ∀ᶠ n in atTop,
      dist (f^[a.horizon*n+(22*k.val+t.val)] (stateInChart x)) (phaseState u t) < ε :=
    (hres k).eventually (ball_mem_nhds _ hε)
  rcases eventually_atTop.1 (Filter.eventually_all.2 hnear) with ⟨N,hN⟩
  refine ⟨a.periods*N,fun n hn => ?_⟩
  let k : Fin a.periods := ⟨n%a.periods,Nat.mod_lt _ ha.periods_pos⟩
  have hquot : N ≤ n/a.periods := (Nat.le_div_iff_mul_le ha.periods_pos).2 (by simpa [Nat.mul_comm] using hn)
  have hidx : a.horizon*(n/a.periods)+(22*k.val+t.val) = 22*n+t.val := by
    have h := Nat.mod_add_div n a.periods
    dsimp [TaylorBasinData.horizon,k]
    nlinarith
  simpa only [hidx] using hN (n/a.periods) hquot k

end
end BDRS.ReducedFourThree
