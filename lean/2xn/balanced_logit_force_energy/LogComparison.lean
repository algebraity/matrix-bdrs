import LogisticBasics

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def zMin (R : ℝ) : ℝ := 1+(R-1/R)/2
def tau (R : ℝ) : ℝ := (R-1)/(R+1)

lemma log_tangent_derivative {r : ℝ} (hr : 0<r) :
    HasDerivAt (fun x : ℝ=>Real.log x-2*(x-1)/(x+1))
      ((r-1)^2/(r*(r+1)^2)) r := by
  have hh:=(Real.hasDerivAt_log (ne_of_gt hr)).sub
    ((((hasDerivAt_id r).sub_const 1).const_mul 2).div
      ((hasDerivAt_id r).add_const 1) (ne_of_gt (by linarith : 0<r+1)))
  convert hh using 1
  · funext x
    dsimp only [Pi.sub_apply,Pi.div_apply,id_eq]
    <;>ring
  · simp only [id_eq]
    field_simp [ne_of_gt hr,ne_of_gt (show 0<r+1 by linarith)]
    <;>ring

lemma log_lower_tangent {r : ℝ} (hr : 1<r) :
    2*(r-1)/(r+1)<Real.log r := by
  have hm : StrictMonoOn (fun x : ℝ=>Real.log x-2*(x-1)/(x+1)) (Set.Ici 1) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (1:ℝ))
    · intro x hx
      have hx1 : 1≤x := hx
      exact (log_tangent_derivative (by linarith)).continuousAt.continuousWithinAt
    · intro x hx
      have hx1 : 1<x := by simpa using hx
      rw [(log_tangent_derivative (by linarith : 0<x)).deriv]
      exact div_pos (sq_pos_of_pos (by linarith))
        (mul_pos (by linarith) (sq_pos_of_pos (by linarith)))
  have hh:=hm (by norm_num : (1:ℝ)∈Set.Ici 1) hr.le hr
  norm_num at hh
  linarith

lemma zMin_gt_one {R : ℝ} (hR : 1<R) : 1<zMin R := by
  have hR0 : 0<R :=by linarith
  have hi : 1/R<1 := (div_lt_one hR0).2 (by linarith)
  unfold zMin
  linarith

lemma tau_bounds {R : ℝ} (hR : 1<R) : 0<tau R ∧ tau R<1 := by
  have hd : 0<R+1 := by linarith
  exact ⟨div_pos (by linarith) hd,(div_lt_one hd).2 (by linarith)⟩

lemma zMin_add_one {R : ℝ} (hR : 0<R) :
    zMin R+1=(R^2+4*R-1)/(2*R) := by
  unfold zMin
  field_simp [ne_of_gt hR]
  <;>ring

lemma log_zMin_lower {R : ℝ} (hR : 1<R) : 2*(tau R)^2<Real.log (zMin R) := by
  have hR0 : 0<R := by linarith
  have hd : 0<R^2+4*R-1 := by nlinarith
  have hp : 0<R+1 := by linarith
  have hd' : -1+R*4+R^2≠0 := ne_of_gt (by nlinarith : 0< -1+R*4+R^2)
  have hid : 2*(zMin R-1)/(zMin R+1)-2*(tau R)^2=
      16*R*(R-1)/((R+1)^2*(R^2+4*R-1)) := by
    rw [zMin_add_one hR0]
    unfold zMin tau
    field_simp [ne_of_gt hR0,ne_of_gt hd,ne_of_gt hp,hd']
    <;>ring_nf
    <;>field_simp [hd']
    <;>ring
  have hpos : 0<16*R*(R-1)/((R+1)^2*(R^2+4*R-1)) := by positivity
  have hh:=log_lower_tangent (zMin_gt_one hR)
  linarith

#print axioms log_lower_tangent
#print axioms log_zMin_lower
end
end BDRS.BalancedForce
