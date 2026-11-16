import TwoRowProperties

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

lemma log_scalarMap_diagonal {k c : J → ℝ} {rho x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho) (hx : 0 < x) :
    Real.log (scalarMap k c rho x x) = BDRS.TwoColumn.sigma c (fun j => 1/k j) rho (Real.log x) := by
  have h1 : BDRS.TwoColumn.H1 c (fun j => 1/k j) x = denominator k c x x := by
    unfold BDRS.TwoColumn.H1 denominator
    apply Finset.sum_congr rfl
    intro j _
    have hden : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    field_simp [ne_of_gt (hk j),hden]
    <;> ring_nf
    <;> field_simp [hden]
    <;> ring
  have h2 : BDRS.TwoColumn.H2 c (fun j => 1/k j) x = numerator k c x x := by
    unfold BDRS.TwoColumn.H2 numerator
    apply Finset.sum_congr rfl
    intro j _
    have hden : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    field_simp [ne_of_gt (hk j),hden]
    <;> ring_nf
    <;> field_simp [hden]
    <;> ring
  unfold BDRS.TwoColumn.sigma scalarMap
  rw [Real.exp_log hx,h1,h2,
    Real.log_div (ne_of_gt (mul_pos hrho (numerator_pos hk hc hx hx)))
      (ne_of_gt (denominator_pos hk hc hx hx)),
    Real.log_mul (ne_of_gt hrho) (ne_of_gt (numerator_pos hk hc hx hx))]

/-- The diagonal is the ordinary transposed two-column map, with a nonovershooting unique fixed point.
The slightly relaxed slope bound also covers the constant-ratio case without a case split. -/
theorem scalarMap_diagonal_squeeze {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho) :
    ∃ s : ℝ, 0 < s ∧ scalarMap k c rho s s = s ∧
      (∀ x, 0 < x → x < s → x < scalarMap k c rho x x ∧ scalarMap k c rho x x ≤ s) ∧
      (∀ x, s < x → s ≤ scalarMap k c rho x x ∧ scalarMap k c rho x x < x) := by
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j, 0 < u j := fun j => one_div_pos.2 (hk j)
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ u Finset.univ_nonempty
  obtain ⟨j,_,hmax⟩ := Finset.exists_max_image Finset.univ u Finset.univ_nonempty
  have hlo : ∀ l, u i≤u l := fun l => hmin l (Finset.mem_univ _)
  have hhi : ∀ l, u l≤u j := fun l => hmax l (Finset.mem_univ _)
  have hmM : u i≤u j := hlo j
  let sig := BDRS.TwoColumn.sigma c u rho
  let kap : ℝ := 1-(u i/u j)/2
  have hratio : 0 < u i/u j := div_pos (hu i) (hu j)
  have hratiob : u i/u j≤1 := (div_le_one (hu j)).2 hmM
  have hkap0 : 0<kap := by dsimp [kap]; linarith
  have hkap1 : kap<1 := by dsimp [kap]; linarith
  have hderiv : ∀ t, HasDerivAt sig (BDRS.TwoColumn.slope c u (Real.exp t)) t :=
    fun _ => BDRS.TwoColumn.sigma_derivative hc hu
  have hnonneg : ∀ t, 0 ≤ BDRS.TwoColumn.slope c u (Real.exp t) := by
    intro t
    have he := Real.exp_pos t
    have hv := BDRS.TwoColumn.variance_nonneg (a:=fun l => 1/(Real.exp t+u l)) hc
    have hnum : 0 ≤ BDRS.TwoColumn.mass c*BDRS.TwoColumn.A2 c u (Real.exp t)-
        (BDRS.TwoColumn.H1 c u (Real.exp t))^2 := by
      simpa [BDRS.TwoColumn.A2,BDRS.TwoColumn.H1,div_pow,one_pow,mul_div_assoc,div_eq_mul_inv] using hv
    exact div_nonneg (mul_nonneg he.le hnum)
      (mul_pos (BDRS.TwoColumn.H1_pos hc hu he) (BDRS.TwoColumn.H2_pos hc hu he)).le
  have hmono : Monotone sig := monotone_of_hasDerivAt_nonneg hderiv hnonneg
  have hdiff : Differentiable ℝ sig := fun t => (hderiv t).differentiableAt
  have hslope : ∀ a b, a≤b → sig b-sig a≤kap*(b-a) := by
    apply fun a b hab => image_sub_le_mul_sub_of_deriv_le hdiff (fun t => ?_) hab
    rw [(hderiv t).deriv]
    have h := BDRS.TwoColumn.slope_upper hc hu (Real.exp_pos t) (hu i) (hu j) hlo hhi
    dsimp [kap]
    linarith
  have hbounds : ∀ t, Real.log rho+Real.log (u i)≤sig t ∧ sig t≤Real.log rho+Real.log (u j) :=
    fun _ => BDRS.TwoColumn.sigma_bounds hc hu (hu i) hlo hhi
  obtain ⟨t,_,ht⟩ := exists_mem_Icc_isFixedPt_of_mapsTo hdiff.continuous.continuousOn
    ((hbounds 0).1.trans (hbounds 0).2) (fun a _ => hbounds a)
  have ht' : sig t=t := ht
  let s := Real.exp t
  have hs : 0<s := Real.exp_pos t
  have hlog : ∀ x, 0<x → Real.log (scalarMap k c rho x x)=sig (Real.log x) :=
    fun x hx => log_scalarMap_diagonal hk hc hrho hx
  have hlogs : Real.log s=t := Real.log_exp t
  have hfix : scalarMap k c rho s s=s := by
    apply Real.log_injOn_pos (scalarMap_pos hk hc hrho hs hs) hs
    rw [hlog s hs,hlogs,ht']
  refine ⟨s,hs,hfix,?_,?_⟩
  · intro x hx hxs
    have hlt : Real.log x<t := by simpa only [hlogs] using Real.log_lt_log hx hxs
    have hsl := hslope (Real.log x) t hlt.le
    rw [ht'] at hsl
    have hstrict : Real.log x<sig (Real.log x) := by
      have hpos := mul_pos (sub_pos.2 hkap1) (sub_pos.2 hlt)
      nlinarith
    have hm := hmono hlt.le
    rw [ht'] at hm
    constructor
    · apply (Real.log_lt_log_iff hx (scalarMap_pos hk hc hrho hx hx)).1
      rwa [hlog x hx]
    · apply (Real.log_le_log_iff (scalarMap_pos hk hc hrho hx hx) hs).1
      rwa [hlog x hx,hlogs]
  · intro x hsx
    have hx : 0<x := hs.trans hsx
    have hlt : t<Real.log x := by simpa only [hlogs] using Real.log_lt_log hs hsx
    have hsl := hslope t (Real.log x) hlt.le
    rw [ht'] at hsl
    have hstrict : sig (Real.log x)<Real.log x := by
      have hpos := mul_pos (sub_pos.2 hkap1) (sub_pos.2 hlt)
      nlinarith
    have hm := hmono hlt.le
    rw [ht'] at hm
    constructor
    · apply (Real.log_le_log_iff hs (scalarMap_pos hk hc hrho hx hx)).1
      rwa [hlog x hx,hlogs]
    · apply (Real.log_lt_log_iff (scalarMap_pos hk hc hrho hx hx) hx).1
      rwa [hlog x hx]

#print axioms scalarMap_diagonal_squeeze
end
end BDRS.TwoRow
