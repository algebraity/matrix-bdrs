import OneSidedOrder
import TwoRowDiagonal

namespace BDRS.TwoRow.OneSided
open BDRS.TwoRow BDRS.OneSided Filter Set
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def logMap (k c : J → ℝ) (rho t u : ℝ) : ℝ :=
  Real.log (scalarMap k c rho (Real.exp t) (Real.exp u))

/-- Positive finite data put every scalar output in one fixed positive compact interval. -/
theorem scalarMap_uniform_bounds {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) :
    ∃ a b : ℝ, 0<a ∧ 0<b ∧ ∀ x y, 0<x → 0<y →
      a ≤ scalarMap k c rho x y ∧ scalarMap k c rho x y ≤ b := by
  classical
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ k Finset.univ_nonempty
  obtain ⟨j,_,hmax⟩ := Finset.exists_max_image Finset.univ k Finset.univ_nonempty
  refine ⟨rho/k j,rho/k i,div_pos hrho (hk j),div_pos hrho (hk i),?_⟩
  intro x y hx hy
  have hw : ∀ l, 0 ≤ c l*(1+k l*y)/(1+k l*x)^2 := by
    intro l
    exact (div_pos (mul_pos (hc l) (by nlinarith [mul_pos (hk l) hy]))
      (sq_pos_of_pos (by nlinarith [mul_pos (hk l) hx]))).le
  have hlo : k i*numerator k c x y ≤ denominator k c x y := by
    unfold numerator denominator
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro l _
    have hh := mul_le_mul_of_nonneg_right (hmin l (Finset.mem_univ _)) (hw l)
    convert hh using 1 <;> ring
  have hhi : denominator k c x y ≤ k j*numerator k c x y := by
    unfold numerator denominator
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro l _
    have hh := mul_le_mul_of_nonneg_right (hmax l (Finset.mem_univ _)) (hw l)
    convert hh using 1 <;> ring
  have hD := denominator_pos hk hc hx hy
  unfold scalarMap
  constructor
  · apply (div_le_div_iff₀ (hk j) hD).2
    nlinarith [mul_le_mul_of_nonneg_left hhi hrho.le]
  · apply (div_le_div_iff₀ hD (hk i)).2
    nlinarith [mul_le_mul_of_nonneg_left hlo hrho.le]

theorem logMap_continuous {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) :
    Continuous (fun p : ℝ × ℝ => logMap k c rho p.1 p.2) := by
  have hN : Continuous (fun p : ℝ × ℝ => numerator k c (Real.exp p.1) (Real.exp p.2)) := by
    unfold numerator
    apply continuous_finsetSum
    intro j _
    apply Continuous.div (by fun_prop) (by fun_prop)
    intro p
    exact ne_of_gt (sq_pos_of_pos (by nlinarith [mul_pos (hk j) (Real.exp_pos p.1)]))
  have hD : Continuous (fun p : ℝ × ℝ => denominator k c (Real.exp p.1) (Real.exp p.2)) := by
    unfold denominator
    apply continuous_finsetSum
    intro j _
    apply Continuous.div (by fun_prop) (by fun_prop)
    intro p
    exact ne_of_gt (sq_pos_of_pos (by nlinarith [mul_pos (hk j) (Real.exp_pos p.1)]))
  have hS : Continuous (fun p : ℝ × ℝ => scalarMap k c rho (Real.exp p.1) (Real.exp p.2)) := by
    exact (continuous_const.mul hN).div hD
      (fun p => ne_of_gt (denominator_pos hk hc (Real.exp_pos p.1) (Real.exp_pos p.2)))
  exact hS.log (fun p => ne_of_gt (scalarMap_pos hk hc hrho (Real.exp_pos p.1) (Real.exp_pos p.2)))

lemma logMap_previous_antitone {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho) (t : ℝ) :
    Antitone (logMap k c rho t) := by
  intro u v huv
  exact Real.log_le_log (scalarMap_pos hk hc hrho (Real.exp_pos t) (Real.exp_pos v))
    (scalarMap_previous_antitone hk hc hrho (Real.exp_pos t) (Real.exp_pos u)
      (Real.exp_le_exp.mpr huv))

lemma restoring_at_fixed {k c : J → ℝ} {rho s : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hs : 0<s) (hfix : scalarMap k c rho s s=s) :
    (∀ t, t<Real.log s → t<logMap k c rho t t) ∧
      (∀ t, Real.log s<t → logMap k c rho t t<t) := by
  obtain ⟨z,hz,hzfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc hrho
  have heq : z=s := by
    rcases lt_trichotomy z s with h | h | h
    · have hh := (habove s h).2
      rw [hfix] at hh
      exact (lt_irrefl _ hh).elim
    · exact h
    · have hh := (hbelow s hs h).1
      rw [hfix] at hh
      exact (lt_irrefl _ hh).elim
  subst z
  constructor
  · intro t ht
    have het : Real.exp t<s := (Real.log_lt_log_iff (Real.exp_pos t) hs).1 (by simpa using ht)
    have hh := Real.log_lt_log (Real.exp_pos t) (hbelow (Real.exp t) (Real.exp_pos t) het).1
    simpa only [Real.log_exp,logMap] using hh
  · intro t ht
    have het : s<Real.exp t := (Real.log_lt_log_iff hs (Real.exp_pos t)).1 (by simpa using ht)
    have hh := Real.log_lt_log (scalarMap_pos hk hc hrho (Real.exp_pos t) (Real.exp_pos t))
      (habove (Real.exp t) het).2
    simpa only [Real.log_exp,logMap] using hh

/-- Actual positive two-row scalar dynamics converge whenever their tail is on one side
of the unique diagonal fixed point. Constant column ratios are included. -/
theorem scalar_converges_of_eventually_one_sided {k c : J → ℝ} {rho s : ℝ} {x : ℕ → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    (hs : 0<s) (hfix : scalarMap k c rho s s=s)
    (hx : ∀ n,0<x n)
    (hrec : ∀ n,x (n+2)=scalarMap k c rho (x (n+1)) (x n))
    (hside : (∃ N,∀ n,N≤n → s≤x n) ∨ (∃ N,∀ n,N≤n → x n≤s)) :
    Tendsto x atTop (𝓝 s) := by
  let t : ℕ → ℝ := fun n => Real.log (x (n+2))
  have htr : ∀ n,t (n+2)=logMap k c rho (t (n+1)) (t n) := by
    intro n
    dsimp only [t,logMap]
    rw [Real.exp_log (hx _),Real.exp_log (hx _)]
    convert congrArg Real.log (hrec (n+2)) using 1 <;> congr 1 <;> omega
  obtain ⟨a,b,ha,hb,hbounds⟩ := scalarMap_uniform_bounds hk hc hrho
  have htbounds : ∀ n,Real.log a≤t n ∧ t n≤Real.log b := by
    intro n
    have hh := hbounds (x (n+1)) (x n) (hx _) (hx _)
    rw [←hrec n] at hh
    exact ⟨Real.log_le_log ha hh.1,Real.log_le_log (hx _) hh.2⟩
  have htup : BddAbove (range t) := ⟨Real.log b,by rintro _ ⟨n,rfl⟩; exact (htbounds n).2⟩
  have htdown : BddBelow (range t) := ⟨Real.log a,by rintro _ ⟨n,rfl⟩; exact (htbounds n).1⟩
  have htside : (∃ N,∀ n,N≤n → Real.log s≤t n) ∨
      (∃ N,∀ n,N≤n → t n≤Real.log s) := by
    rcases hside with ⟨N,hN⟩ | ⟨N,hN⟩
    · exact Or.inl ⟨N,fun n hn => Real.log_le_log hs (hN (n+2) (by omega))⟩
    · exact Or.inr ⟨N,fun n hn => Real.log_le_log (hx _) (hN (n+2) (by omega))⟩
  obtain ⟨hlo,hhi⟩ := restoring_at_fixed hk hc hrho hs hfix
  have htfix : logMap k c rho (Real.log s) (Real.log s)=Real.log s := by
    simp only [logMap,Real.exp_log hs,hfix]
  have htlim := eventually_one_sided_converges (logMap_continuous hk hc hrho)
    (logMap_previous_antitone hk hc hrho) htfix hlo hhi htr htup htdown htside
  have hlog : Tendsto (fun n => Real.log (x n)) atTop (𝓝 (Real.log s)) :=
    (tendsto_add_atTop_iff_nat (f:=fun n => Real.log (x n)) 2).1 htlim
  have hlim := Real.continuous_exp.tendsto (Real.log s) |>.comp hlog
  have hfun : (fun n => Real.exp (Real.log (x n)))=x := funext (fun n => Real.exp_log (hx n))
  simpa only [Function.comp_def,hfun,Real.exp_log hs] using hlim

#print axioms scalarMap_uniform_bounds
#print axioms scalar_converges_of_eventually_one_sided
end
end BDRS.TwoRow.OneSided
