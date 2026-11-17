import PullbackOutputPotential

namespace BDRS.ArcMinimum
open Filter BDRS.ForcedOutput
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

/-- The critical reflection's extra damping gives an additional square loss. -/
theorem damped_dissipation {sigma V f : ℝ → ℝ} {m x prev y theta : ℝ}
    (h : PullbackPotential sigma V f m) (htheta : theta^2≤1)
    (hrec : f y=theta*(sigma x-sigma prev)-(sigma y-sigma x)) :
    (f y)^2/2+m/2*(sigma y-sigma x)^2≤
      ForcedOutput.energy sigma V x prev-ForcedOutput.energy sigma V y x := by
  have hh:=h x y
  have hs:=mul_nonneg (sub_nonneg.2 htheta) (sq_nonneg (sigma x-sigma prev))
  rw [hrec] at *
  unfold ForcedOutput.energy
  nlinarith

theorem damped_contraction {sigma V f : ℝ → ℝ} {m s x prev y theta : ℝ}
    (hm : 0≤m) (h : PullbackPotential sigma V f m) (hVs : V s=0)
    (htheta : theta^2≤1)
    (hrec : f y=theta*(sigma x-sigma prev)-(sigma y-sigma x)) :
    (1+m)*ForcedOutput.energy sigma V y x≤ForcedOutput.energy sigma V x prev := by
  have hd:=damped_dissipation h htheta hrec
  have hg:=potential_gradient (x:=y) hm h hVs
  unfold ForcedOutput.energy at *
  nlinarith

theorem damped_geometric {sigma V f : ℝ → ℝ} {m s : ℝ} {a theta : ℕ → ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m) (hVs : V s=0)
    (htheta : ∀ n,(theta n)^2≤1)
    (hrec : ∀ n,f (a (n+2))=theta n*(sigma (a (n+1))-sigma (a n))-
      (sigma (a (n+2))-sigma (a (n+1)))) :
    ∀ n,ForcedOutput.energy sigma V (a (n+1)) (a n)≤
      (1/(1+m))^n*ForcedOutput.energy sigma V (a 1) (a 0) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hp : 0<1+m := by linarith
    have hc:=damped_contraction hm.le h hVs (htheta n) (hrec n)
    have hd : ForcedOutput.energy sigma V (a (n+2)) (a (n+1))≤
        1/(1+m)*ForcedOutput.energy sigma V (a (n+1)) (a n) := by
      rw [one_div_mul_eq_div]
      exact (le_div_iff₀ hp).2 (by nlinarith)
    calc
      ForcedOutput.energy sigma V (a (n+1+1)) (a (n+1))≤
          1/(1+m)*ForcedOutput.energy sigma V (a (n+1)) (a n) := by
            simpa [Nat.add_assoc] using hd
      _≤1/(1+m)*((1/(1+m))^n*ForcedOutput.energy sigma V (a 1) (a 0)) :=
        mul_le_mul_of_nonneg_left ih (by positivity)
      _=(1/(1+m))^(n+1)*ForcedOutput.energy sigma V (a 1) (a 0) := by ring

theorem damped_output_converges {sigma V f : ℝ → ℝ} {m s : ℝ}
    {a theta : ℕ → ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m)
    (hVs : V s=0) (hfs : f s=0)
    (htheta : ∀ n,(theta n)^2≤1)
    (hrec : ∀ n,f (a (n+2))=theta n*(sigma (a (n+1))-sigma (a n))-
      (sigma (a (n+2))-sigma (a (n+1)))) :
    Tendsto (fun n=>sigma (a (n+1))) atTop (𝓝 (sigma s)) := by
  let r:=1/(1+m)
  have hr0 : 0≤r := by dsimp [r];positivity
  have hr1 : r<1 := by
    dsimp [r]
    exact (div_lt_one (by linarith : 0<1+m)).2 (by linarith)
  have he:=damped_geometric hm h hVs htheta hrec
  have hb : ∀ n,(sigma (a (n+1))-sigma s)^2≤
      (2/m*ForcedOutput.energy sigma V (a 1) (a 0))*r^n := by
    intro n
    have hlo:=potential_lower (x:=a (n+1)) h hVs hfs
    have hpos : (sigma (a (n+1))-sigma s)^2≤
        2/m*ForcedOutput.energy sigma V (a (n+1)) (a n) := by
      rw [div_mul_eq_mul_div]
      apply (le_div_iff₀ hm).2
      unfold ForcedOutput.energy
      nlinarith [sq_nonneg (sigma (a (n+1))-sigma (a n))]
    calc
      (sigma (a (n+1))-sigma s)^2≤
          2/m*ForcedOutput.energy sigma V (a (n+1)) (a n) := hpos
      _≤2/m*((1/(1+m))^n*ForcedOutput.energy sigma V (a 1) (a 0)) :=
        mul_le_mul_of_nonneg_left (he n) (by positivity)
      _=(2/m*ForcedOutput.energy sigma V (a 1) (a 0))*r^n := by dsimp [r];ring
  have ht:= (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).const_mul
    (2/m*ForcedOutput.energy sigma V (a 1) (a 0))
  have ht' : Tendsto (fun n : ℕ=>(2/m*ForcedOutput.energy sigma V (a 1) (a 0))*r^n)
      atTop (𝓝 0) := by simpa using ht
  have hs : Tendsto (fun n=>(sigma (a (n+1))-sigma s)^2) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht'
      (fun n=>sq_nonneg _) hb
  have ha:=Real.continuous_sqrt.continuousAt.tendsto.comp hs
  apply tendsto_iff_norm_sub_tendsto_zero.2
  simpa only [Function.comp_def,Real.sqrt_sq_eq_abs,Real.sqrt_zero,
    Real.norm_eq_abs] using ha

/-- A proved global derivative bound suffices; forcing decay is never assumed. -/
theorem converges_from_derivatives {sigma mu : ℝ → ℝ} {b s : ℝ}
    {a theta : ℕ → ℝ}
    (hb0 : 0<b) (hb1 : b<1) (hmu : Continuous mu)
    (hmu0 : ∀ t,0≤mu t) (hmub : ∀ t,mu t≤b)
    (hsigma : ∀ t,HasDerivAt sigma (mu t) t) (hfix : sigma s=s)
    (htheta : ∀ n,0≤theta n ∧ theta n≤1)
    (hrec : ∀ n,a (n+2)=sigma (a (n+1))+
      theta n*(sigma (a (n+1))-sigma (a n))) :
    Tendsto (fun n=>sigma (a (n+1))) atTop (𝓝 s) := by
  let m:=1/b-1
  have hm : 0<m := by
    dsimp [m]
    have hh:1<1/b := (lt_div_iff₀ hb0).2 (by linarith)
    linarith
  have hmb : (1+m)*b=1 := by dsimp [m];field_simp;ring
  let V:=primitive sigma mu s
  have hp : PullbackPotential sigma V (fun t=>t-sigma t) m :=
    primitive_pullback s hm hmb hmu hmu0 hmub hsigma
  have hVs : V s=0 := by simp [V,primitive]
  have hfs : (fun t=>t-sigma t) s=0 := by simp [hfix]
  have ht : ∀ n,(theta n)^2≤1 := by
    intro n
    have hn:=htheta n
    nlinarith
  have hr : ∀ n,(fun t=>t-sigma t) (a (n+2))=
      theta n*(sigma (a (n+1))-sigma (a n))-
        (sigma (a (n+2))-sigma (a (n+1))) := by
    intro n
    dsimp only
    rw [hrec n]
    ring
  simpa only [hfix] using damped_output_converges hm hp hVs hfs ht hr

#print axioms damped_dissipation
#print axioms damped_geometric
#print axioms damped_output_converges
#print axioms converges_from_derivatives
end
end BDRS.ArcMinimum
