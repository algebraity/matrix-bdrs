import ReciprocalResponse

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- A literal upward crossing is smaller than the bare multiplicative extrapolation. -/
theorem upward_crossing_product {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    (hn : ∃ j,k j≠1) {x y z : ℝ}
    (hx : 0<x) (hy : 0<y) (hx1 : x<1) (hz1 : 1<z)
    (hF : scalarMap k c 1 x y=z) : y*z<x^2 := by
  have hb := scalarMap_square_below_one hk hc hs hn hx hx1
  have hxx : 0<x^2 := sq_pos_of_pos hx
  have hy2 : y<x^2 := by
    by_contra hnot
    have hm := scalarMap_previous_antitone hk hc (by norm_num : (0:ℝ)<1)
      hx hxx (le_of_not_gt hnot)
    rw [hF] at hm
    linarith
  let A := moment0 k c x
  let B := moment1 k c x
  let C := moment2 k c x
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  change 0<A at hA
  change 0<B at hB
  change 0<C at hC
  have hd0 : 0<B+x^2*C := by positivity
  have hd : 0<B+y*C := by positivity
  have hb' : (A+x^2*B)/(B+x^2*C)<1 := by
    simpa only [scalarMap_fraction,one_mul] using hb
  have hend : 0<(B+x^2*C)-(A+x^2*B) := by
    have hh := (div_lt_one hd0).mp hb'
    linarith
  have hsum : 0<(x^2-y)*(x^2*B)+y*(x^2*((B+x^2*C)-(A+x^2*B)))+
      x^2*B*y*(x^2-y) := by positivity
  have hid : (x^2-y)*(x^2*B)+y*(x^2*((B+x^2*C)-(A+x^2*B)))+
      x^2*B*y*(x^2-y)=x^2*(x^2*B+y*(x^2*C-A)-B*y^2) := by ring
  rw [hid] at hsum
  have hH : 0<x^2*B+y*(x^2*C-A)-B*y^2 :=
    (mul_pos_iff_of_pos_left hxx).mp hsum
  have hF' : (A+y*B)/(B+y*C)=z := by
    simpa only [scalarMap_fraction,one_mul] using hF
  have heq := (div_eq_iff (ne_of_gt hd)).mp hF'
  have hfactor : x^2*B+y*(x^2*C-A)-B*y^2=(x^2-y*z)*(B+y*C) := by
    calc
      _ =x^2*(B+y*C)-y*(A+y*B) := by ring
      _ =(x^2-y*z)*(B+y*C) := by rw [heq]; ring
  rw [hfactor] at hH
  have hh := (mul_pos_iff_of_pos_right hd).mp hH
  linarith

/-- The same-measure reciprocal identity gives the opposite strict crossing. -/
theorem downward_crossing_product {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    (hn : ∃ j,k j≠1) {x y z : ℝ}
    (hx1 : 1<x) (hy : 0<y) (hz : 0<z) (hz1 : z<1)
    (hF : scalarMap k c 1 x y=z) : x^2<y*z := by
  have hx : 0<x := by linarith
  have hx' : 0<1/x := one_div_pos.mpr hx
  have hy' : 0<1/y := one_div_pos.mpr hy
  have hx1' : 1/x<1 := (div_lt_one hx).mpr (by linarith)
  have hz1' : 1<1/z := (lt_div_iff₀ hz).mpr (by linarith)
  have hF' := reciprocal_update hk hc hs hx hy hz hF
  have hh := upward_crossing_product hk hc hs hn hx' hy' hx1' hz1' hF'
  have hquot : 1/(y*z)<1/(x^2) := by
    simpa only [one_div,inv_pow,mul_inv_rev,mul_comm] using hh
  have hcross := (div_lt_div_iff₀ (mul_pos hy hz) (sq_pos_of_pos hx)).mp hquot
  simpa only [one_mul] using hcross

#print axioms upward_crossing_product
#print axioms downward_crossing_product
end
end BDRS.TwoRow.Reciprocal
