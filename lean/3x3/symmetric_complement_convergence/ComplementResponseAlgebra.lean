import ComplementParameters

namespace BDRS.SymmetricComplement
noncomputable section
set_option maxHeartbeats 500000

def envelope (R : ℝ) : ℝ := R*(R+2)/(2*R+1)

def pairDen (s R t : ℝ) : ℝ :=
  s*(R+s+t)*(R+1+s*t)+(s*R+1+t)*(R+1+s*t)+(s*R+1+t)*(R+s+t)

lemma pairDen_certificate (s R t : ℝ) :
    (R+1)*pairDen s R t-(1-s)^2*(2*R+1)*(R+1+s*t)=
      t*(2*(1+s)*(R+1)^2-s*(s*R+1)*(R+s))+
      (R+1)*(1+s+s^2)*t^2+3*s*(R+1)^2*(R+1+s*t) := by
  unfold pairDen
  ring

lemma pairDen_pos {s R t : ℝ} (hs : 0≤s) (hR : 1≤R) (ht : 0<t) :
    0<pairDen s R t := by
  unfold pairDen
  have hmi : 0<s*R+1+t := by positivity
  have hmj : 0<R+s+t := by linarith
  have hmk : 0<R+1+s*t := by positivity
  have hfirst := mul_nonneg (mul_nonneg hs hmj.le) hmk.le
  have hsecond := mul_pos hmi hmk
  have hthird := mul_pos hmi hmj
  linarith

lemma pairDen_envelope {s R t : ℝ} (hs : 0≤s) (hs1 : s≤1)
    (hR : 1≤R) (ht : 0<t) :
    (1-s)^2*(2*R+1)*(R+1+s*t)≤(R+1)*pairDen s R t := by
  have hR0 : 0≤R := by linarith
  have hA0 : 0≤s*R+1 := by positivity
  have hB0 : 0≤R+s := by positivity
  have hC0 : 0≤R+1 := by positivity
  have hA : s*R+1≤R+1 := by nlinarith
  have hB : R+s≤R+1 := by linarith
  have hAB : (s*R+1)*(R+s)≤(R+1)^2 := by
    calc
      (s*R+1)*(R+s)≤(R+1)*(R+1) := mul_le_mul hA hB hB0 hC0
      _ =(R+1)^2 := by ring
  have hbracket : 0≤2*(1+s)*(R+1)^2-s*(s*R+1)*(R+s) := by
    have hh := mul_le_mul_of_nonneg_left hAB hs
    have hh2 := mul_nonneg (show 0≤2+s by linarith) (sq_nonneg (R+1))
    nlinarith
  have hterm1 := mul_nonneg ht.le hbracket
  have hterm2 : 0≤(R+1)*(1+s+s^2)*t^2 := by positivity
  have hterm3 : 0≤3*s*(R+1)^2*(R+1+s*t) := by positivity
  have hid := pairDen_certificate s R t
  linarith

lemma pair_ratio_envelope {s R t : ℝ} (hs : 0≤s) (hs1 : s≤1)
    (hR : 1≤R) (ht : 0<t) :
    1+(1-s)^2*(R-1)*(R+1+s*t)/pairDen s R t≤envelope R := by
  have hD := pairDen_pos hs hR ht
  have hRden : 0<2*R+1 := by linarith
  have hh := mul_le_mul_of_nonneg_left (pairDen_envelope hs hs1 hR ht)
    (show 0≤R-1 by linarith)
  unfold envelope
  apply (le_div_iff₀ hRden).2
  apply (mul_le_mul_iff_of_pos_right hD).1
  field_simp [ne_of_gt hD]
  nlinarith

def lowDen (s u t : ℝ) : ℝ :=
  (1+s+t+u)*(2+s*t+u)+s*(1+s+t+s*u)*(2+s*t+u)+
    (1+s+t+s*u)*(1+s+t+u)

def lowCoefficient (s t : ℝ) : ℝ :=
  2*(1+s)*(1+s+t)+(1+s^2)*(2+s*t)-3*s*(1-s)^2*(1-t)

lemma lowDen_certificate (s u t : ℝ) :
    lowDen s u t-3*(1-s)^2*(1-t)*(1+s+t+s*u)=
      (1+s+s^2)*u^2+lowCoefficient s t*u+
      (1+s+t)*(3*s*(3-s)+(4-5*s+4*s^2)*t) := by
  unfold lowDen lowCoefficient
  ring

lemma lowCoefficient_lower {s t : ℝ} (hs : 0≤s) (hs1 : s≤1)
    (ht : 0≤t) (ht1 : t≤1) : 1≤lowCoefficient s t := by
  have hssq : (1-s)^2≤1 := by nlinarith
  have hsp0 : 0≤s*(1-s)^2 := by positivity
  have hsp : s*(1-s)^2≤1 := by
    calc
      s*(1-s)^2≤1*(1-s)^2 := mul_le_mul_of_nonneg_right hs1 (sq_nonneg _)
      _ ≤1 := by simpa using hssq
  have hprod : s*(1-s)^2*(1-t)≤1 := by
    calc
      s*(1-s)^2*(1-t)≤s*(1-s)^2*1 :=
        mul_le_mul_of_nonneg_left (by linarith) hsp0
      _ ≤1 := by simpa using hsp
  have hs3t : 0≤s^3*t := by positivity
  have hst : 0≤s*t := mul_nonneg hs ht
  have hbase : 4≤2*(1+s)*(1+s+t)+(1+s^2)*(2+s*t) := by
    nlinarith [sq_nonneg s]
  unfold lowCoefficient
  nlinarith

lemma lowDen_comparison {s u t : ℝ} (hs : 0≤s) (hs1 : s≤1)
    (hu : 0≤u) (ht : 0≤t) (ht1 : t≤1) :
    3*(1-s)^2*(1-t)*(1+s+t+s*u)≤lowDen s u t := by
  have hJ := lowCoefficient_lower hs hs1 ht ht1
  have hp : 0≤4-5*s+4*s^2 := by nlinarith [sq_nonneg (s-5/8)]
  have hconst : 0≤(1+s+t)*(3*s*(3-s)+(4-5*s+4*s^2)*t) := by
    apply mul_nonneg (by positivity)
    exact add_nonneg (mul_nonneg (by positivity) (by linarith)) (mul_nonneg hp ht)
  have hquad : 0≤(1+s+s^2)*u^2 := by positivity
  have hlin := mul_nonneg (show 0≤lowCoefficient s t by linarith) hu
  have hid := lowDen_certificate s u t
  linarith

#print axioms pairDen_envelope
#print axioms lowDen_comparison
end
end BDRS.SymmetricComplement
