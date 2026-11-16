import ProjectiveReduction

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

def matrix (k d : J → ℝ) (i : Fin 2) (j : J) : ℝ := if i=0 then d j*k j else d j
def profile (k d c : J → ℝ) (x : ℝ) (j : J) : ℝ := c j/(d j*(1+k j*x))
def numerator (k c : J → ℝ) (x y : ℝ) : ℝ := ∑ j, c j*(1+k j*y)/(1+k j*x)^2
def denominator (k c : J → ℝ) (x y : ℝ) : ℝ := ∑ j, c j*k j*(1+k j*y)/(1+k j*x)^2
def scalarMap (k c : J → ℝ) (rho x y : ℝ) : ℝ := rho*numerator k c x y/denominator k c x y
def rowRatio (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (z : J → ℝ) : ℝ :=
  (r 0/rowDen K z 0)/(r 1/rowDen K z 1)

lemma matrix_pos {k d : J → ℝ} (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) :
    ∀ i j, 0 < matrix k d i j := by
  intro i j
  fin_cases i <;> simp [matrix,hk,hd,mul_pos]

lemma profile_pos {k d c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j) (hx : 0 < x) :
    ∀ j, 0 < profile k d c x j := by
  intro j
  exact div_pos (hc j) (mul_pos (hd j) (by nlinarith [mul_pos (hk j) hx]))

lemma numerator_pos {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) (hy : 0 < y) :
    0 < numerator k c x y := by
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro j _
  apply div_pos (mul_pos (hc j) (by nlinarith [mul_pos (hk j) hy]))
  exact sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx])

lemma denominator_pos {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) (hy : 0 < y) :
    0 < denominator k c x y := by
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro j _
  apply div_pos (mul_pos (mul_pos (hc j) (hk j)) (by nlinarith [mul_pos (hk j) hy]))
  exact sq_pos_of_pos (by nlinarith [mul_pos (hk j) hx])

lemma scalarMap_pos {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j)
    (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    0 < scalarMap k c rho x y :=
  div_pos (mul_pos hrho (numerator_pos hk hc hx hy)) (denominator_pos hk hc hx hy)

lemma rowRatio_pos {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) :
    0 < rowRatio K r z :=
  div_pos (div_pos (hr 0) (rowDen_pos hK hz 0)) (div_pos (hr 1) (rowDen_pos hK hz 1))

lemma rowRatio_homogeneous {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {z : J → ℝ} {s : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (hs : s ≠ 0) :
    rowRatio K r (fun j => s*z j) = rowRatio K r z := by
  unfold rowRatio
  rw [rowDen_homogeneous,rowDen_homogeneous]
  field_simp [hs,ne_of_gt (hr 1),ne_of_gt (rowDen_pos hK hz 0),ne_of_gt (rowDen_pos hK hz 1)]

/-- Every actual two-row Sinkhorn output lies on the explicit one-dimensional profile curve. -/
lemma sinkhorn_profile {k d c : J → ℝ} {r : Fin 2 → ℝ} {z : J → ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (j : J) :
    sinkhorn (matrix k d) r c z j =
      (rowDen (matrix k d) z 1/r 1)*profile k d c (rowRatio (matrix k d) r z) j := by
  have hK := matrix_pos hk hd
  have hD0 := rowDen_pos hK hz 0
  have hD1 := rowDen_pos hK hz 1
  have hx := rowRatio_pos hK hr hz
  have hden : 1+k j*rowRatio (matrix k d) r z ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  have hcol : colDen (matrix k d) r z j = d j*k j*(r 0/rowDen (matrix k d) z 0)+
      d j*(r 1/rowDen (matrix k d) z 1) := by
    simp [colDen,matrix,Fin.sum_univ_succ]
  unfold sinkhorn profile
  rw [hcol]
  have hcolne : d j*k j*(r 0/rowDen (matrix k d) z 0)+
      d j*(r 1/rowDen (matrix k d) z 1) ≠ 0 := by
    rw [←hcol]
    exact ne_of_gt (colDen_pos hK hr hz j)
  unfold rowRatio at hden ⊢
  field_simp [hcolne,hden,ne_of_gt (hd j),ne_of_gt (hr 1),ne_of_gt hD0,ne_of_gt hD1]
  <;> ring

lemma profile_extrap {k d c : J → ℝ} {x y : ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j)
    (hx : 0 < x) (hy : 0 < y) (j : J) :
    (profile k d c x j)^2/profile k d c y j =
      c j*(1+k j*y)/(d j*(1+k j*x)^2) := by
  unfold profile
  have hdx : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  have hdy : 1+k j*y ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hy])
  field_simp [ne_of_gt (hd j),ne_of_gt (hc j),hdx,hdy]
  <;> ring

lemma profile_extrap_rowDen {k d c : J → ℝ} {x y : ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j)
    (hx : 0 < x) (hy : 0 < y) :
    rowDen (matrix k d) (fun j => (profile k d c x j)^2/profile k d c y j) 0 = denominator k c x y ∧
    rowDen (matrix k d) (fun j => (profile k d c x j)^2/profile k d c y j) 1 = numerator k c x y := by
  constructor <;> simp only [rowDen,numerator,denominator]
  all_goals
    apply Finset.sum_congr rfl
    intro j _
    rw [profile_extrap hk hd hc hx hy]
    simp [matrix]
    field_simp [ne_of_gt (hd j)]
    <;> ring

/-- The exact two-row scalar map is not the two-column extrapolated-log recurrence. -/
theorem rowRatio_profile_extrap {k d c : J → ℝ} {r : Fin 2 → ℝ} {x y : ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j)
    (hr : ∀ i, 0 < r i) (hx : 0 < x) (hy : 0 < y) :
    rowRatio (matrix k d) r (fun j => (profile k d c x j)^2/profile k d c y j) =
      scalarMap k c (r 0/r 1) x y := by
  unfold rowRatio
  rw [(profile_extrap_rowDen hk hd hc hx hy).1,(profile_extrap_rowDen hk hd hc hx hy).2]
  unfold scalarMap
  field_simp [ne_of_gt (hr 1),ne_of_gt (numerator_pos hk hc hx hy),
    ne_of_gt (denominator_pos hk hc hx hy)]

lemma positive_matrix_representation {K : Fin 2 → J → ℝ} (hK : ∀ i j, 0 < K i j) :
    K = matrix (fun j => K 0 j/K 1 j) (fun j => K 1 j) := by
  funext i j
  fin_cases i
  · simp [matrix]
    field_simp [ne_of_gt (hK 1 j)]
  · simp [matrix]

end
end BDRS.TwoRow
