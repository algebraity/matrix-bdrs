import AffinePosterior

namespace BDRS.RationalRoot
noncomputable section

lemma factor_product_bounds {a b r : ℝ} (hr : 0≤r) (hr1 : r≤1)
    (ha : |a-1|≤r) (hb : |b-1|≤r) :
    (1-r)^2≤a*b ∧ a*b≤(1+r)^2 := by
  rcases abs_le.mp ha with ⟨hal,hau⟩
  rcases abs_le.mp hb with ⟨hbl,hbu⟩
  have ha0 : 0≤a := by linarith
  have hb0 : 0≤b := by linarith
  constructor
  · nlinarith [mul_le_mul (show 1-r≤a by linarith) (show 1-r≤b by linarith)
      (by linarith : 0≤1-r) ha0]
  · nlinarith [mul_le_mul (show a≤1+r by linarith) (show b≤1+r by linarith)
      hb0 (by linarith : 0≤1+r)]

/-- A relative box certificate for a strict positive 2×2 minor. -/
lemma strict_product_of_relative_gap {A B C D a b c d r : ℝ}
    (hA : 0≤A) (hB : 0≤B) (hC : 0≤C) (hD : 0≤D)
    (hr : 0≤r) (hr1 : r≤1)
    (ha : |a-1|≤r) (hb : |b-1|≤r) (hc : |c-1|≤r) (hd : |d-1|≤r)
    (hgap : A*B*(1+r)^2<C*D*(1-r)^2) : (A*a)*(B*b)<(C*c)*(D*d) := by
  have hab := (factor_product_bounds hr hr1 ha hb).2
  have hcd := (factor_product_bounds hr hr1 hc hd).1
  calc
    (A*a)*(B*b)=(A*B)*(a*b) := by ring
    _ ≤ (A*B)*(1+r)^2 := mul_le_mul_of_nonneg_left hab (mul_nonneg hA hB)
    _ < (C*D)*(1-r)^2 := hgap
    _ ≤ (C*D)*(c*d) := mul_le_mul_of_nonneg_left hcd (mul_nonneg hC hD)
    _ = (C*c)*(D*d) := by ring

#print axioms strict_product_of_relative_gap
end
end BDRS.RationalRoot
