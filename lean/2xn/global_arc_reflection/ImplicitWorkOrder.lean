import ImplicitSpeedWork

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

lemma arcDiagonal_toward_above {q : ℝ} (hq : P.implicitStar R≤q) :
    P.implicitStar R≤P.arcDiagonal R q ∧ P.arcDiagonal R q≤q :=by
  rcases eq_or_lt_of_le hq with he|he
  · rw [←he,P.implicitStar_fixed]
    exact ⟨le_rfl,le_rfl⟩
  · exact ⟨(P.arcDiagonal_restoring_above R he).1.le,(P.arcDiagonal_restoring_above R he).2.le⟩

lemma arcDiagonal_toward_below {q : ℝ} (hq : q≤P.implicitStar R) :
    q≤P.arcDiagonal R q ∧ P.arcDiagonal R q≤P.implicitStar R :=by
  rcases lt_or_eq_of_le hq with he|he
  · exact ⟨(P.arcDiagonal_restoring_below R he).1.le,(P.arcDiagonal_restoring_below R he).2.le⟩
  · rw [he,P.implicitStar_fixed]
    exact ⟨le_rfl,le_rfl⟩

lemma oriented_output_order {e : ℝ} (he : e=1 ∨ e=-1) (q v : ℝ) (hv : 0≤v)
    (hq : 0≤e*(P.speedOutput R e q v-q))
    (hz : 0≤e*(P.speedOutput R e q v-P.implicitStar R)) :
    P.speedOutput R e q v∈uIcc (P.speedMatch e q v) (P.speedLag e q v) :=by
  rcases he with rfl|rfl
  · have hs : P.implicitStar R≤P.speedOutput R 1 q v :=by linarith
    have hm : P.implicitStar R≤P.speedMatch 1 q v :=by
      have hd : P.arcDiagonal R (P.implicitStar R)≤P.arcDiagonal R (P.speedMatch 1 q v) :=by
        simpa only [P.implicitStar_fixed,speedOutput] using hs
      exact (P.arcDiagonal_strictMono R).le_iff_le.1 hd
    have hb:=(P.arcDiagonal_toward_above R hm).2
    have hl : P.speedLag 1 q v≤P.speedOutput R 1 q v :=by dsimp [speedLag];linarith
    exact mem_uIcc.mpr (Or.inr ⟨hl,hb⟩)
  · have hs : P.speedOutput R (-1) q v≤P.implicitStar R :=by linarith
    have hm : P.speedMatch (-1) q v≤P.implicitStar R :=by
      have hd : P.arcDiagonal R (P.speedMatch (-1) q v)≤P.arcDiagonal R (P.implicitStar R) :=by
        simpa only [P.implicitStar_fixed,speedOutput] using hs
      exact (P.arcDiagonal_strictMono R).le_iff_le.1 hd
    have hb:=(P.arcDiagonal_toward_below R hm).1
    have hl : P.speedOutput R (-1) q v≤P.speedLag (-1) q v :=by dsimp [speedLag];linarith
    exact mem_uIcc.mpr (Or.inl ⟨hb,hl⟩)

lemma speedOutput_oriented_mono {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a b : ℝ} (hab : a≤b) :
    e*P.speedOutput R e q a≤e*P.speedOutput R e q b :=
  (P.speedOutput_oriented_strictMono R he q).monotone hab

lemma speedOutput_threshold {e : ℝ} (he : e=1 ∨ e=-1) (q target : ℝ)
    {v : ℝ} (hv : 0≤v)
    (h0 : e*P.speedOutput R e q 0≤e*target)
    (h1 : e*target≤e*P.speedOutput R e q v) :
    ∃ a∈Icc (0:ℝ) v,P.speedOutput R e q a=target :=by
  have hc : Continuous (fun u=>e*P.speedOutput R e q u) :=
    continuous_iff_continuousAt.2 (fun u=>((P.speedOutput_derivative R e q u).const_mul e).continuousAt)
  obtain ⟨a,ha,heq⟩:=intermediate_value_Icc hv hc.continuousOn ⟨h0,h1⟩
  refine ⟨a,ha,?_⟩
  have hs:=orientation_sq he
  rcases he with rfl|rfl <;>linarith

lemma speedWork_at_current {e : ℝ} (q a : ℝ)
    (ha : P.speedOutput R e q a=q) : P.speedWork R e q a=-a^2/2 :=by
  simp only [speedWork,ha,sub_self,zero_pow (by decide : 2≠0),zero_div,add_zero]
  ring

lemma speedWork_at_star {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a : ℝ} (ha : 0≤a) (hstar : P.speedOutput R e q a=P.implicitStar R) :
    P.speedWork R e q a≤-P.implicitPotential R q :=by
  have hm : P.speedMatch e q a=P.implicitStar R :=by
    exact (P.arcDiagonal_strictMono R).injective
      (by simpa only [speedOutput,P.implicitStar_fixed] using hstar)
  have hb:=P.speedDisplacement_bounds he q ha
  have hd : (P.implicitStar R-q)^2≤a^2 :=by
    have hd0 : P.speedDisplacement e q a=e*(P.implicitStar R-q) :=by
      unfold speedDisplacement
      rw [hm]
    rw [hd0] at hb
    have hs:=orientation_sq he
    have hsquare : (e*(P.implicitStar R-q))^2=(P.implicitStar R-q)^2 :=by
      rw [mul_pow,hs,one_mul]
    nlinarith
  unfold speedWork
  rw [hstar,P.implicitPotential_star]
  nlinarith

/-- General all-rho outward move: the same physical implicit energy strictly decreases. -/
theorem implicitWork_outward {e : ℝ} (he : e=1 ∨ e=-1) {q v : ℝ}
    (hv : 0<v) (hz : 0≤e*(q-P.implicitStar R))
    (hout : 0<e*(P.speedOutput R e q v-q)) :
    P.speedWork R e q v<0 :=by
  have hstart : e*P.speedOutput R e q 0≤e*q :=by
    rw [P.speedOutput_zero]
    rcases he with rfl|rfl
    · have hq : P.implicitStar R≤q :=by linarith
      have hh:=(P.arcDiagonal_toward_above R hq).2
      linarith
    · have hq : q≤P.implicitStar R :=by linarith
      have hh:=(P.arcDiagonal_toward_below R hq).1
      linarith
  have hend : e*q≤e*P.speedOutput R e q v :=by nlinarith
  obtain ⟨a,ha,hs⟩:=P.speedOutput_threshold R he q q hv.le hstart hend
  have horder : ∀ t∈Icc a v,P.speedOutput R e q t∈uIcc (P.speedMatch e q t) (P.speedLag e q t) :=by
    intro t ht
    have hm:=P.speedOutput_oriented_mono R he q ht.1
    rw [hs] at hm
    have hqt : 0≤e*(P.speedOutput R e q t-q) :=by nlinarith
    apply P.oriented_output_order R he q t (ha.1.trans ht.1) hqt
    nlinarith
  have hb:=P.speedWork_interval_bound R he q ha.1 ha.2 horder
  rw [P.speedWork_at_current R q a hs] at hb
  have hk:=R.correlationRate_bounds
  have hdec : -(1-R.correlationRate)*v^2/2-R.correlationRate*a^2/2<0 :=by
    have hp:=mul_pos (sub_pos.2 hk.2) (sq_pos_of_pos hv)
    have hn:=mul_nonneg hk.1.le (sq_nonneg a)
    nlinarith
  linarith

/-- A crossing includes equality at the fixed point and permits repeated endpoint states. -/
theorem implicitWork_crossing {e : ℝ} (he : e=1 ∨ e=-1) {q v : ℝ}
    (hq : q∈P.implicitInterval R) (hv : 0<v)
    (hz : e*(q-P.implicitStar R)<0)
    (hout : 0≤e*(P.speedOutput R e q v-P.implicitStar R)) :
    P.speedWork R e q v<0 :=by
  have hstart : e*P.speedOutput R e q 0≤e*P.implicitStar R :=by
    rw [P.speedOutput_zero]
    rcases he with rfl|rfl
    · have hqz : q<P.implicitStar R :=by linarith
      have hh:=(P.arcDiagonal_restoring_below R hqz).2
      linarith
    · have hqz : P.implicitStar R<q :=by linarith
      have hh:=(P.arcDiagonal_restoring_above R hqz).1
      linarith
  have hend : e*P.implicitStar R≤e*P.speedOutput R e q v :=by nlinarith
  obtain ⟨a,ha,hs⟩:=P.speedOutput_threshold R he q (P.implicitStar R) hv.le hstart hend
  have horder : ∀ t∈Icc a v,P.speedOutput R e q t∈uIcc (P.speedMatch e q t) (P.speedLag e q t) :=by
    intro t ht
    have hm:=P.speedOutput_oriented_mono R he q ht.1
    rw [hs] at hm
    have hzt : 0≤e*(P.speedOutput R e q t-P.implicitStar R) :=by nlinarith
    apply P.oriented_output_order R he q t (ha.1.trans ht.1) (by nlinarith) hzt
  have hb:=P.speedWork_interval_bound R he q ha.1 ha.2 horder
  have hbase:=P.speedWork_at_star R he q ha.1 hs
  have hneq : q≠P.implicitStar R :=by intro h;rw [h] at hz;simp at hz
  have hpot:=P.implicitPotential_pos R hq hneq
  have hsq : 0≤v^2-a^2 :=by nlinarith [ha.1,ha.2]
  have hrem:=mul_nonneg (sub_pos.2 R.correlationRate_bounds.2).le hsq
  linarith

#print axioms implicitWork_outward
#print axioms implicitWork_crossing
end Model
end
end BDRS.GlobalArc
