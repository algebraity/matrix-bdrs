import ColumnEquations

namespace BDRS.TwoRow
open scoped BigOperators
noncomputable section

/-- A parameterized positive-column comparison, independent of column count and row-mass ratio. -/
theorem opposite_response_strict {a b c d e f rho k : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (hrho : 0<rho) (hk : 0<k) (had : a<d) (hbe : b<e) (hfc : f<c)
    (hlead : a*e*c^2≤b*d*f^2) :
    response rho e f a k<response rho b c d k := by
  let A : ℝ := (1+k*b)/(1+k*c)^2
  let B : ℝ := (1+k*e)/(1+k*f)^2
  have hnb : 0<1+k*b := by nlinarith [mul_pos hk hb]
  have hne : 0<1+k*e := by nlinarith [mul_pos hk he]
  have hnc : 0<1+k*c := by nlinarith [mul_pos hk hc]
  have hnf : 0<1+k*f := by nlinarith [mul_pos hk hf]
  have hA : 0<A := div_pos hnb (sq_pos_of_pos hnc)
  have hB : 0<B := div_pos hne (sq_pos_of_pos hnf)
  have hAB : A<B := by
    apply (div_lt_div_iff₀ (sq_pos_of_pos hnc) (sq_pos_of_pos hnf)).2
    have hn : 1+k*b<1+k*e := by nlinarith [mul_pos hk (sub_pos.2 hbe)]
    have hdf : (1+k*f)^2<(1+k*c)^2 := by
      have h : 1+k*f<1+k*c := by nlinarith [mul_pos hk (sub_pos.2 hfc)]
      nlinarith
    have h1 := mul_lt_mul_of_pos_right hn (sq_pos_of_pos hnf)
    have h2 := mul_le_mul_of_nonneg_left hdf.le hne.le
    linarith
  have hE0 : response rho b c d k=A*(k*d-rho) := by dsimp [response,A]; ring
  have hE1 : response rho e f a k=B*(k*a-rho) := by dsimp [response,B]; ring
  rw [hE0,hE1]
  have hn : k*a-rho<k*d-rho := by nlinarith [mul_pos hk (sub_pos.2 had)]
  by_cases hkd : k*d≤rho
  · have h0 : k*d-rho≤0 := by linarith
    have h1 := mul_le_mul_of_nonpos_right hAB.le h0
    have h2 := mul_lt_mul_of_pos_left hn hB
    linarith
  · by_cases hka : k*a≤rho
    · have h0 : 0<A*(k*d-rho) := mul_pos hA (by linarith)
      have h1 : B*(k*a-rho)≤0 := mul_nonpos_of_nonneg_of_nonpos hB.le (by linarith)
      linarith
    · have hka' : 0<k*a-rho := by linarith
      have hkd' : 0<k*d-rho := by linarith
      let U : ℝ := (1+k*b)/(1+k*e)
      let V : ℝ := (k*d-rho)/(k*a-rho)
      let W : ℝ := (1+k*f)/(1+k*c)
      have hU : 0<U := div_pos hnb hne
      have hV : 0<V := div_pos hkd' hka'
      have hW : 0<W := div_pos hnf hnc
      have hUlo : b/e<U := by
        apply (div_lt_div_iff₀ he hne).2
        nlinarith
      have hVlo : d/a<V := by
        apply (div_lt_div_iff₀ ha hka').2
        nlinarith [mul_pos hrho (sub_pos.2 had)]
      have hWlo : f/c<W := by
        apply (div_lt_div_iff₀ hc hnc).2
        nlinarith
      have hUV : (b/e)*(d/a)<U*V := by
        calc
          (b/e)*(d/a)≤(b/e)*V := mul_le_mul_of_nonneg_left hVlo.le (div_pos hb he).le
          _ < U*V := mul_lt_mul_of_pos_right hUlo hV
      have hWsq : (f/c)^2<W^2 := by
        have hfl := div_pos hf hc
        nlinarith
      have hprod : (b/e)*(d/a)*(f/c)^2<U*V*W^2 := by
        calc
          (b/e)*(d/a)*(f/c)^2<U*V*(f/c)^2 := mul_lt_mul_of_pos_right hUV (sq_pos_of_pos (div_pos hf hc))
          _ ≤ U*V*W^2 := mul_le_mul_of_nonneg_left hWsq.le (mul_pos hU hV).le
      have hlow : 1≤(b/e)*(d/a)*(f/c)^2 := by
        have hid : (b/e)*(d/a)*(f/c)^2=b*d*f^2/(a*e*c^2) := by
          field_simp [ne_of_gt ha,ne_of_gt he,ne_of_gt hc]
          <;> ring
        rw [hid]
        apply (le_div_iff₀ (mul_pos (mul_pos ha he) (sq_pos_of_pos hc))).2
        nlinarith
      have hratio : (A*(k*d-rho))/(B*(k*a-rho))=U*V*W^2 := by
        dsimp [A,B,U,V,W]
        field_simp [ne_of_gt hne,ne_of_gt hnf,ne_of_gt hnc,ne_of_gt hka']
        <;> ring
      have hquot : 1<(A*(k*d-rho))/(B*(k*a-rho)) := by rw [hratio]; linarith
      have h := (lt_div_iff₀ (mul_pos hB hka')).1 hquot
      simpa only [one_mul] using h

/-- Two opposite scalar updates force this strict product inequality in the stated ordered region. -/
theorem opposite_updates_force_product_asymmetry {J : Type*} [Fintype J] [Nonempty J]
    {k mass : J → ℝ} {a b c d e f rho : ℝ}
    (hk : ∀ j, 0<k j) (hmass : ∀ j, 0<mass j)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (hrho : 0<rho) (had : a<d) (hbe : b<e) (hfc : f<c)
    (hF2 : scalarMap k mass rho c b=d) (hF5 : scalarMap k mass rho f e=a) :
    b*d*f^2<a*e*c^2 := by
  by_contra h
  have hlead : a*e*c^2≤b*d*f^2 := le_of_not_gt h
  have h2 := (scalarMap_eq_iff_column_equation hk hmass hc hb).1 hF2
  have h5 := (scalarMap_eq_iff_column_equation hk hmass hf he).1 hF5
  have hpos : 0<∑ j, mass j*(response rho b c d (k j)-response rho e f a (k j)) := by
    apply Finset.sum_pos _ Finset.univ_nonempty
    intro j _
    exact mul_pos (hmass j) (sub_pos.2 (opposite_response_strict ha hb hc hd he hf hrho (hk j) had hbe hfc hlead))
  simp only [mul_sub,Finset.sum_sub_distrib,h2,h5,sub_self] at hpos
  exact (lt_irrefl (0:ℝ)) hpos

#print axioms opposite_response_strict
#print axioms opposite_updates_force_product_asymmetry
end
end BDRS.TwoRow
