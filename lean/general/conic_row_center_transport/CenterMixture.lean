import ShootingModel

namespace BDRS.ConicCenter
open BDRS.Shooting
open scoped BigOperators
noncomputable section
variable {I L J H : Type*} [Fintype I] [Fintype L] [Fintype J] [Fintype H] [DecidableEq H]

def extendRows (p : I → J → ℝ) (q : L → J → ℝ) : I ⊕ L → J → ℝ := Sum.elim p q
def extendWeights (w : I → ℝ) (v : L → ℝ) (s : ℝ) : I ⊕ L → ℝ :=
  Sum.elim (fun i => (1-s)*w i) (fun a => s*v a)

lemma extendRows_nonneg {p : I → J → ℝ} {q : L → J → ℝ}
    (hp : ∀ i j, 0≤p i j) (hq : ∀ a j, 0≤q a j) : ∀ x j, 0≤extendRows p q x j := by
  intro x j
  cases x with
  | inl i => exact hp i j
  | inr a => exact hq a j

lemma extendRows_sum {p : I → J → ℝ} {q : L → J → ℝ}
    (hp : ∀ i, ∑ j, p i j=1) (hq : ∀ a, ∑ j, q a j=1) : ∀ x, ∑ j, extendRows p q x j=1 := by
  intro x
  cases x with
  | inl i => exact hp i
  | inr a => exact hq a

lemma extendWeights_nonneg {w : I → ℝ} {v : L → ℝ} {s : ℝ}
    (hw : ∀ i, 0≤w i) (hv : ∀ a, 0≤v a) (hs0 : 0≤s) (hs1 : s≤1) :
    ∀ x, 0≤extendWeights w v s x := by
  intro x
  cases x with
  | inl i => exact mul_nonneg (by linarith) (hw i)
  | inr a => exact mul_nonneg hs0 (hv a)

lemma extendWeights_sum {w : I → ℝ} {v : L → ℝ} {s : ℝ}
    (hw : ∑ i, w i=1) (hv : ∑ a, v a=1) :
    (∑ x, extendWeights w v s x)=1 := by
  simp only [Fintype.sum_sum_type, extendWeights, Sum.elim_inl, Sum.elim_inr]
  rw [← Finset.mul_sum, ← Finset.mul_sum, hw, hv]
  ring

lemma mixCenter_extend (p : I → J → ℝ) (q : L → J → ℝ) (w : I → ℝ) (v : L → ℝ)
    (s : ℝ) (cur prev : J → Option H) (h : H) :
    mixCenter (extendRows p q) (extendWeights w v s) cur prev h =
      (1-s)*mixCenter p w cur prev h+s*mixCenter q v cur prev h := by
  simp only [mixCenter, Fintype.sum_sum_type, extendRows, extendWeights, Sum.elim_inl, Sum.elim_inr]
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum, ← Finset.mul_sum]
  ring

/-- Appending any posterior rows changes a column center average by at most four times
the total column posterior mass of the appended rows. -/
theorem mixCenter_extend_difference {p : I → J → ℝ} {q : L → J → ℝ}
    {w : I → ℝ} {v : L → ℝ} {s : ℝ}
    (hp : ∀ i j, 0≤p i j) (hps : ∀ i, ∑ j, p i j=1)
    (hq : ∀ a j, 0≤q a j) (hqs : ∀ a, ∑ j, q a j=1)
    (hw : ∀ i, 0≤w i) (hws : ∑ i, w i=1)
    (hv : ∀ a, 0≤v a) (hvs : ∑ a, v a=1) (hs : 0≤s)
    (cur prev : J → Option H) (h : H) :
    |mixCenter (extendRows p q) (extendWeights w v s) cur prev h-
      mixCenter p w cur prev h| ≤ 4*s := by
  have ho := mixCenter_bound hp hps hw hws cur prev h
  have hn := mixCenter_bound hq hqs hv hvs cur prev h
  rw [mixCenter_extend]
  have he : (1-s)*mixCenter p w cur prev h+s*mixCenter q v cur prev h-
      mixCenter p w cur prev h =
      s*(mixCenter q v cur prev h-mixCenter p w cur prev h) := by ring
  rw [he, abs_mul, abs_of_nonneg hs]
  have hd : |mixCenter q v cur prev h-mixCenter p w cur prev h| ≤ 4 :=
    (abs_sub _ _).trans (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left hd hs]

/-- A selector-generic actual center ENTRY perturbation bound. The next-selector
terms cancel exactly, including when selectors repeat or coincide. -/
theorem equationCenter_extend_difference {p : I → J → ℝ} {q : L → J → ℝ}
    {wa wb : I → ℝ} {va vb : L → ℝ} {sa sb A Anew T : ℝ}
    (hp : ∀ i j, 0≤p i j) (hps : ∀ i, ∑ j, p i j=1)
    (hq : ∀ a j, 0≤q a j) (hqs : ∀ a, ∑ j, q a j=1)
    (hwa : ∀ i, 0≤wa i) (hwas : ∑ i, wa i=1)
    (hwb : ∀ i, 0≤wb i) (hwbs : ∑ i, wb i=1)
    (hva : ∀ a, 0≤va a) (hvas : ∑ a, va a=1)
    (hvb : ∀ a, 0≤vb a) (hvbs : ∑ a, vb a=1)
    (hT : 0≤T) (hsa : 0≤sa) (hsb : 0≤sb) (hsaT : sa≤2*T) (hsbT : sb≤2*T)
    (hA0 : 0≤Anew) (hA2 : Anew≤2) (hAdiff : |Anew-A|≤4*T)
    (cur prev : J → Option H) (next : Option H) (h : H) :
    |equationCenter (extendRows p q)
      (extendWeights wa va sa) (extendWeights wb vb sb) cur prev next Anew h-
      equationCenter p wa wb cur prev next A h| ≤ 48*T := by
  have ha := mixCenter_extend_difference hp hps hq hqs hwa hwas hva hvas hsa cur prev h
  have hb := mixCenter_extend_difference hp hps hq hqs hwb hwbs hvb hvbs hsb cur prev h
  have ha8 : |mixCenter (extendRows p q) (extendWeights wa va sa) cur prev h-
      mixCenter p wa cur prev h| ≤ 8*T := ha.trans (by linarith)
  have hb8 : |mixCenter (extendRows p q) (extendWeights wb vb sb) cur prev h-
      mixCenter p wb cur prev h| ≤ 8*T := hb.trans (by linarith)
  have hma := mixCenter_bound hp hps hwa hwas cur prev h
  have hmb := mixCenter_bound hp hps hwb hwbs cur prev h
  have hold : |mixCenter p wa cur prev h-mixCenter p wb cur prev h| ≤ 4 :=
    (abs_sub _ _).trans (by linarith)
  have hid : equationCenter (extendRows p q) (extendWeights wa va sa)
        (extendWeights wb vb sb) cur prev next Anew h-equationCenter p wa wb cur prev next A h =
      (Anew-A)*(mixCenter p wa cur prev h-mixCenter p wb cur prev h)+
      Anew*((mixCenter (extendRows p q) (extendWeights wa va sa) cur prev h-mixCenter p wa cur prev h)-
        (mixCenter (extendRows p q) (extendWeights wb vb sb) cur prev h-mixCenter p wb cur prev h)) := by
    unfold equationCenter
    ring
  rw [hid]
  have hfirst : |(Anew-A)*(mixCenter p wa cur prev h-mixCenter p wb cur prev h)| ≤ 16*T := by
    rw [abs_mul]
    have hh := mul_le_mul hAdiff hold (abs_nonneg _) (by positivity : 0≤4*T)
    nlinarith
  have hlast : |Anew*((mixCenter (extendRows p q) (extendWeights wa va sa) cur prev h-mixCenter p wa cur prev h)-
        (mixCenter (extendRows p q) (extendWeights wb vb sb) cur prev h-mixCenter p wb cur prev h))| ≤ 32*T := by
    rw [abs_mul, abs_of_nonneg hA0]
    have hh := (abs_sub _ _).trans (add_le_add ha8 hb8)
    have hhh := mul_le_mul hA2 hh (abs_nonneg _) (by norm_num : (0:ℝ)≤2)
    nlinarith
  exact (abs_add_le _ _).trans ((add_le_add hfirst hlast).trans (by ring_nf; rfl))

#print axioms mixCenter_extend_difference
#print axioms equationCenter_extend_difference
end
end BDRS.ConicCenter
