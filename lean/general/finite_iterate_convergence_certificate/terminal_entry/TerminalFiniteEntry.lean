import TerminalWholeEnvelope

namespace BDRS.CalibrationTerminal
open Set Filter Function
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000

def envelopeW (k : ℕ) : ℝ := 1/90000+(9-1/90000)*((91:ℝ)/100)^k
def envelopeU (k : ℕ) : ℝ := 1+envelopeW k

lemma envelopeW_zero : envelopeW 0=9 := by norm_num [envelopeW]
lemma envelopeW_succ (k : ℕ) : envelopeW (k+1)=(91:ℝ)/100*envelopeW k+1/1000000 := by
  unfold envelopeW
  rw [pow_succ]
  ring
lemma envelopeW_bounds (k : ℕ) : (1:ℝ)/90000≤envelopeW k ∧ envelopeW k≤9 := by
  have hlo : 0≤((91:ℝ)/100)^k := by positivity
  have hhi : ((91:ℝ)/100)^k≤1 := pow_le_one₀ (by norm_num) (by norm_num)
  unfold envelopeW
  constructor <;> nlinarith
lemma envelopeU_bounds (k : ℕ) : 1≤envelopeU k ∧ envelopeU k≤10 := by
  unfold envelopeU
  have hh := envelopeW_bounds k
  constructor <;> linarith
lemma envelopeU_nested (k : ℕ) : envelopeU (k+1)≤envelopeU k := by
  unfold envelopeU
  rw [envelopeW_succ]
  nlinarith [(envelopeW_bounds k).1]
lemma envelopeU_shrink (k : ℕ) : shrinkU (envelopeU k)=envelopeU (k+1) := by
  unfold shrinkU envelopeU
  rw [envelopeW_succ]
  ring

lemma reciprocal_interval_mono {U V x : ℝ} (hV : 0<V) (hVU : V≤U)
    (hx : x∈Icc (1/V) V) : x∈Icc (1/U) U :=
  ⟨(one_div_le_one_div_of_le hV hVU).trans hx.1,hx.2.trans hVU⟩

lemma actual_two_envelope_steps {d : Col → ℝ} {delta : ℝ}
    (h0 : 0≤delta) (hdelta : delta≤globalDelta) (hd : ∀ i,0≤d i ∧ d i≤delta)
    (k : ℕ) {p : SignedState} (hp : p∈controlledBox (envelopeU k) delta) :
    (signedStep d)^[2] p∈controlledBox (envelopeU (k+1)) delta := by
  have hU := envelopeU_bounds k
  have ht1 := actual_whole_top_envelope h0 hdelta hU.1 hU.2 hd hp
  rw [envelopeU_shrink] at ht1
  have hcurrOld := reciprocal_interval_mono
    (show 0<envelopeU (k+1) by linarith [(envelopeU_bounds (k+1)).1])
    (envelopeU_nested k) ht1.1
  have hp1 : signedStep d p∈controlledBox (envelopeU k) delta :=
    ⟨hcurrOld,ht1.2,hp.1,hp.2.1⟩
  have ht2 := actual_whole_top_envelope h0 hdelta hU.1 hU.2 hd hp1
  rw [envelopeU_shrink] at ht2
  exact ⟨ht2.1,ht2.2,ht1.1,ht1.2⟩

lemma envelopeU_zero : envelopeU 0=10 := by rw [envelopeU,envelopeW_zero]; norm_num

lemma actual_envelope_induction {d : Col → ℝ} {delta : ℝ}
    (h0 : 0≤delta) (hdelta : delta≤globalDelta) (hd : ∀ i,0≤d i ∧ d i≤delta)
    {p : SignedState} (hp : p∈sourceBox delta) (k : ℕ) :
    (signedStep d)^[2*k] p∈controlledBox (envelopeU k) delta := by
  induction k with
  | zero => simpa only [Nat.mul_zero,Function.iterate_zero,Function.id_def,envelopeU_zero,
      sourceBox,controlledBox] using hp
  | succ k ih =>
    rw [show 2*(k+1)=2+2*k by omega,Function.iterate_add_apply]
    exact actual_two_envelope_steps h0 hdelta hd k ih

lemma envelopeW_160 : envelopeW 160<(1:ℝ)/50000 := by
  have hb8 : ((91:ℝ)/100)^8<(1:ℝ)/2 := by norm_num
  have hpow := pow_lt_pow_left₀ hb8 (by positivity : 0≤((91:ℝ)/100)^8) (by decide : (20:ℕ)≠0)
  have hrewrite : (((91:ℝ)/100)^8)^20=((91:ℝ)/100)^160 := by rw [←pow_mul]
  rw [hrewrite] at hpow
  norm_num at hpow
  unfold envelopeW
  nlinarith

lemma terminal_of_final_envelope {delta : ℝ} (hdelta : delta≤globalDelta)
    {p : SignedState} (hp : p∈controlledBox (envelopeU 160) delta) : terminalValues p := by
  have hW := envelopeW_160
  have hW0 : 0≤envelopeW 160 := by linarith [(envelopeW_bounds 160).1]
  have hUpos : 0<envelopeU 160 := by linarith [(envelopeU_bounds 160).1]
  have hlo : 1-envelopeW 160≤1/envelopeU 160 := by
    apply (le_div_iff₀ hUpos).2
    unfold envelopeU
    nlinarith [sq_nonneg (envelopeW 160)]
  have hxlo := hlo.trans hp.1.1
  have hylo := hlo.trans hp.2.2.1.1
  have hxhi : p 0≤1+envelopeW 160 := hp.1.2
  have hyhi : p 2≤1+envelopeW 160 := hp.2.2.1.2
  have hdsmall : delta≤(1:ℝ)/1000000 := hdelta.trans (by norm_num [globalDelta])
  have hpoint (x : ℝ) (hxlo : 1-envelopeW 160≤x) (hxhi : x≤1+envelopeW 160) :
      x∈terminalInterval := by
    constructor <;> change _≤_ <;> linarith
  have hmiddle (x e : ℝ) (hxlo : 1-envelopeW 160≤x) (hxhi : x≤1+envelopeW 160)
      (he : e∈Icc (-delta) delta) : middle x e∈terminalInterval := by
    constructor <;> dsimp [middle] <;> change _≤_ <;> linarith [he.1,he.2]
  exact ⟨hpoint _ hxlo hxhi,hmiddle _ _ hxlo hxhi hp.2.1,
    hpoint _ hylo hyhi,hmiddle _ _ hylo hyhi hp.2.2.2⟩

/-- Uniform analytic bound from the ENTIRE signed absorber; no interval program is a premise. -/
theorem actual_signed_entry_320 {d : Col → ℝ} {delta : ℝ}
    (h0 : 0≤delta) (hdelta : delta≤globalDelta) (hd : ∀ i,0≤d i ∧ d i≤delta)
    {p : SignedState} (hp : p∈sourceBox delta) :
    terminalValues ((signedStep d)^[320] p) := by
  have hh := actual_envelope_induction h0 hdelta hd hp 160
  exact terminal_of_final_envelope hdelta hh

/-- Safe entry for every physical log pair, retaining its SAME fixed parameters. -/
theorem actual_log_pair_entry_322 {d : Col → ℝ}
    (hd : ∀ i,0≤d i ∧ d i≤globalDelta) (p : LogPair) :
    terminalValues ((signedStep d)^[322] (encode p)) := by
  have hp := actual_two_step_absorption globalDelta_bounds.1.le
    (globalDelta_bounds.2.le.trans delta0_le_half) hd (encode_domain p)
  have ht := actual_signed_entry_320 globalDelta_bounds.1.le le_rfl hd hp
  simpa only [←Function.iterate_add_apply] using ht

/-- Explicit GLOBAL independent diagonal box, actual original auxiliary and original total. -/
theorem explicit_diagonal_original_converges {d : Col → ℝ}
    (hd : ∀ i,0≤d i ∧ d i≤globalDelta) {C : ℝ} (hC : 0<C)
    {v : Col → ℝ} (hv : ∀ j,0<v j) :
    ∃ a b : Col → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((BDRS.Cycle.bdrsStep (fun _ => C/3) (fun _ => C/3))^[n] (kernel d,v)).1)
        atTop (𝓝 (fun i j => a i*kernel d i j*b j)) ∧
      (∀ i,∑ j,a i*kernel d i j*b j=C/3) ∧
      (∀ j,∑ i,a i*kernel d i j*b j=C/3) := by
  apply original_uniform_converges_of_entry (fun i => ⟨(hd i).1,(hd i).2.trans globalDelta_bounds.2.le⟩) hC hv
  exact fun p => ⟨322,actual_log_pair_entry_322 hd p⟩

#print axioms actual_signed_entry_320
#print axioms actual_log_pair_entry_322
#print axioms explicit_diagonal_original_converges
end
end BDRS.CalibrationTerminal
