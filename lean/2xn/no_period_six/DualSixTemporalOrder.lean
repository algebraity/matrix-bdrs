import Mathlib.Tactic

namespace BDRS.DualSixTemporalOrder
noncomputable section
set_option maxHeartbeats 0

structure Data (F : ℝ → ℝ → ℝ) : Prop where
  positive : ∀ x y,0<x → 0<y → 0<F x y
  previous : ∀ x u v,0<x → 0<u → u≤v → F x v≤F x u
  product : ∀ x u v,0<x → 0<u → u<v → u*F x u<v*F x v
  current : ∀ y u v,0<y → 0<u → u≤v → F u y≤F v y
  fixed : F 1 1=1
  below : ∀ x,0<x → x<1 → x<F x x ∧ F x x<1
  above : ∀ x,1<x → 1<F x x ∧ F x x<x
  diagonal : ∀ x y,0<x → 0<y → x≤y → F x x≤F y y

structure Cycle (F : ℝ → ℝ → ℝ) (a b c d e f : ℝ) : Prop where
  pa : 0<a
  pb : 0<b
  pc : 0<c
  pd : 0<d
  pe : 0<e
  pf : 0<f
  s0 : F a f=b
  s1 : F b a=c
  s2 : F c b=d
  s3 : F d c=e
  s4 : F e d=f
  s5 : F f e=a

namespace Cycle
theorem rotate {F : ℝ → ℝ → ℝ} {a b c d e f : ℝ} (h : Cycle F a b c d e f) :
    Cycle F b c d e f a :=
  ⟨h.pb,h.pc,h.pd,h.pe,h.pf,h.pa,h.s1,h.s2,h.s3,h.s4,h.s5,h.s0⟩

theorem inverse {F G : ℝ → ℝ → ℝ}
    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y)
    {a b c d e f : ℝ} (h : Cycle F a b c d e f) :
    Cycle G (1/a) (1/b) (1/c) (1/d) (1/e) (1/f) := by
  refine ⟨one_div_pos.mpr h.pa,one_div_pos.mpr h.pb,one_div_pos.mpr h.pc,
    one_div_pos.mpr h.pd,one_div_pos.mpr h.pe,one_div_pos.mpr h.pf,?_,?_,?_,?_,?_,?_⟩
  · rw [hdual a f h.pa h.pf,h.s0]
  · rw [hdual b a h.pb h.pa,h.s1]
  · rw [hdual c b h.pc h.pb,h.s2]
  · rw [hdual d c h.pd h.pc,h.s3]
  · rw [hdual e d h.pe h.pd,h.s4]
  · rw [hdual f e h.pf h.pe,h.s5]
end Cycle

variable {F G : ℝ → ℝ → ℝ}

lemma product_le (D : Data F) {x u v : ℝ} (hx : 0<x) (hu : 0<u) (huv : u≤v) :
    u*F x u≤v*F x v := by
  rcases huv.eq_or_lt with h | h
  · subst v
    exact le_rfl
  · exact (D.product x u v hx hu h).le

lemma diagonal_below (D : Data F) {x : ℝ} (hx : 0<x) (hx1 : x≤1) :
    x≤F x x ∧ F x x≤1 := by
  rcases hx1.eq_or_lt with h | h
  · rw [h,D.fixed]
    exact ⟨le_rfl,le_rfl⟩
  · exact ⟨(D.below x hx h).1.le,(D.below x hx h).2.le⟩

lemma diagonal_above (D : Data F) {x : ℝ} (hx1 : 1≤x) :
    1≤F x x ∧ F x x≤x := by
  rcases hx1.eq_or_lt with h | h
  · rw [← h,D.fixed]
    exact ⟨le_rfl,le_rfl⟩
  · exact ⟨(D.above x h).1.le,(D.above x h).2.le⟩

lemma maximum_above_one (D : Data F) {a b c d e f : ℝ} (C : Cycle F a b c d e f)
    (hmb : b≤a) (hmc : c≤a) (hmd : d≤a) (hme : e≤a) (hmf : f≤a)
    (hsmall : a<1 ∨ b<1 ∨ c<1 ∨ d<1 ∨ e<1 ∨ f<1) : 1<a := by
  by_contra hnot
  have ha1 : a≤1 := le_of_not_gt hnot
  have ht : F a a≤b := by
    simpa only [C.s0] using D.previous a f a C.pa C.pf hmf
  rcases ha1.eq_or_lt with ha1 | ha1
  · have hb1 : b=1 := by rw [ha1,D.fixed] at ht; linarith
    have hc1 : c=1 := by rw [← C.s1,hb1,ha1,D.fixed]
    have hd1 : d=1 := by rw [← C.s2,hc1,hb1,D.fixed]
    have he1 : e=1 := by rw [← C.s3,hd1,hc1,D.fixed]
    have hf1 : f=1 := by rw [← C.s4,he1,hd1,D.fixed]
    simp only [ha1,hb1,hc1,hd1,he1,hf1,lt_self_iff_false,or_self] at hsmall
  · have hh := (D.below a C.pa ha1).1
    linarith

lemma pair_products_le {a b c d U V : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (hU : 0<U) (hV : 0<V)
    (h1 : a*c≤b*U) (h2 : b*d≤c*V) : a*d≤U*V := by
  have hh := mul_le_mul h1 h2 (mul_pos hb hd).le (mul_pos hb hU).le
  have hf : (b*c)*(a*d)≤(b*c)*(U*V) := by convert hh using 1 <;> ring
  exact (mul_le_mul_iff_right₀ (mul_pos hb hc)).mp hf

lemma pair_products_lt {a b c d U V : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (hU : 0<U) (hV : 0<V)
    (h1 : a*c≤b*U) (h2 : b*d<c*V) : a*d<U*V := by
  have hh : (a*c)*(b*d)<(b*U)*(c*V) :=
    (mul_lt_mul_of_pos_left h2 (mul_pos ha hc)).trans_le
      (mul_le_mul_of_nonneg_right h1 (mul_pos hc hV).le)
  have hf : (b*c)*(a*d)<(b*c)*(U*V) := by convert hh using 1 <;> ring
  exact (mul_lt_mul_iff_right₀ (mul_pos hb hc)).mp hf

/-- A maximum four steps after a minimum is impossible. -/
theorem no_maximum_four (D : Data F) {a b c d e f : ℝ} (C : Cycle F a b c d e f)
    (ha1 : a<1) (hmab : a≤b) (hmac : a≤c) (hmad : a≤d) (hmae : a≤e) (hmaf : a≤f)
    (hmea : a≤e) (hmeb : b≤e) (hmec : c≤e) (hmed : d≤e) (hmef : f≤e) : False := by
  have he1 : 1<e := maximum_above_one D C.rotate.rotate.rotate.rotate
    hmef hmea hmeb hmec hmed (by aesop)
  have hb1 : b<1 := by
    have hh := D.previous a a f C.pa C.pa hmaf
    rw [C.s0] at hh
    exact hh.trans_lt (D.below a C.pa ha1).2
  have hf1 : 1<f := by
    have hh := D.previous e d e C.pe C.pd hmed
    rw [C.s4] at hh
    exact (D.above e he1).1.trans_le hh
  have hfe : f<e := by
    apply lt_of_le_of_ne hmef
    intro heq
    have hh : F e e=a := by simpa only [heq] using C.s5
    have ht := (D.above e he1).1
    rw [hh] at ht
    linarith
  have hbc : b<c := by
    have hh := D.previous b a b C.pb C.pa hmab
    rw [C.s1] at hh
    exact (D.below b C.pb hb1).1.trans_le hh
  have hcd : c≤d := by
    by_contra hnot
    have hdc : d<c := lt_of_not_ge hnot
    have hh := D.previous d d c C.pd C.pd hdc.le
    rw [C.s3] at hh
    rcases lt_trichotomy d 1 with hd1 | hd1 | hd1
    · have ht := (D.below d C.pd hd1).2
      linarith
    · rw [hd1,D.fixed] at hh
      linarith
    · have ht := (D.above d hd1).2
      linarith
  have hA : a*c≤b*F b b := by
    simpa only [C.s1] using product_le D C.pb C.pa hmab
  have hB : b*d≤c*F c c := by
    simpa only [C.s2] using product_le D C.pc C.pb hbc.le
  have hC : c*e≤d*F d d := by
    simpa only [C.s3] using product_le D C.pd C.pc hcd
  have hTpos : ∀ x,0<x → 0<F x x := fun x hx => D.positive x x hx hx
  have had := pair_products_le C.pa C.pb C.pc C.pd (hTpos b C.pb) (hTpos c C.pc) hA hB
  have hmul := mul_le_mul had hC (mul_pos C.pc C.pe).le
    (mul_pos (hTpos b C.pb) (hTpos c C.pc)).le
  have hfactor : d*(a*c*e)≤d*(F b b*F c c*F d d) := by convert hmul using 1 <;> ring
  have hace := (mul_le_mul_iff_right₀ C.pd).mp hfactor
  have hE : f*F f f<e*a := by
    simpa only [C.s5] using D.product f f e C.pf C.pf hfe
  have hstrict : c*f*F f f<F b b*F c c*F d d := by
    have hh := mul_lt_mul_of_pos_left hE C.pc
    have hx : c*f*F f f<a*c*e := by convert hh using 1 <;> ring
    exact hx.trans_le hace
  have hTd : F d d≤f := by
    have h1 := D.diagonal d e C.pd C.pe hmed
    have h2 := D.previous e d e C.pe C.pd hmed
    rw [C.s4] at h2
    exact h1.trans h2
  have hTf : 1<F f f := (D.above f hf1).1
  have hBC : F b b*F c c≤c*F f f := by
    by_cases hc1 : c≤1
    · have h1 : F b b≤c := by
        have hh := D.previous b a b C.pb C.pa hmab
        rwa [C.s1] at hh
      have h2 : F c c≤F f f := (diagonal_below D C.pc hc1).2.trans hTf.le
      exact mul_le_mul h1 h2 (hTpos c C.pc).le C.pc.le
    · have hc1' : 1≤c := le_of_lt (lt_of_not_ge hc1)
      have h1 : F b b≤F f f := (D.below b C.pb hb1).2.le.trans hTf.le
      have h2 : F c c≤c := (diagonal_above D hc1').2
      have hh := mul_le_mul h1 h2 (hTpos c C.pc).le (hTpos f C.pf).le
      simpa only [mul_comm] using hh
  have hbound := mul_le_mul hBC hTd (hTpos d C.pd).le (mul_pos C.pc (hTpos f C.pf)).le
  have hfinal : F b b*F c c*F d d≤c*f*F f f := by convert hbound using 1 <;> ring
  linarith

/-- With opposite extrema, the predecessor of the minimum is strictly smaller than its successor. -/
theorem opposite_predecessor_lt (D : Data F) {a b c d e f : ℝ} (C : Cycle F a b c d e f)
    (ha1 : a<1) (hmab : a≤b) (hmac : a≤c) (hmad : a≤d) (hmae : a≤e) (hmaf : a≤f)
    (hmda : a≤d) (hmdb : b≤d) (hmdc : c≤d) (hmde : e≤d) (hmdf : f≤d) : f<b := by
  have hd1 : 1<d := maximum_above_one D C.rotate.rotate.rotate
    hmde hmdf hmda hmdb hmdc (by aesop)
  have hb1 : b<1 := by
    have hh := D.previous a a f C.pa C.pa hmaf
    rw [C.s0] at hh
    exact hh.trans_lt (D.below a C.pa ha1).2
  have he1 : 1<e := by
    have hh := D.previous d c d C.pd C.pc hmdc
    rw [C.s3] at hh
    exact (D.above d hd1).1.trans_le hh
  have hbc : b<c := by
    have hh := D.previous b a b C.pb C.pa hmab
    rw [C.s1] at hh
    exact (D.below b C.pb hb1).1.trans_le hh
  have hfe : f<e := by
    have hh := D.previous e e d C.pe C.pe hmde
    rw [C.s4] at hh
    exact hh.trans_lt (D.above e he1).2
  have hTpos : ∀ x,0<x → 0<F x x := fun x hx => D.positive x x hx hx
  have hA : a*c≤b*F b b := by
    simpa only [C.s1] using product_le D C.pb C.pa hmab
  have hB : b*d<c*F c c := by
    simpa only [C.s2] using D.product c b c C.pc C.pb hbc
  have hleft := pair_products_lt C.pa C.pb C.pc C.pd (hTpos b C.pb) (hTpos c C.pc) hA hB
  have hD : e*F e e≤d*f := by
    simpa only [C.s4] using product_le D C.pe C.pe hmde
  have hE : f*F f f<e*a := by
    simpa only [C.s5] using D.product f f e C.pf C.pf hfe
  have hright : F e e*F f f<a*d := by
    have hmul : (e*F e e)*(f*F f f)<(d*f)*(e*a) :=
      (mul_lt_mul_of_pos_left hE (mul_pos C.pe (hTpos e C.pe))).trans_le
        (mul_le_mul_of_nonneg_right hD (mul_pos C.pe C.pa).le)
    have hfactor : (e*f)*(F e e*F f f)<(e*f)*(a*d) := by convert hmul using 1 <;> ring
    exact (mul_lt_mul_iff_right₀ (mul_pos C.pe C.pf)).mp hfactor
  have hTs : F e e*F f f<F b b*F c c := hright.trans hleft
  by_contra hnot
  have hbf : b≤f := le_of_not_gt hnot
  have hca : c≤F f a := by
    simpa only [C.s1] using D.current a b f C.pa C.pb hbf
  have hae : a<e := ha1.trans he1
  have hprod := D.product f a e C.pf C.pa hae
  rw [C.s5] at hprod
  have hFa : F f a<e := by
    have hh : a*F f a<a*e := by simpa only [mul_comm] using hprod
    exact (mul_lt_mul_iff_right₀ C.pa).mp hh
  have hce : c<e := hca.trans_lt hFa
  have h1 := D.diagonal b f C.pb C.pf hbf
  have h2 := D.diagonal c e C.pc C.pe hce.le
  have hh := mul_le_mul h1 h2 (hTpos c C.pc).le (hTpos f C.pf).le
  have hback : F b b*F c c≤F e e*F f f := by simpa only [mul_comm] using hh
  linarith

lemma inverse_le {x y : ℝ} (hx : 0<x) (hy : 0<y) (hxy : x≤y) : 1/y≤1/x :=
  (div_le_div_iff₀ hy hx).mpr (by simpa only [one_mul] using hxy)

theorem opposite_order (D : Data F) (Ddual : Data G)
    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y) {a b c d e f : ℝ} (C : Cycle F a b c d e f)
    (ha1 : a<1) (hmab : a≤b) (hmac : a≤c) (hmad : a≤d) (hmae : a≤e) (hmaf : a≤f)
    (hmda : a≤d) (hmdb : b≤d) (hmdc : c≤d) (hmde : e≤d) (hmdf : f≤d) :
    f<b ∧ b<1 ∧ 1<e ∧ e<c := by
  have hd1 : 1<d := maximum_above_one D C.rotate.rotate.rotate
    hmde hmdf hmda hmdb hmdc (by aesop)
  have hb1 : b<1 := by
    have hh := D.previous a a f C.pa C.pa hmaf
    rw [C.s0] at hh
    exact hh.trans_lt (D.below a C.pa ha1).2
  have he1 : 1<e := by
    have hh := D.previous d c d C.pd C.pc hmdc
    rw [C.s3] at hh
    exact (D.above d hd1).1.trans_le hh
  have hfb := opposite_predecessor_lt D C ha1 hmab hmac hmad hmae hmaf hmda hmdb hmdc hmde hmdf
  have hinv := opposite_predecessor_lt Ddual (C.inverse hdual).rotate.rotate.rotate
    ((div_lt_one C.pd).mpr hd1)
    (inverse_le C.pe C.pd hmde) (inverse_le C.pf C.pd hmdf)
    (inverse_le C.pa C.pd hmda) (inverse_le C.pb C.pd hmdb) (inverse_le C.pc C.pd hmdc)
    (inverse_le C.pa C.pd hmda) (inverse_le C.pa C.pe hmae)
    (inverse_le C.pa C.pf hmaf) (inverse_le C.pa C.pb hmab) (inverse_le C.pa C.pc hmac)
  have hec : e<c := by
    have hh := (div_lt_div_iff₀ C.pc C.pe).mp hinv
    simpa only [one_mul] using hh
  exact ⟨hfb,hb1,he1,hec⟩

def OrderedImpossible (F : ℝ → ℝ → ℝ) : Prop :=
  ∀ a b c d e f,Cycle F a b c d e f → a≤f → f<b → b<1 → 1<e → e<c → c≤d → False

theorem minimum_cycle_constant (D : Data F) (Ddual : Data G)
    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y) (hno : OrderedImpossible F)
    {a b c d e f : ℝ} (C : Cycle F a b c d e f)
    (hmab : a≤b) (hmac : a≤c) (hmad : a≤d) (hmae : a≤e) (hmaf : a≤f) :
    a=b ∧ a=c ∧ a=d ∧ a=e ∧ a=f := by
  by_cases ha1 : a=1
  · have hb1 : b=1 := by
      have hh := D.previous a a f C.pa C.pa hmaf
      rw [C.s0,ha1,D.fixed] at hh
      linarith
    have hc1 : c=1 := by rw [← C.s1,hb1,ha1,D.fixed]
    have hd1 : d=1 := by rw [← C.s2,hc1,hb1,D.fixed]
    have he1 : e=1 := by rw [← C.s3,hd1,hc1,D.fixed]
    have hf1 : f=1 := by rw [← C.s4,he1,hd1,D.fixed]
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩
  have halt : a<1 := by
    by_contra hnot
    have hgt : 1<a := lt_of_le_of_ne (le_of_not_gt hnot) (Ne.symm ha1)
    have hh := D.previous a a f C.pa C.pa hmaf
    rw [C.s0] at hh
    have ht := (D.above a hgt).2
    linarith
  let v : Fin 6 → ℝ := ![a,b,c,d,e,f]
  obtain ⟨i,_,hmax⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  have h0 := hmax 0 (Finset.mem_univ _)
  have h1 := hmax 1 (Finset.mem_univ _)
  have h2 := hmax 2 (Finset.mem_univ _)
  have h3 := hmax 3 (Finset.mem_univ _)
  have h4 := hmax 4 (Finset.mem_univ _)
  have h5 := hmax 5 (Finset.mem_univ _)
  fin_cases i
  all_goals norm_num [v] at h0 h1 h2 h3 h4 h5
  · exact ⟨le_antisymm hmab h1,le_antisymm hmac h2,le_antisymm hmad h3,
      le_antisymm hmae h4,le_antisymm hmaf h5⟩
  · have hbgt := maximum_above_one D C.rotate h2 h3 h4 h5 h0 (by aesop)
    have hh := D.previous a a f C.pa C.pa hmaf
    rw [C.s0] at hh
    have ht := (D.below a C.pa halt).2
    exact False.elim (by linarith)
  · have hcgt := maximum_above_one D C.rotate.rotate h3 h4 h5 h0 h1 (by aesop)
    exact False.elim (no_maximum_four Ddual (C.inverse hdual).rotate.rotate
      ((div_lt_one C.pc).mpr hcgt)
      (inverse_le C.pd C.pc h3) (inverse_le C.pe C.pc h4) (inverse_le C.pf C.pc h5)
      (inverse_le C.pa C.pc hmac) (inverse_le C.pb C.pc h1)
      (inverse_le C.pa C.pc hmac) (inverse_le C.pa C.pd hmad)
      (inverse_le C.pa C.pe hmae) (inverse_le C.pa C.pf hmaf) (inverse_le C.pa C.pb hmab))
  · obtain ⟨hfb,hb1,he1,hec⟩ := opposite_order D Ddual hdual C halt hmab hmac hmad hmae hmaf h0 h1 h2 h4 h5
    exact False.elim (hno a b c d e f C hmaf hfb hb1 he1 hec h2)
  · exact False.elim (no_maximum_four D C halt hmab hmac hmad hmae hmaf h0 h1 h2 h3 h5)
  · have hfgt := maximum_above_one D C.rotate.rotate.rotate.rotate.rotate h0 h1 h2 h3 h4 (by aesop)
    have hh := D.previous f e f C.pf C.pe h4
    rw [C.s5] at hh
    have ht := (D.above f hfgt).1
    exact False.elim (by linarith)

/-- The finite minimum/maximum reduction includes every positive six-word and repeated values. -/
theorem six_cycle_constant (D : Data F) (Ddual : Data G)
    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y) (hno : OrderedImpossible F)
    {a b c d e f : ℝ} (C : Cycle F a b c d e f) :
    a=b ∧ a=c ∧ a=d ∧ a=e ∧ a=f := by
  let v : Fin 6 → ℝ := ![a,b,c,d,e,f]
  obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  have h0 := hmin 0 (Finset.mem_univ _)
  have h1 := hmin 1 (Finset.mem_univ _)
  have h2 := hmin 2 (Finset.mem_univ _)
  have h3 := hmin 3 (Finset.mem_univ _)
  have h4 := hmin 4 (Finset.mem_univ _)
  have h5 := hmin 5 (Finset.mem_univ _)
  fin_cases i
  all_goals norm_num [v] at h0 h1 h2 h3 h4 h5
  · exact minimum_cycle_constant D Ddual hdual hno C h1 h2 h3 h4 h5
  · obtain ⟨h01,h02,h03,h04,h05⟩ := minimum_cycle_constant D Ddual hdual hno C.rotate h2 h3 h4 h5 h0
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩
  · obtain ⟨h01,h02,h03,h04,h05⟩ := minimum_cycle_constant D Ddual hdual hno C.rotate.rotate h3 h4 h5 h0 h1
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩
  · obtain ⟨h01,h02,h03,h04,h05⟩ := minimum_cycle_constant D Ddual hdual hno C.rotate.rotate.rotate h4 h5 h0 h1 h2
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩
  · obtain ⟨h01,h02,h03,h04,h05⟩ := minimum_cycle_constant D Ddual hdual hno C.rotate.rotate.rotate.rotate h5 h0 h1 h2 h3
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩
  · obtain ⟨h01,h02,h03,h04,h05⟩ := minimum_cycle_constant D Ddual hdual hno C.rotate.rotate.rotate.rotate.rotate h0 h1 h2 h3 h4
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

#print axioms no_maximum_four
#print axioms opposite_predecessor_lt
#print axioms six_cycle_constant
end
end BDRS.DualSixTemporalOrder
