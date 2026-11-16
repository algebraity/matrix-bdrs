import AffineSixPieces

namespace BDRS.TwoRow.NoSix
noncomputable section
set_option maxHeartbeats 0

def C0 (a b c d e f rho : ℝ) : ℝ := rho*(c*e-b*d)
def C1 (a b c d e f rho : ℝ) : ℝ := c*(b*d-e*f)+rho*R1 a b c e d
def C2 (a b c d e f rho : ℝ) : ℝ := c*(d*(a*b+2*b*e-e*f)-2*b*e*f)+rho*R2 a b c e d
def C3 (a b c d e f rho : ℝ) : ℝ := b*c*e*(d*(e+2*a-2*f)-b*f)+rho*b*d*e*(b*c-a*e)
def C4 (a b c d e f rho : ℝ) : ℝ := b*c*d*e*(a*e-b*f)
def quartic (a b c d e f rho k : ℝ) : ℝ :=
  b*d*(1+a*k)*(c*k-rho)*(1+e*k)^2-c*e*(1+d*k)*(f*k-rho)*(1+b*k)^2

theorem quartic_identity (a b c d e f rho k : ℝ) :
    quartic a b c d e f rho k=C0 a b c d e f rho+C1 a b c d e f rho*k+
      C2 a b c d e f rho*k^2+C3 a b c d e f rho*k^3+C4 a b c d e f rho*k^4 := by
  unfold quartic C0 C1 C2 C3 C4 R1 R2
  ring

/-- All five coefficients are strictly positive on the complete ordered two-product region. -/
theorem all_coefficients_positive {a b c d e f rho : ℝ}
    (ha : 0<a) (haf : a≤f) (hfb : f<b) (hbe : b<e) (hec : e<c) (hcd : c≤d)
    (hbf : b*f<a*e) (hbd : b*d<c*e) (hrho : 0<rho) :
    0<C0 a b c d e f rho ∧ 0<C1 a b c d e f rho ∧ 0<C2 a b c d e f rho ∧
      0<C3 a b c d e f rho ∧ 0<C4 a b c d e f rho := by
  have hf : 0<f := ha.trans_le haf
  have hb : 0<b := hf.trans hfb
  have he : 0<e := hb.trans hbe
  have hc : 0<c := he.trans hec
  have hd : 0<d := hc.trans_le hcd
  have hab : a<b := haf.trans_lt hfb
  have hba : 0<b-a := sub_pos.2 hab
  have hcf : 0<b-f := sub_pos.2 hfb
  have hce : 0<c-e := sub_pos.2 hec
  have hde : 0<d-e := sub_pos.2 (hec.trans_le hcd)
  have heb : 0<e-b := sub_pos.2 hbe
  have hDelta : 0<a*e-b*f := sub_pos.2 hbf
  have hgap : 0<c*e-b*d := sub_pos.2 hbd
  obtain ⟨hR1,hR2⟩ := affine_pieces_positive ha hab hbe hec hcd hbd
  have hbdEF : 0<b*d-e*f := by
    have hid : b*d-e*f=b*(d-e)+e*(b-f) := by ring
    rw [hid]
    positivity
  have hbcAE : 0<b*c-a*e := by
    have hid : b*c-a*e=b*(c-e)+e*(b-a) := by ring
    rw [hid]
    positivity
  let S : ℝ := a*b+2*b*e-e*f
  have h2bf : 0<2*b-f := by linarith
  have hS : 0<S := by
    have hid : S=a*b+e*(2*b-f) := by dsimp [S]; ring
    rw [hid]
    positivity
  have hK : 0<e^2+2*b*e-b^2 := by
    have hid : e^2+2*b*e-b^2=(e-b)*(e+b)+2*b*e := by ring
    rw [hid]
    positivity
  have hfree2 : 0<d*S-2*b*e*f := by
    have hid : d*S-2*b*e*f=(d-e)*S+b*(a*e-b*f)+b*(e-b)^2+
        (b-f)*(e^2+2*b*e-b^2) := by dsimp [S]; ring
    rw [hid]
    positivity
  let T : ℝ := e+2*a-2*f
  have h2eb : 0<2*e-b := by linarith
  have hTgap : 0<e*T-b*f := by
    have hid : e*T-b*f=2*(a*e-b*f)+(e-b)^2+(b-f)*(2*e-b) := by dsimp [T]; ring
    rw [hid]
    positivity
  have hT : 0<T := by
    by_contra hh
    have hn := mul_nonpos_of_nonneg_of_nonpos he.le (le_of_not_gt hh)
    have hp := mul_pos hb hf
    linarith
  have hfree3 : 0<d*T-b*f := by
    have hid : d*T-b*f=(d-e)*T+(e*T-b*f) := by ring
    rw [hid]
    positivity
  refine ⟨?_,?_,?_,?_,?_⟩
  · exact mul_pos hrho hgap
  · change 0<c*(b*d-e*f)+rho*R1 a b c e d
    positivity
  · change 0<c*(d*S-2*b*e*f)+rho*R2 a b c e d
    positivity
  · change 0<b*c*e*(d*T-b*f)+rho*b*d*e*(b*c-a*e)
    positivity
  · exact mul_pos (by positivity) hDelta

theorem quartic_positive {a b c d e f rho k : ℝ}
    (ha : 0<a) (haf : a≤f) (hfb : f<b) (hbe : b<e) (hec : e<c) (hcd : c≤d)
    (hbf : b*f<a*e) (hbd : b*d<c*e) (hrho : 0<rho) (hk : 0<k) :
    0<quartic a b c d e f rho k := by
  obtain ⟨h0,h1,h2,h3,h4⟩ := all_coefficients_positive ha haf hfb hbe hec hcd hbf hbd hrho
  rw [quartic_identity]
  positivity

#print axioms quartic_identity
#print axioms all_coefficients_positive
#print axioms quartic_positive
end
end BDRS.TwoRow.NoSix
