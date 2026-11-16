import Cycle

namespace BDRS.CyclicQuartic
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem fourth_power_sos (x0 x1 x2 x3 : ℝ) :
    (x0+x1+x2+x3)^4-256*x0*x1*x2*x3=
      ((x0+x2)-(x1+x3))^2*((x0+x1+x2+x3)^2+4*(x0+x2)*(x1+x3))+
      16*(x1+x3)^2*(x0-x2)^2+64*x0*x2*(x1-x3)^2 := by ring

/-- Elementary four-term arithmetic-geometric inequality with a supplied
exact product. The proof uses only the displayed SOS and fourth-power factors. -/
theorem four_term_sum {x0 x1 x2 x3 m : ℝ}
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (hm : 0 ≤ m)
    (hprod : x0*x1*x2*x3=m^4) : 4*m ≤ x0+x1+x2+x3 := by
  let S := x0+x1+x2+x3
  have hS : 0 ≤ S := by dsimp [S]; positivity
  have hn : 0 ≤ ((x0+x2)-(x1+x3))^2*((x0+x1+x2+x3)^2+4*(x0+x2)*(x1+x3))+
      16*(x1+x3)^2*(x0-x2)^2+64*x0*x2*(x1-x3)^2 := by positivity
  rw [←fourth_power_sos] at hn
  have hp : (4*m)^4 ≤ S^4 := by dsimp [S]; nlinarith only [hn,hprod]
  by_contra hh
  have hlt : S < 4*m := lt_of_not_ge hh
  have hmpos : 0 < m := by linarith
  have hfactor : 0 < (4*m-S)*(4*m+S)*((4*m)^2+S^2) := by
    have hdiff : 0 < 4*m-S := sub_pos.mpr hlt
    positivity
  have hid : (4*m)^4-S^4=(4*m-S)*(4*m+S)*((4*m)^2+S^2) := by ring
  linarith

#print axioms four_term_sum
end
end BDRS.CyclicQuartic
