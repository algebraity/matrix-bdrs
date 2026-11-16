import ImplicitEnergy
import Cycle

namespace BDRS.ForcedOutput
open Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

/-- Strong convexity measured in the actual diagonal coordinate, without an inverse. -/
def PullbackPotential (sigma V f : ℝ → ℝ) (m : ℝ) : Prop :=
  ∀ x y, V y+f y*(sigma x-sigma y)+m/2*(sigma x-sigma y)^2≤V x

def energy (sigma V : ℝ → ℝ) (x prev : ℝ) : ℝ :=
  V x+(sigma x-sigma prev)^2/2

lemma potential_lower {sigma V f : ℝ → ℝ} {m s x : ℝ}
    (h : PullbackPotential sigma V f m) (hVs : V s=0) (hfs : f s=0) :
    m/2*(sigma x-sigma s)^2≤V x := by
  have hh := h x s
  simpa only [hVs,hfs,zero_mul,zero_add] using hh

lemma potential_gradient {sigma V f : ℝ → ℝ} {m s x : ℝ}
    (hm : 0≤m) (h : PullbackPotential sigma V f m) (hVs : V s=0) :
    2*m*V x≤(f x)^2 := by
  have hh := h s x
  rw [hVs] at hh
  have hb := mul_le_mul_of_nonneg_left hh (show 0≤2*m by positivity)
  nlinarith [sq_nonneg (f x-m*(sigma x-sigma s))]

lemma energy_nonneg {sigma V f : ℝ → ℝ} {m s x prev : ℝ}
    (hm : 0≤m) (h : PullbackPotential sigma V f m) (hVs : V s=0) (hfs : f s=0) :
    0≤energy sigma V x prev := by
  have hh := potential_lower (x:=x) h hVs hfs
  have hp : 0≤m/2*(sigma x-sigma s)^2 := by positivity
  unfold energy
  nlinarith [sq_nonneg (sigma x-sigma prev)]

/-- Exact actual-coordinate accounting for a forced implicit step. -/
theorem dissipation {sigma V f : ℝ → ℝ} {m x prev y delta : ℝ}
    (h : PullbackPotential sigma V f m)
    (hrec : f y=delta-(sigma y-2*sigma x+sigma prev)) :
    energy sigma V y x-energy sigma V x prev≤
      delta*(sigma y-sigma x)-(sigma y-2*sigma x+sigma prev)^2/2-
        m/2*(sigma y-sigma x)^2 := by
  have hh := h x y
  rw [hrec] at hh
  unfold energy
  nlinarith

lemma young {m delta v : ℝ} (hm : 0<m) : delta*v≤m/4*v^2+delta^2/m := by
  apply sub_nonpos.mp
  have hid : m*(delta*v-(m/4*v^2+delta^2/m))=-(delta-m*v/2)^2 := by
    field_simp [ne_of_gt hm]
    <;> ring
  have hn : m*(delta*v-(m/4*v^2+delta^2/m))≤m*0 := by
    rw [mul_zero,hid]
    exact neg_nonpos.mpr (sq_nonneg _)
  exact (mul_le_mul_iff_right₀ hm).1 hn

/-- Input-to-state energy contraction; its input is the actual OUTPUT forcing. -/
theorem contraction {sigma V f : ℝ → ℝ} {m s x prev y delta : ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m) (hVs : V s=0)
    (hrec : f y=delta-(sigma y-2*sigma x+sigma prev)) :
    energy sigma V y x≤(2/(2+m))*energy sigma V x prev+delta^2/m := by
  have hd := dissipation h hrec
  have hg := potential_gradient (x:=y) hm.le h hVs
  rw [hrec] at hg
  have hsquare := sq_nonneg (delta+(sigma y-2*sigma x+sigma prev))
  have hgrad : m*V y≤(sigma y-2*sigma x+sigma prev)^2+delta^2 := by nlinarith
  have hy : delta*(sigma y-sigma x)≤m/4*(sigma y-sigma x)^2+(1/m)*delta^2 := by
    convert young (delta:=delta) (v:=sigma y-sigma x) hm using 1 <;> ring
  have hscaled : (1+m/2)*energy sigma V y x≤
      energy sigma V x prev+(1/2+1/m)*delta^2 := by
    unfold energy at *
    nlinarith
  have hmp : 0<2+m := by linarith
  have hidentity : (2/(2+m))*energy sigma V x prev+delta^2/m=
      (energy sigma V x prev+(1/2+1/m)*delta^2)/(1+m/2) := by
    field_simp [ne_of_gt hm,ne_of_gt hmp,show 1+m/2≠0 by linarith]
    <;> ring
  rw [hidentity]
  exact (le_div_iff₀ (by linarith : 0<1+m/2)).2 (by nlinarith)

/-- A nonnegative scalar contraction tolerates any vanishing additive input. -/
theorem scalar_contraction_tendsto_zero {E eta : ℕ → ℝ} {q : ℝ}
    (hq0 : 0≤q) (hq1 : q<1) (hE : ∀ n,0≤E n)
    (hstep : ∀ n,E (n+1)≤q*E n+eta n) (heta : Tendsto eta atTop (𝓝 0)) :
    Tendsto E atTop (𝓝 0) := by
  apply Metric.tendsto_atTop.2
  intro eps heps
  have htail : ∀ᶠ n in atTop,eta n<(1-q)*eps/2 :=
    (tendsto_order.1 heta).2 _ (by nlinarith)
  obtain ⟨N,hN⟩ := eventually_atTop.1 htail
  have hb : ∀ k,E (N+k)≤q^k*E N+eps/2 := by
    intro k
    induction k with
    | zero => simp only [Nat.add_zero,pow_zero,one_mul]; linarith
    | succ k ih =>
        have hn := (hN (N+k) (by omega)).le
        have hmul := mul_le_mul_of_nonneg_left ih hq0
        calc
          E (N+(k+1))=E ((N+k)+1) := by congr 1 <;> omega
          _ ≤ q*E (N+k)+eta (N+k) := hstep _
          _ ≤ q*(q^k*E N+eps/2)+(1-q)*eps/2 := add_le_add hmul hn
          _ = q^(k+1)*E N+eps/2 := by ring
  have hp : Tendsto (fun k : ℕ => q^k*E N) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq1).mul_const (E N)
  obtain ⟨K,hK⟩ := eventually_atTop.1 ((tendsto_order.1 hp).2 (eps/2) (by linarith))
  refine ⟨N+K,?_⟩
  intro n hn
  have hnk : N+(n-N)=n := by omega
  have hk := hK (n-N) (by omega)
  have he := hb (n-N)
  rw [hnk] at he
  rw [Real.dist_eq,sub_zero,abs_of_nonneg (hE n)]
  linarith

theorem energy_tendsto_zero {sigma V f : ℝ → ℝ} {m s : ℝ} {u delta : ℕ → ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m) (hVs : V s=0) (hfs : f s=0)
    (hrec : ∀ n,f (u (n+2))=delta n-(sigma (u (n+2))-2*sigma (u (n+1))+sigma (u n)))
    (hdelta : Tendsto delta atTop (𝓝 0)) :
    Tendsto (fun n => energy sigma V (u (n+1)) (u n)) atTop (𝓝 0) := by
  have hq0 : 0≤2/(2+m) := by positivity
  have hq1 : 2/(2+m)<1 := (div_lt_one (by linarith : 0<2+m)).2 (by linarith)
  refine scalar_contraction_tendsto_zero (eta:=fun n => delta n^2/m) hq0 hq1
    (fun n => energy_nonneg hm.le h hVs hfs) ?_ ?_
  · intro n
    exact contraction hm h hVs (hrec n)
  · simpa using (hdelta.pow 2).div_const m

/-- Vanishing forcing implies vanishing residual, even if the diagonal has zero derivative. -/
theorem residual_tendsto_zero {sigma V f : ℝ → ℝ} {m s : ℝ} {u delta : ℕ → ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m) (hVs : V s=0) (hfs : f s=0)
    (hrec : ∀ n,f (u (n+2))=delta n-(sigma (u (n+2))-2*sigma (u (n+1))+sigma (u n)))
    (hdelta : Tendsto delta atTop (𝓝 0)) :
    Tendsto (fun n => f (u n)) atTop (𝓝 0) := by
  have he := energy_tendsto_zero hm h hVs hfs hrec hdelta
  have hV : ∀ x,0≤V x := by
    intro x
    have hh := potential_lower (x:=x) h hVs hfs
    have hp : 0≤m/2*(sigma x-sigma s)^2 := by positivity
    linarith
  have hsquared : Tendsto (fun n => (sigma (u (n+1))-sigma (u n))^2) atTop (𝓝 0) := by
    have hb : ∀ n,(sigma (u (n+1))-sigma (u n))^2≤
        2*energy sigma V (u (n+1)) (u n) := by
      intro n
      unfold energy
      nlinarith [hV (u (n+1))]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (by simpa using he.const_mul 2) (fun n => sq_nonneg _) hb
  have habs := Real.continuous_sqrt.continuousAt.tendsto.comp hsquared
  have hv : Tendsto (fun n => sigma (u (n+1))-sigma (u n)) atTop (𝓝 0) := by
    apply tendsto_iff_norm_sub_tendsto_zero.2
    simpa only [Function.comp_def,Real.sqrt_sq_eq_abs,Real.sqrt_zero,sub_zero,Real.norm_eq_abs] using habs
  have ha := (hv.comp (tendsto_add_atTop_nat 1)).sub hv
  have hh := hdelta.sub ha
  have htail : Tendsto (fun n => f (u (n+2))) atTop (𝓝 0) := by
    convert hh using 1
    · funext n
      simp only [Function.comp_def]
      rw [hrec]
      congr 1
      ring
    · ring
  exact (tendsto_add_atTop_iff_nat (f:=fun n => f (u n)) 2).1 htail

theorem state_converges_of_forcing {sigma V f : ℝ → ℝ} {m s C : ℝ} {u delta : ℕ → ℝ}
    (hm : 0<m) (h : PullbackPotential sigma V f m) (hVs : V s=0) (hfs : f s=0)
    (hrec : ∀ n,f (u (n+2))=delta n-(sigma (u (n+2))-2*sigma (u (n+1))+sigma (u n)))
    (hdelta : Tendsto delta atTop (𝓝 0)) (hC : 0≤C)
    (hcoerce : ∀ t,|t-s|≤C*|f t|) : Tendsto u atTop (𝓝 s) := by
  have hf := residual_tendsto_zero hm h hVs hfs hrec hdelta
  have hb : Tendsto (fun n => C*|f (u n)|) atTop (𝓝 0) := by simpa using hf.abs.const_mul C
  have hh : Tendsto (fun n => |u n-s|) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hb
      (fun n => abs_nonneg _) (fun n => hcoerce (u n))
  apply tendsto_iff_norm_sub_tendsto_zero.2
  simpa only [Real.norm_eq_abs] using hh

#print axioms contraction
#print axioms scalar_contraction_tendsto_zero
#print axioms energy_tendsto_zero
#print axioms state_converges_of_forcing
end
end BDRS.ForcedOutput
