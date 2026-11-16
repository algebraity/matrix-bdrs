import TwoOrbitMoments

namespace BDRS.TwoMomentSix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def etaHigh (E O : ℝ) : ℝ := etaSeed E O 128
def barEta (E O H C : ℝ) : ℝ := H*etaHigh E O/(H+C)
/-- A simpler rational low-seed parameterization than the frozen tbar packet. -/
def lowB (E O H C : ℝ) (i : ℕ) : ℝ := 1+barEta E O H C/(i+2)
def lowAverage (E O H C : ℝ) (n : ℕ) : ℝ :=
  (∑ i : Fin (n+1), etaSeed E O (lowB E O H C i.val))/(n+1)
def constantMass (C : ℝ) (extra : Bool) : ℝ := if extra then C/2 else 0
def twoMass (H C : ℝ) (extra : Bool) : ℝ := H+C-constantMass C extra
def highMass (E O H C : ℝ) (n : ℕ) (extra : Bool) : ℝ :=
  (H*etaHigh E O-twoMass H C extra*lowAverage E O H C n)/(etaHigh E O-lowAverage E O H C n)
def lowMass (E O H C : ℝ) (n : ℕ) (extra : Bool) : ℝ :=
  (twoMass H C extra-highMass E O H C n extra)/(n+1)

variable {E O H C : ℝ}

lemma barEta_bounds (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C) :
    0 < barEta E O H C ∧ barEta E O H C < etaHigh E O ∧ barEta E O H C < 1 := by
  have he : 0 < etaHigh E O := etaSeed_positive hE hO (by norm_num)
  have he1 : etaHigh E O < 1 := etaSeed_lt_one hE hO (by norm_num)
  have hb : 0 < barEta E O H C := div_pos (mul_pos hH he) (add_pos hH hC)
  have hbe : barEta E O H C < etaHigh E O := by
    unfold barEta
    apply (div_lt_iff₀ (add_pos hH hC)).2
    nlinarith [mul_pos hC he]
  exact ⟨hb,hbe,hbe.trans he1⟩

lemma lowB_bounds (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C) (i : ℕ) :
    1 < lowB E O H C i ∧ lowB E O H C i < 3/2 := by
  obtain ⟨hb,_,hb1⟩ := barEta_bounds hE hO hH hC
  have hi : (0:ℝ) ≤ i := Nat.cast_nonneg i
  have hd : (0:ℝ) < (i:ℝ)+2 := by linarith
  have hp : 0 < barEta E O H C/((i:ℝ)+2) := div_pos hb hd
  have hh : barEta E O H C/((i:ℝ)+2) < 1/2 := by
    apply (div_lt_iff₀ hd).2
    linarith
  simp only [lowB,Nat.cast_add,Nat.cast_ofNat]
  constructor <;> linarith

lemma lowEta_bounds (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C) (i : ℕ) :
    0 < etaSeed E O (lowB E O H C i) ∧ etaSeed E O (lowB E O H C i) < barEta E O H C := by
  obtain ⟨hb,hbe,hb1⟩ := barEta_bounds hE hO hH hC
  obtain ⟨hl,hu⟩ := lowB_bounds hE hO hH hC i
  have hd : (0:ℝ) < (i:ℝ)+2 := by positivity
  have hi : (0:ℝ) ≤ i := Nat.cast_nonneg i
  have hdelta : lowB E O H C i-1 < barEta E O H C := by
    simp only [lowB,Nat.cast_add,Nat.cast_ofNat]
    have hh : barEta E O H C/((i:ℝ)+2) < barEta E O H C := by
      apply (div_lt_iff₀ hd).2
      nlinarith
    linarith
  have hs := etaSeed_lt_square hE hO hl
  refine ⟨etaSeed_positive hE hO hl,?_⟩
  nlinarith

lemma lowAverage_bounds (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C) (n : ℕ) :
    0 < lowAverage E O H C n ∧ lowAverage E O H C n < barEta E O H C := by
  have hn : (0:ℝ) < (n:ℝ)+1 := by positivity
  have hpos : 0 < ∑ i : Fin (n+1), etaSeed E O (lowB E O H C i.val) :=
    Finset.sum_pos (fun i _ => (lowEta_bounds hE hO hH hC i.val).1) Finset.univ_nonempty
  have hsum : (∑ i : Fin (n+1), etaSeed E O (lowB E O H C i.val)) <
      ∑ _i : Fin (n+1), barEta E O H C :=
    Finset.sum_lt_sum (fun i _ => (lowEta_bounds hE hO hH hC i.val).2.le)
      ⟨0,Finset.mem_univ _,(lowEta_bounds hE hO hH hC 0).2⟩
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,
    Nat.cast_add,Nat.cast_one] at hsum
  simp only [lowAverage,Nat.cast_add,Nat.cast_one]
  exact ⟨div_pos hpos hn,(div_lt_iff₀ hn).2 (by nlinarith)⟩

lemma high_low_mass_positive (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C)
    (n : ℕ) (extra : Bool) :
    0 < highMass E O H C n extra ∧ 0 < lowMass E O H C n extra := by
  obtain ⟨hb,hbe,_⟩ := barEta_bounds hE hO hH hC
  obtain ⟨hl,hlb⟩ := lowAverage_bounds hE hO hH hC n
  have he : 0 < etaHigh E O := etaSeed_positive hE hO (by norm_num)
  have hT : H < twoMass H C extra := by
    cases extra <;> simp [twoMass,constantMass] <;> linarith
  have hTpos : 0 < twoMass H C extra := hH.trans hT
  have hTW : twoMass H C extra ≤ H+C := by
    cases extra <;> simp [twoMass,constantMass] <;> linarith
  have hid : (H+C)*barEta E O H C=H*etaHigh E O := by
    unfold barEta
    field_simp [ne_of_gt (add_pos hH hC)]
  have hgap : 0 < etaHigh E O-lowAverage E O H C n := by linarith
  have hnum : 0 < H*etaHigh E O-twoMass H C extra*lowAverage E O H C n := by
    have h1 := mul_lt_mul_of_pos_left hlb hTpos
    have h2 := mul_le_mul_of_nonneg_right hTW hb.le
    nlinarith
  have hhigh : 0 < highMass E O H C n extra := div_pos hnum hgap
  have hhighT : highMass E O H C n extra < twoMass H C extra := by
    unfold highMass
    apply (div_lt_iff₀ hgap).2
    nlinarith [mul_lt_mul_of_pos_right hT he]
  refine ⟨hhigh,?_⟩
  unfold lowMass
  exact div_pos (sub_pos.mpr hhighT) (by positivity)

theorem redistributed_moments (hE : 0 < E) (hO : 0 < O) (hH : 0 < H) (hC : 0 < C)
    (n : ℕ) (extra : Bool) :
    (highMass E O H C n extra+(n+1)*lowMass E O H C n extra+constantMass C extra=H+C) ∧
    (highMass E O H C n extra*etaHigh E O+
      lowMass E O H C n extra*(∑ i : Fin (n+1), etaSeed E O (lowB E O H C i.val))=H*etaHigh E O) := by
  have hn : ((n:ℝ)+1) ≠ 0 := ne_of_gt (by positivity : (0:ℝ) < (n:ℝ)+1)
  have he : etaHigh E O-lowAverage E O H C n ≠ 0 := by
    obtain ⟨_,h1,_⟩ := barEta_bounds hE hO hH hC
    obtain ⟨_,h2⟩ := lowAverage_bounds hE hO hH hC n
    exact ne_of_gt (by linarith)
  constructor
  · unfold lowMass twoMass
    field_simp [hn]
    <;> ring
  · have havg : (∑ i : Fin (n+1), etaSeed E O (lowB E O H C i.val))=
        ((n:ℝ)+1)*lowAverage E O H C n := by
      unfold lowAverage
      field_simp [hn]
    rw [havg]
    unfold lowMass highMass
    field_simp [hn,he]
    <;> ring

#print axioms high_low_mass_positive
#print axioms redistributed_moments
end
end BDRS.TwoMomentSix
