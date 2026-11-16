import PhysicalSixData

namespace BDRS.TwoRow.NoSix
open BDRS.TwoRow
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Every positive physical six-word is constant, at arbitrary positive row ratio. -/
theorem scalar_six_cycle_constant {k mass : J → ℝ} {rho a b c d e f : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    (C : BDRS.DualSixTemporalOrder.Cycle (scalarMap k mass rho) a b c d e f) :
    a=b ∧ a=c ∧ a=d ∧ a=e ∧ a=f := by
  classical
  by_cases hne : ∃ i j,k i≠k j
  · obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hmass hrho
    let kn : J → ℝ := fun j => s*k j
    have hkn : ∀ j,0<kn j := fun j => mul_pos hs (hk j)
    have hn : ∃ i j,kn i≠kn j := by
      obtain ⟨i,j,hij⟩ := hne
      exact ⟨i,j,fun hh => hij (mul_left_cancel₀ (ne_of_gt hs) hh)⟩
    have hfix1 : scalarMap kn mass rho 1 1=1 := by
      have hh := scalarMap_scale_knots (rho:=rho) (x:=1) (y:=1) hk hmass hs (by norm_num) (by norm_num)
      simpa only [mul_one,hfix,div_self (ne_of_gt hs)] using hh
    have hmap : ∀ x y,0<x → 0<y →
        scalarMap kn mass rho (x/s) (y/s)=scalarMap k mass rho x y/s := by
      intro x y hx hy
      rw [scalarMap_scale_knots hk hmass hs (div_pos hx hs) (div_pos hy hs)]
      have hxs : s*(x/s)=x := by field_simp [ne_of_gt hs]
      have hys : s*(y/s)=y := by field_simp [ne_of_gt hs]
      rw [hxs,hys]
    have Cn : BDRS.DualSixTemporalOrder.Cycle (scalarMap kn mass rho)
        (a/s) (b/s) (c/s) (d/s) (e/s) (f/s) := by
      refine ⟨div_pos C.pa hs,div_pos C.pb hs,div_pos C.pc hs,div_pos C.pd hs,
        div_pos C.pe hs,div_pos C.pf hs,?_,?_,?_,?_,?_,?_⟩
      · rw [hmap a f C.pa C.pf,C.s0]
      · rw [hmap b a C.pb C.pa,C.s1]
      · rw [hmap c b C.pc C.pb,C.s2]
      · rw [hmap d c C.pd C.pc,C.s3]
      · rw [hmap e d C.pe C.pd,C.s4]
      · rw [hmap f e C.pf C.pe,C.s5]
    have hdual : ∀ x y,0<x → 0<y →
        scalarMap (fun j => 1/kn j) mass (1/rho) (1/x) (1/y)=1/scalarMap kn mass rho x y :=
      fun x y hx hy => scalarMap_reciprocal hkn hmass hrho hx hy
    have hkd : ∀ j,0<1/kn j := fun j => one_div_pos.2 (hkn j)
    have hnd : ∃ i j,1/kn i≠1/kn j := by
      obtain ⟨i,j,hij⟩ := hn
      exact ⟨i,j,fun hh => hij (by simpa only [one_div,inv_inj] using hh)⟩
    have hfixd : scalarMap (fun j => 1/kn j) mass (1/rho) 1 1=1 := by
      have hh := hdual 1 1 (by norm_num) (by norm_num)
      simpa only [one_div_one,hfix1] using hh
    have D := physical_data_at_one hkn hmass hrho hn hfix1
    have Ddual := physical_data_at_one hkd hmass (one_div_pos.2 hrho) hnd hfixd
    have hno : BDRS.DualSixTemporalOrder.OrderedImpossible (scalarMap kn mass rho) := by
      intro a b c d e f C haf hfb hb1 he1 hec hcd
      exact no_ordered_six hkn hmass hrho C haf hfb (hb1.trans he1) hec hcd
    obtain ⟨h01,h02,h03,h04,h05⟩ :=
      BDRS.DualSixTemporalOrder.six_cycle_constant D Ddual hdual hno Cn
    have hcancel : ∀ x y : ℝ,x/s=y/s → x=y := by
      intro x y hh
      have ht := congrArg (fun z : ℝ => z*s) hh
      rw [div_mul_cancel₀ x (ne_of_gt hs),div_mul_cancel₀ y (ne_of_gt hs)] at ht
      exact ht
    exact ⟨hcancel _ _ h01,hcancel _ _ h02,hcancel _ _ h03,hcancel _ _ h04,hcancel _ _ h05⟩
  · have hall : ∀ i j,k i=k j := by
      intro i j
      by_contra hij
      exact hne ⟨i,j,hij⟩
    let j0 : J := Classical.arbitrary J
    have ha : a=rho/k j0 := by rw [←C.s5]; exact scalarMap_constant hk hmass C.pf C.pe hall j0
    have hb : b=rho/k j0 := by rw [←C.s0]; exact scalarMap_constant hk hmass C.pa C.pf hall j0
    have hc : c=rho/k j0 := by rw [←C.s1]; exact scalarMap_constant hk hmass C.pb C.pa hall j0
    have hd : d=rho/k j0 := by rw [←C.s2]; exact scalarMap_constant hk hmass C.pc C.pb hall j0
    have he : e=rho/k j0 := by rw [←C.s3]; exact scalarMap_constant hk hmass C.pd C.pc hall j0
    have hf : f=rho/k j0 := by rw [←C.s4]; exact scalarMap_constant hk hmass C.pe C.pd hall j0
    exact ⟨ha.trans hb.symm,ha.trans hc.symm,ha.trans hd.symm,ha.trans he.symm,ha.trans hf.symm⟩

theorem positive_six_word_constant {k mass : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hrho : 0<rho)
    {x : Fin 6 → ℝ} (hx : ∀ t,0<x t)
    (hrec : ∀ t,scalarMap k mass rho (x t) (x (t-1))=x (t+1)) : ∀ t,x t=x 0 := by
  have h0 := hrec 0
  have h1 := hrec 1
  have h2 := hrec 2
  have h3 := hrec 3
  have h4 := hrec 4
  have h5 := hrec 5
  norm_num at h0 h1 h2 h3 h4 h5
  obtain ⟨h01,h02,h03,h04,h05⟩ := scalar_six_cycle_constant hk hmass hrho
    ⟨hx 0,hx 1,hx 2,hx 3,hx 4,hx 5,h0,h1,h2,h3,h4,h5⟩
  intro t
  fin_cases t <;> first | rfl | exact h01.symm | exact h02.symm | exact h03.symm | exact h04.symm | exact h05.symm

#print axioms scalar_six_cycle_constant
#print axioms positive_six_word_constant
end
end BDRS.TwoRow.NoSix
