import SymmetricOrderedSix
import SymmetricDiagonal
import SixTemporalOrder

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma physical_order_data {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    (hn : ∃ j,k j≠1) : BDRS.SixTemporalOrder.Data (scalarMap k c 1) := by
  obtain ⟨hbelow,habove⟩ := symmetric_strict_diagonal_squeeze hk hc hs hn
  refine {
    positive := fun _ _ hx hy => scalarMap_pos hk hc (by norm_num) hx hy
    previous := fun _ _ _ hx hu huv => scalarMap_previous_antitone hk hc (by norm_num) hx hu huv
    product := fun _ _ _ hx hu huv => scalarMap_previous_product_strict hk hc (by norm_num) hx hu huv
    current := fun _ _ _ hy hu huv => scalarMap_current_monotone hk hc (by norm_num) hy hu huv
    fixed := symmetric_fixed_one hk hc hs
    below := hbelow
    above := habove
    diagonal := fun _ _ hx hy hxy => scalarMap_diagonal_monotone hk hc (by norm_num) hx hy hxy
    reciprocal := ?_ }
  intro x y hx hy
  exact reciprocal_update hk hc hs hx hy (scalarMap_pos hk hc (by norm_num) hx hy) rfl

/-- Every positive physical six-word is constant for balanced reciprocal-symmetric finite data. -/
theorem scalar_six_cycle_constant {k mass : J → ℝ}
    (hk : ∀ j,0<k j) (hmass : ∀ j,0<mass j) (hs : SymmetricMeasure k mass)
    {a b c d e f : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (h0 : scalarMap k mass 1 a f=b) (h1 : scalarMap k mass 1 b a=c)
    (h2 : scalarMap k mass 1 c b=d) (h3 : scalarMap k mass 1 d c=e)
    (h4 : scalarMap k mass 1 e d=f) (h5 : scalarMap k mass 1 f e=a) :
    a=b ∧ a=c ∧ a=d ∧ a=e ∧ a=f := by
  classical
  by_cases hn : ∃ j,k j≠1
  · have D := physical_order_data hk hmass hs hn
    have hno : BDRS.SixTemporalOrder.OrderedImpossible (scalarMap k mass 1) := by
      intro a b c d e f C haf hfb hb1 he1 hec hcd
      exact no_ordered_six_profile hk hmass hs C.pa C.pb C.pc C.pd C.pe C.pf
        haf hfb hb1 he1 hec hcd C.s0 C.s1 C.s2 C.s3 C.s4 C.s5
    exact BDRS.SixTemporalOrder.six_cycle_constant D hno
      ⟨ha,hb,hc,hd,he,hf,h0,h1,h2,h3,h4,h5⟩
  · have hall : ∀ j,k j=1 := by
      intro j
      by_contra hj
      exact hn ⟨j,hj⟩
    have ha1 : a=1 := by rw [← h5]; exact scalarMap_all_one hall hmass hf he
    have hb1 : b=1 := by rw [← h0]; exact scalarMap_all_one hall hmass ha hf
    have hc1 : c=1 := by rw [← h1]; exact scalarMap_all_one hall hmass hb ha
    have hd1 : d=1 := by rw [← h2]; exact scalarMap_all_one hall hmass hc hb
    have he1 : e=1 := by rw [← h3]; exact scalarMap_all_one hall hmass hd hc
    have hf1 : f=1 := by rw [← h4]; exact scalarMap_all_one hall hmass he hd
    exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith⟩

theorem positive_six_word_constant {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    {x : Fin 6 → ℝ} (hx : ∀ t,0<x t)
    (hrec : ∀ t,scalarMap k c 1 (x t) (x (t-1))=x (t+1)) : ∀ t,x t=x 0 := by
  have h0 := hrec 0
  have h1 := hrec 1
  have h2 := hrec 2
  have h3 := hrec 3
  have h4 := hrec 4
  have h5 := hrec 5
  norm_num at h0 h1 h2 h3 h4 h5
  obtain ⟨h01,h02,h03,h04,h05⟩ := scalar_six_cycle_constant hk hc hs
    (hx 0) (hx 1) (hx 2) (hx 3) (hx 4) (hx 5) h0 h1 h2 h3 h4 h5
  intro t
  fin_cases t <;> first | rfl | exact h01.symm | exact h02.symm | exact h03.symm | exact h04.symm | exact h05.symm

#print axioms scalar_six_cycle_constant
#print axioms positive_six_word_constant
end
end BDRS.TwoRow.Reciprocal
