import PhysicalForce
import SoftplusPotential

namespace BDRS.BalancedForce
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

lemma value_le_initial {f f' : ℝ → ℝ} {D : ℝ}
    (hf : ∀ r,HasDerivAt f (f' r) r) (hb : ∀ r,0≤r → f' r≤0) (hD : 0≤D) : f D≤f 0 := by
  have hc : Continuous f :=continuous_iff_continuousAt.2 (fun r=>(hf r).continuousAt)
  have hm : AntitoneOn f (Set.Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici (0:ℝ)) hc.continuousOn
      (fun r _=>(hf r).differentiableAt.differentiableWithinAt)
    intro r hr
    rw [(hf r).deriv]
    exact hb r (le_of_lt (by simpa using hr))
  exact hm (by norm_num) hD hD

lemma force_forward_envelope {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (t : ℝ) {D : ℝ} (hD : 0≤D) :
    force k c (t+D)≤force k c t+ell (forceSlope k c t) D := by
  let a:=forceSlope k c t
  have ha : 0<a :=forceSlope_pos hk hc hcs t
  have ha1 : a<1 :=forceSlope_lt_one hk hc hcs hne t
  have hd : ∀ r,HasDerivAt (fun r=>force k c (t+r)-force k c t-ell a r)
      (forceSlope k c (t+r)-logistic (logit a+r)) r := by
    intro r
    have hh:=(((force_derivative hk hc hcs (t+r)).comp r
      ((hasDerivAt_id r).const_add t)).sub_const (force k c t)).sub (ell_derivative ha ha1 r)
    convert hh using 1
    · rfl
    · ring
  have hb : ∀ r,0≤r → forceSlope k c (t+r)-logistic (logit a+r)≤0 := by
    intro r hr
    have hh:=forceSlope_transport hk hc hcs hne t (t+r)
    have he : t+r-t=r :=by ring
    rw [he,abs_of_nonneg hr] at hh
    exact sub_nonpos.2 hh
  have hh:=value_le_initial hd hb hD
  simp only [add_zero,ell_zero,sub_self,sub_zero] at hh
  linarith

lemma force_backward_envelope {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (t : ℝ) {D : ℝ} (hD : 0≤D) :
    force k c t-ell (forceSlope k c t) D≤force k c (t-D) := by
  let a:=forceSlope k c t
  have ha : 0<a :=forceSlope_pos hk hc hcs t
  have ha1 : a<1 :=forceSlope_lt_one hk hc hcs hne t
  have hd : ∀ r,HasDerivAt (fun r=> -force k c (t-r)+force k c t-ell a r)
      (forceSlope k c (t-r)-logistic (logit a+r)) r := by
    intro r
    have hh:=((((force_derivative hk hc hcs (t-r)).comp r
      ((hasDerivAt_const r t).sub (hasDerivAt_id r))).neg).add_const (force k c t)).sub
        (ell_derivative ha ha1 r)
    convert hh using 1
    · rfl
    · ring
  have hb : ∀ r,0≤r → forceSlope k c (t-r)-logistic (logit a+r)≤0 := by
    intro r hr
    have hh:=forceSlope_transport hk hc hcs hne t (t-r)
    have he : |t-r-t|=r := by
      have hsub : t-r-t= -r :=by ring
      rw [hsub,abs_neg,abs_of_nonneg hr]
    rw [he] at hh
    exact sub_nonpos.2 hh
  have hh:=value_le_initial hd hb hD
  simp only [sub_zero,ell_zero,sub_self,neg_add_cancel] at hh
  linarith

def potential (k c : I → ℝ) (star t : ℝ) : ℝ := ∫ r in star..t,force k c r

lemma potential_derivative {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (star t : ℝ) :
    HasDerivAt (potential k c star) (force k c t) t :=
  ((force_continuous hk hc hcs).integral_hasStrictDerivAt star t).hasDerivAt

lemma potential_forward_envelope {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (star t : ℝ) {D : ℝ} (hD : 0≤D) :
    potential k c star (t+D)-potential k c star t≤
      force k c t*D+J (forceSlope k c t) D := by
  let a:=forceSlope k c t
  have ha : 0<a :=forceSlope_pos hk hc hcs t
  have ha1 : a<1 :=forceSlope_lt_one hk hc hcs hne t
  have hd : ∀ r,HasDerivAt
      (fun r=>potential k c star (t+r)-potential k c star t-force k c t*r-J a r)
      (force k c (t+r)-force k c t-ell a r) r := by
    intro r
    have hh:=((((potential_derivative hk hc hcs star (t+r)).comp r
      ((hasDerivAt_id r).const_add t)).sub_const (potential k c star t)).sub
        ((hasDerivAt_id r).const_mul (force k c t))).sub (J_derivative ha ha1 r)
    convert hh using 1
    · rfl
    · ring
  have hb : ∀ r,0≤r → force k c (t+r)-force k c t-ell a r≤0 := by
    intro r hr
    have hh:=force_forward_envelope hk hc hcs hne t hr
    linarith
  have hh:=value_le_initial hd hb hD
  simp only [add_zero,mul_zero,J_zero,sub_self,sub_zero] at hh
  linarith

lemma potential_backward_envelope {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (star t : ℝ) {D : ℝ} (hD : 0≤D) :
    potential k c star (t-D)-potential k c star t≤
      -force k c t*D+J (forceSlope k c t) D := by
  let a:=forceSlope k c t
  have ha : 0<a :=forceSlope_pos hk hc hcs t
  have ha1 : a<1 :=forceSlope_lt_one hk hc hcs hne t
  have hd : ∀ r,HasDerivAt
      (fun r=>potential k c star (t-r)-potential k c star t+force k c t*r-J a r)
      (-force k c (t-r)+force k c t-ell a r) r := by
    intro r
    have hh:=((((potential_derivative hk hc hcs star (t-r)).comp r
      ((hasDerivAt_const r t).sub (hasDerivAt_id r))).sub_const (potential k c star t)).add
        ((hasDerivAt_id r).const_mul (force k c t))).sub (J_derivative ha ha1 r)
    convert hh using 1
    · rfl
    · ring
  have hb : ∀ r,0≤r → -force k c (t-r)+force k c t-ell a r≤0 := by
    intro r hr
    have hh:=force_backward_envelope hk hc hcs hne t hr
    linarith
  have hh:=value_le_initial hd hb hD
  simp only [sub_zero,mul_zero,J_zero,sub_self,zero_add] at hh
  linarith

theorem potential_increment_bound {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (star t d : ℝ) :
    potential k c star (t+d)-potential k c star t≤
      force k c t*d+J (forceSlope k c t) |d| := by
  rcases le_or_gt 0 d with hd|hd
  · rw [abs_of_nonneg hd]
    exact potential_forward_envelope hk hc hcs hne star t hd
  · have hh:=potential_backward_envelope hk hc hcs hne star t (by linarith : 0≤ -d)
    have he : t-(-d)=t+d :=by ring
    rw [he] at hh
    rw [abs_of_neg hd]
    nlinarith

#print axioms force_forward_envelope
#print axioms force_backward_envelope
#print axioms potential_increment_bound
end
end BDRS.BalancedForce
