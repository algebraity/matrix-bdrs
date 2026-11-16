import ModelDerivative
import FiniteMatrixBounds
import ClosedBallRoot

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I : Type*} [Fintype I]

lemma line_box {x y : Six → ℝ} {r u : ℝ} (hr : 0≤r)
    (hx : ∀ h, |x h-1|≤r) (hy : ∀ h, |y h-1|≤r) (hu0 : 0≤u) (hu1 : u≤1) (h : Six) :
    |(x h+u*(y h-x h))-1|≤r := by
  have hid : (x h+u*(y h-x h))-1=(1-u)*(x h-1)+u*(y h-1) := by ring
  rw [hid]
  calc
    |(1-u)*(x h-1)+u*(y h-1)|≤|(1-u)*(x h-1)|+|u*(y h-1)| := abs_add_le _ _
    _ ≤ (1-u)*r+u*r := by
      rw [abs_mul,abs_of_nonneg (by linarith : 0≤1-u),abs_mul,abs_of_nonneg hu0]
      exact add_le_add (mul_le_mul_of_nonneg_left (hx h) (by linarith)) (mul_le_mul_of_nonneg_left (hy h) hu0)
    _ = r := by ring

lemma preconditioned_line_derivative (p : I → Six → ℝ) (cs : I → Six → Option Six)
    (b : I → ℝ) (cm : I → Option Six) (target x v : Six → ℝ)
    (C : Six → Six → ℝ) (u : ℝ) (i : Six)
    (hD : ∀ a, denominator (p a) (cs a) (fun h => x h+u*v h)≠0) :
    HasDerivAt (fun t => (x i+t*v i)-matVec C (model p cs b cm target (fun h => x h+t*v h)) i)
      (∑ h, defect C (modelPartial p cs b cm (fun h => x h+u*v h)) i h*v h) u := by
  have hd := ((hasDerivAt_const u (x i)).add ((hasDerivAt_id u).mul_const (v i))).sub
    (HasDerivAt.fun_sum (u:=Finset.univ) (fun j _ =>
      (model_line_derivative p cs b cm target x v u j hD).const_mul (C i j)))
  convert hd using 1
  · rfl
  · simp only [zero_add,one_mul]
    exact defect_dot_identity C _ v i

/-- All analytic obligations for a six-control affine-posterior Newton certificate.
Finite matrices and center defect/displacement bounds are explicit hypotheses. -/
theorem model_root_of_finite_bounds
    (p : I → Six → ℝ) (cs : I → Six → Option Six) (b : I → ℝ)
    (cm : I → Option Six) (target : Six → ℝ) (C D : Six → Six → ℝ)
    (N S r δ : ℝ)
    (hp : ∀ a j, 0≤p a j) (hs : ∀ a, ∑ j, p a j=1)
    (hb : ∀ a, 0≤b a) (hb2 : ∑ a, b a≤2)
    (hN : 0≤N) (hS : 0≤S) (hr : 0≤r) (hr2 : r≤1/2)
    (hC : ∀ i, ∑ j, |C i j|≤N)
    (hDC : ∀ i h, (∑ j, D i j*C j h)=(if i=h then 1 else 0))
    (hdef : ∀ i, ∑ h, |defect C (modelCenterPartial p cs b cm) i h|≤S)
    (hdis : ∀ i, |matVec C (model p cs b cm target (fun _ => 1)) i|≤δ)
    (hκ : S+360*r*N<1) (hmove : δ≤(1-(S+360*r*N))*r) :
    ∃ t : Six → ℝ, (∀ h, |t h-1|≤r) ∧ (∀ j, model p cs b cm target t j=0) := by
  let F : (Six → ℝ) → Six → ℝ := model p cs b cm target
  let G : (Six → ℝ) → Six → ℝ := fun t => t-matVec C (F t)
  let κ := S+360*r*N
  have hκ0 : 0≤κ := by dsimp [κ]; positivity
  have hcontract : ∀ x, ‖x-(fun _ => 1)‖≤r → ∀ y, ‖y-(fun _ => 1)‖≤r →
      ‖G x-G y‖≤κ*‖x-y‖ := by
    intro x hx y hy
    have hxb : ∀ h, |x h-1|≤r := fun h => by
      have hh : |x h-1|≤‖x-(fun _ => 1)‖ := by
        have hn := norm_le_pi_norm (x-(fun _ => 1)) h
        change ‖x h-1‖≤‖x-(fun _ => 1)‖ at hn
        exact hn
      exact hh.trans hx
    have hyb : ∀ h, |y h-1|≤r := fun h => by
      have hh : |y h-1|≤‖y-(fun _ => 1)‖ := by
        have hn := norm_le_pi_norm (y-(fun _ => 1)) h
        change ‖y h-1‖≤‖y-(fun _ => 1)‖ at hn
        exact hn
      exact hh.trans hy
    apply (pi_norm_le_iff_of_nonneg (mul_nonneg hκ0 (norm_nonneg _))).2
    intro i
    let v : Six → ℝ := y-x
    let f : ℝ → ℝ := fun u => (x i+u*v i)-matVec C (F (fun h => x h+u*v h)) i
    let df : ℝ → ℝ := fun u => ∑ h, defect C (modelPartial p cs b cm (fun h => x h+u*v h)) i h*v h
    have hbox : ∀ u ∈ Set.Icc (0:ℝ) 1, ∀ h, |(x h+u*v h)-1|≤r := by
      intro u hu h
      exact line_box hr hxb hyb hu.1 hu.2 h
    have hderiv : ∀ u ∈ Set.Icc (0:ℝ) 1, HasDerivAt f (df u) u := by
      intro u hu
      apply preconditioned_line_derivative
      intro a
      have hbnd := denominator_variation (c:=cs a) (hp a) (hs a) (hbox u hu) hr
      have hhalf := (denominator_bounds hr hr2 hbnd).1
      exact ne_of_gt (by linarith)
    have hbound : ∀ u ∈ Set.Ico (0:ℝ) 1, ‖df u‖≤κ*‖v‖ := by
      intro u hu
      have hrow := defect_row_bound hN (show 0≤60*r by positivity) hC hdef
        (fun j h => modelPartial_variation hp hs hb hb2 (hbox u ⟨hu.1,hu.2.le⟩) hr hr2 j h) i
      have hh := (dot_bound (defect C (modelPartial p cs b cm (fun h => x h+u*v h)) i) v).trans
        (mul_le_mul_of_nonneg_right hrow (norm_nonneg v))
      dsimp [df]
      simpa only [Real.norm_eq_abs,show S+6*(60*r)*N=κ by dsimp [κ]; ring] using hh
    have hv := norm_image_sub_le_of_norm_deriv_le_segment_01'
      (fun u hu => (hderiv u hu).hasDerivWithinAt) hbound
    have hzero : f 0=G x i := by simp [f,G,F,v,matVec]
    have hone : f 1=G y i := by simp [f,G,F,v,matVec]
    rw [hzero,hone] at hv
    simpa only [Pi.sub_apply,norm_sub_rev,show v=y-x by rfl] using hv
  have hdisp : ‖matVec C (F (fun _ => 1))‖≤(1-κ)*r := by
    apply (pi_norm_le_iff_of_nonneg (by nlinarith [hκ])).2
    intro i
    exact (hdis i).trans hmove
  obtain ⟨t,ht,ht0⟩ := root_of_closed_ball_contraction F (matVec C) (fun _ => 1) r κ
    hr hκ0 hκ (inverse_matVec_injective hDC) (by ext i; simp [matVec]) hcontract hdisp
  refine ⟨t,?_,?_⟩
  · intro h
    have hh : |t h-1|≤‖t-(fun _ => 1)‖ := by
      have hn := norm_le_pi_norm (t-(fun _ => 1)) h
      change ‖t h-1‖≤‖t-(fun _ => 1)‖ at hn
      exact hn
    exact hh.trans ht
  · intro j
    exact congrFun ht0 j

#print axioms model_root_of_finite_bounds
end
end BDRS.RationalRoot
