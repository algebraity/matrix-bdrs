import Dynamics

namespace BDRS.ProjectiveReduction
open BDRS.Cycle Filter
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Choice of a projective representative with coordinate j0 equal to one. -/
def normalize (j0 : J) (q : J → ℝ) (j : J) : ℝ := q j/q j0

/-- Matrix produced from one extrapolated cumulative-column input. -/
def scaledOutput (K : I → J → ℝ) (r : I → ℝ) (c z : J → ℝ) (i : I) (j : J) : ℝ :=
  r i*K i j*sinkhorn K r c z j/rowDen K z i

lemma rowDen_tendsto {K : I → J → ℝ} {z : ℕ → J → ℝ} {u : J → ℝ}
    (hz : ∀ j, Tendsto (fun n => z n j) atTop (𝓝 (u j))) (i : I) :
    Tendsto (fun n => rowDen K (z n) i) atTop (𝓝 (rowDen K u i)) := by
  exact tendsto_finsetSum _ (fun j _ => (hz j).const_mul (K i j))

lemma colDen_tendsto {K : I → J → ℝ} {r : I → ℝ} {z : ℕ → J → ℝ} {u : J → ℝ}
    (hz : ∀ j, Tendsto (fun n => z n j) atTop (𝓝 (u j)))
    (hD : ∀ i, rowDen K u i ≠ 0) (j : J) :
    Tendsto (fun n => colDen K r (z n) j) atTop (𝓝 (colDen K r u j)) := by
  exact tendsto_finsetSum _ (fun i _ =>
    ((tendsto_const_nhds.div (rowDen_tendsto hz i) (hD i)).const_mul (K i j)))

lemma sinkhorn_tendsto {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {z : ℕ → J → ℝ} {u : J → ℝ}
    (hz : ∀ j, Tendsto (fun n => z n j) atTop (𝓝 (u j)))
    (hD : ∀ i, rowDen K u i ≠ 0) (hC : ∀ j, colDen K r u j ≠ 0) (j : J) :
    Tendsto (fun n => sinkhorn K r c (z n) j) atTop (𝓝 (sinkhorn K r c u j)) :=
  tendsto_const_nhds.div (colDen_tendsto hz hD j) (hC j)

lemma output_tendsto {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {z : ℕ → J → ℝ} {u : J → ℝ}
    (hz : ∀ j, Tendsto (fun n => z n j) atTop (𝓝 (u j)))
    (hD : ∀ i, rowDen K u i ≠ 0) (hC : ∀ j, colDen K r u j ≠ 0) :
    Tendsto (fun n => scaledOutput K r c (z n)) atTop (𝓝 (scaledOutput K r c u)) := by
  apply tendsto_pi_nhds.2
  intro i
  apply tendsto_pi_nhds.2
  intro j
  exact ((sinkhorn_tendsto hz hD hC j).const_mul (r i*K i j)).div
    (rowDen_tendsto hz i) (hD i)

lemma marginal_mass_identity {K : I → J → ℝ} {r : I → ℝ} {q : J → ℝ}
    (hD : ∀ i, rowDen K q i ≠ 0) :
    ∑ j, q j*colDen K r q j = ∑ i, r i := by
  unfold colDen
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  calc
    (∑ j, q j*(K i j*(r i/rowDen K q i))) =
        (r i/rowDen K q i)*rowDen K q i := by
      unfold rowDen
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = r i := by field_simp [hD i]

lemma fixed_output_marginals {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (hD : ∀ i, rowDen K q i ≠ 0) (hC : ∀ j, colDen K r q j ≠ 0)
    (hS : ∀ j, sinkhorn K r c q j = q j) :
    (∀ i, ∑ j, scaledOutput K r c q i j = r i) ∧
    (∀ j, ∑ i, scaledOutput K r c q i j = c j) := by
  constructor
  · intro i
    simp only [scaledOutput,hS]
    calc
      (∑ j, r i*K i j*q j/rowDen K q i) =
          r i/rowDen K q i*rowDen K q i := by
        unfold rowDen
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by field_simp [hD i]
  · intro j
    simp only [scaledOutput,hS]
    have hb : (∑ i, r i*K i j*q j/rowDen K q i) = q j*colDen K r q j := by
      unfold colDen
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring
    rw [hb]
    have hs : c j/colDen K r q j = q j := hS j
    exact ((div_eq_iff (hC j)).1 hs).symm

/-- R1 core: a positive projective limit is the scaling fixed point, and the matrices converge. -/
theorem R1_normalized {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {q : ℕ → J → ℝ} {u : J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hu : ∀ j, 0 < u j)
    (hl : Tendsto q atTop (𝓝 u))
    (hrec : ∀ n j, q (n+2) j =
      sinkhorn K r c (extrap q n) j / sinkhorn K r c (extrap q n) j0) :
    (∀ j, sinkhorn K r c u j = u j) ∧
    Tendsto (fun n => scaledOutput K r c (extrap q n)) atTop (𝓝 (scaledOutput K r c u)) ∧
    (∀ i, ∑ j, scaledOutput K r c u i j = r i) ∧
    (∀ j, ∑ i, scaledOutput K r c u i j = c j) := by
  have hD : ∀ i, rowDen K u i ≠ 0 := fun i => ne_of_gt (rowDen_pos hK hu i)
  have hC : ∀ j, colDen K r u j ≠ 0 := fun j => ne_of_gt (colDen_pos hK hr hu j)
  have hSpos : ∀ j, 0 < sinkhorn K r c u j :=
    fun j => div_pos (hc j) (colDen_pos hK hr hu j)
  have hcoord := tendsto_pi_nhds.1 hl
  have he : ∀ j, Tendsto (fun n => extrap q n j) atTop (𝓝 (u j)) := by
    intro j
    have hn := (hcoord j).comp (tendsto_add_atTop_nat 1)
    have hh := (hn.pow 2).div (hcoord j) (ne_of_gt (hu j))
    have heq : (u j)^2/u j = u j := by field_simp [ne_of_gt (hu j)]
    change Tendsto (fun n => (q (n+1) j)^2/q n j) atTop (𝓝 ((u j)^2/u j)) at hh
    rw [heq] at hh
    exact hh
  have hs := sinkhorn_tendsto (c := c) he hD hC
  let lam := sinkhorn K r c u j0
  have hlam : 0 < lam := hSpos j0
  have hfixed : ∀ j, sinkhorn K r c u j = lam*u j := by
    intro j
    have hn := (hcoord j).comp (tendsto_add_atTop_nat 2)
    have hd := (hs j).div (hs j0) (ne_of_gt hlam)
    have hn' : Tendsto (fun n => sinkhorn K r c (extrap q n) j /
        sinkhorn K r c (extrap q n) j0) atTop (𝓝 (u j)) := by
      simpa only [Function.comp_def,hrec] using hn
    have heq := tendsto_nhds_unique hn' hd
    have hb := (eq_div_iff (ne_of_gt hlam)).1 heq
    dsimp [lam]
    nlinarith [hb]
  have hcmass : ∑ j, c j = lam*(∑ i, r i) := by
    rw [← marginal_mass_identity hD,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hb : c j/colDen K r u j = lam*u j := hfixed j
    have hh := (div_eq_iff (hC j)).1 hb
    nlinarith [hh]
  have hmpos : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hlam1 : lam = 1 := by rw [←hmass] at hcmass; nlinarith
  have hf : ∀ j, sinkhorn K r c u j = u j := by simpa [hlam1] using hfixed
  exact ⟨hf,output_tendsto he hD hC,(fixed_output_marginals hD hC hf).1,
    (fixed_output_marginals hD hC hf).2⟩

lemma rowDen_homogeneous (K : I → J → ℝ) (z : J → ℝ) (s : ℝ) (i : I) :
    rowDen K (fun j => s*z j) i = s*rowDen K z i := by
  unfold rowDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma colDen_homogeneous {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ} {s : ℝ}
    (hs : s ≠ 0) (hD : ∀ i, rowDen K z i ≠ 0) (j : J) :
    colDen K r (fun j => s*z j) j = colDen K r z j/s := by
  unfold colDen
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [rowDen_homogeneous]
  field_simp [hs,hD i]

lemma sinkhorn_homogeneous {K : I → J → ℝ} {r : I → ℝ} {c z : J → ℝ} {s : ℝ}
    (hs : s ≠ 0) (hD : ∀ i, rowDen K z i ≠ 0) (hC : ∀ j, colDen K r z j ≠ 0) (j : J) :
    sinkhorn K r c (fun j => s*z j) j = s*sinkhorn K r c z j := by
  unfold sinkhorn
  rw [colDen_homogeneous hs hD]
  field_simp [hs,hC j]

lemma output_homogeneous {K : I → J → ℝ} {r : I → ℝ} {c z : J → ℝ} {s : ℝ}
    (hs : s ≠ 0) (hD : ∀ i, rowDen K z i ≠ 0) (hC : ∀ j, colDen K r z j ≠ 0) :
    scaledOutput K r c (fun j => s*z j) = scaledOutput K r c z := by
  funext i j
  unfold scaledOutput
  rw [sinkhorn_homogeneous hs hD hC,rowDen_homogeneous]
  field_simp [hs,hD i]
  <;> ring

lemma normalize_homogeneous {q : J → ℝ} {s : ℝ} (hs : s ≠ 0) (j0 j : J) :
    normalize j0 (fun j => s*q j) j = normalize j0 q j := by
  unfold normalize
  exact mul_div_mul_left _ _ hs

lemma extrap_normalize {Q : ℕ → J → ℝ} (j0 : J) (hQ : ∀ n j, 0 < Q n j) (n : ℕ) :
    extrap (fun n => normalize j0 (Q n)) n =
      (fun j => (Q n j0/(Q (n+1) j0)^2)*extrap Q n j) := by
  funext j
  unfold extrap normalize
  field_simp [ne_of_gt (hQ n j0),ne_of_gt (hQ (n+1) j0),ne_of_gt (hQ n j)]
  <;> ring

lemma output_normalize {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j) (n : ℕ) :
    scaledOutput K r c (extrap (fun n => normalize j0 (Q n)) n) =
      scaledOutput K r c (extrap Q n) := by
  rw [extrap_normalize j0 hQ]
  have he : ∀ j, 0 < extrap Q n j :=
    fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  exact output_homogeneous (ne_of_gt (div_pos (hQ n j0) (sq_pos_of_pos (hQ (n+1) j0))))
    (fun i => ne_of_gt (rowDen_pos hK he i))
    (fun j => ne_of_gt (colDen_pos hK hr he j))

/-- Every positive orbit of the recurrence is realized from its second point onward. -/
theorem R3_orbit {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {Q : ℕ → J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) (n : ℕ) :
    (bdrsStep r c)^[n+1] (seed K Q) =
      (scaledOutput K r c (extrap Q n),fun j => Q (n+2) j/Q (n+1) j) := by
  have h := explicit_orbit hK hr (by norm_num : (0:ℝ)<1) hQ
    (by simpa using hrec) n
  rw [h]
  apply Prod.ext
  · funext i j
    simp only [explicitState,scaledOutput,hrec,one_mul]
  · funext j
    simp [explicitState]

/-- Any projective state whose next point is in the range of S has a valid initialization. -/
theorem R3_start {K : I → J → ℝ} {r : I → ℝ} {c a z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (ha : ∀ j, 0 < a j) (hz : ∀ j, 0 < z j) :
    bdrsStep r c (fun i j => K i j*a j, fun j => z j/a j) =
      (scaledOutput K r c z,fun j => sinkhorn K r c z j/a j) := by
  let prev : J → ℝ := fun j => (a j)^2/z j
  have hp : ∀ j, 0 < prev j := fun j => div_pos (sq_pos_of_pos (ha j)) (hz j)
  have hi : (fun j => (a j)^2/prev j) = z := by
    funext j
    dsimp [prev]
    field_simp [ne_of_gt (ha j),ne_of_gt (hz j)]
  have hv : (fun j => a j/prev j) = (fun j => z j/a j) := by
    funext j
    dsimp [prev]
    field_simp [ne_of_gt (ha j),ne_of_gt (hz j)]
    <;> ring
  have h := step_from_scalings hK hr (fun _ => by norm_num : ∀ _ : I, (0:ℝ)<1)
    ha hp (by norm_num : (0:ℝ)<1)
    (show ∀ j, sinkhorn K r c (fun j => (a j)^2/prev j) j = 1*sinkhorn K r c z j by
      rw [hi]; simp)
  simp only [one_mul] at h
  rw [hv,hi] at h
  apply Prod.ext
  · funext i j
    simpa [bdrsStep,scaledOutput] using h.2 i j
  · funext j
    simpa [bdrsStep] using h.1 j

/-- Positive matrix entries make the normalized column factor identifiable. -/
theorem normalized_factor_unique {K : I → J → ℝ} {p p' : I → ℝ} {q q' : J → ℝ}
    (j0 : J) (hK : ∀ i j, 0 < K i j) (hp : ∀ i, 0 < p i)
    (hq : ∀ j, 0 < q j) (hq' : ∀ j, 0 < q' j)
    (he : ∀ i j, p i*K i j*q j = p' i*K i j*q' j) :
    normalize j0 q = normalize j0 q' := by
  classical
  let i0 : I := Classical.choice inferInstance
  have hb : ∀ j, p i0*q j = p' i0*q' j := by
    intro j
    apply mul_left_cancel₀ (ne_of_gt (hK i0 j))
    calc
      K i0 j*(p i0*q j) = p i0*K i0 j*q j := by ring
      _ = p' i0*K i0 j*q' j := he i0 j
      _ = _ := by ring
  funext j
  unfold normalize
  apply (div_eq_div_iff (ne_of_gt (hq j0)) (ne_of_gt (hq' j0))).2
  have h1 := congrArg (fun x : ℝ => x*q' j0) (hb j)
  have h2 := congrArg (fun x : ℝ => x*q' j) (hb j0)
  apply mul_left_cancel₀ (ne_of_gt (hp i0))
  nlinarith [h1,h2]

/-- Every convergent periodic sequence in a Hausdorff space is constant. -/
theorem periodic_limit_constant {A : Type*} [TopologicalSpace A] [T2Space A]
    {x : ℕ → A} {p : ℕ} {L : A} (hp : 0 < p)
    (hperiod : ∀ n, x (n+p) = x n) (hl : Tendsto x atTop (𝓝 L)) : ∀ k, x k = L := by
  intro k
  have hk : ∀ n, x (p*n+k) = x k := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have he : p*(n+1)+k = (p*n+k)+p := by simp only [Nat.mul_add,Nat.mul_one]; omega
      rw [he,hperiod,ih]
  have hm : StrictMono (fun n : ℕ => p*n+k) := by
    intro a b hab
    have hh := mul_lt_mul_of_pos_left hab hp
    change p*a+k < p*b+k
    omega
  have ht : Tendsto (fun _ : ℕ => x k) atTop (𝓝 L) := by
    simpa only [Function.comp_def,hk] using hl.comp hm.tendsto_atTop
  exact tendsto_nhds_unique tendsto_const_nhds ht

lemma normalized_recurrence {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) (n : ℕ) (j : J) :
    normalize j0 (Q (n+2)) j =
      sinkhorn K r c (extrap (fun n => normalize j0 (Q n)) n) j /
      sinkhorn K r c (extrap (fun n => normalize j0 (Q n)) n) j0 := by
  let s := Q n j0/(Q (n+1) j0)^2
  have hs : s ≠ 0 := ne_of_gt (div_pos (hQ n j0) (sq_pos_of_pos (hQ (n+1) j0)))
  have he : ∀ j, 0 < extrap Q n j :=
    fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  have hS : ∀ j, sinkhorn K r c (extrap (fun n => normalize j0 (Q n)) n) j =
      s*Q (n+2) j := by
    intro j
    rw [extrap_normalize j0 hQ,sinkhorn_homogeneous hs
      (fun i => ne_of_gt (rowDen_pos hK he i))
      (fun j => ne_of_gt (colDen_pos hK hr he j)),hrec]
  rw [hS,hS]
  exact (mul_div_mul_left _ _ hs).symm

/-- R1 for raw cumulative vectors and the actual original BDRS matrix iteration. -/
theorem R1_original {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} {u : J → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hQ : ∀ n j, 0 < Q n j) (hu : ∀ j, 0 < u j)
    (hl : Tendsto (fun n => normalize j0 (Q n)) atTop (𝓝 u))
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) :
    (∀ j, sinkhorn K r c u j = u j) ∧
    Tendsto (fun n => ((bdrsStep r c)^[n] (seed K Q)).1) atTop (𝓝 (scaledOutput K r c u)) ∧
    (∀ i, ∑ j, scaledOutput K r c u i j = r i) ∧
    (∀ j, ∑ i, scaledOutput K r c u i j = c j) := by
  have h := R1_normalized j0 hK hr hc hmass hu hl
    (normalized_recurrence j0 hK hr hQ hrec)
  have ht : Tendsto (fun n => scaledOutput K r c (extrap Q n))
      atTop (𝓝 (scaledOutput K r c u)) :=
    h.2.1.congr' (Eventually.of_forall (output_normalize j0 hK hr hQ))
  have ht' : Tendsto (fun n => ((bdrsStep r c)^[n+1] (seed K Q)).1)
      atTop (𝓝 (scaledOutput K r c u)) := by
    simpa only [R3_orbit hK hr hQ hrec] using ht
  have ha := (tendsto_add_atTop_iff_nat (f := fun n => ((bdrsStep r c)^[n] (seed K Q)).1) 1).1 ht'
  exact ⟨h.1,ha,h.2.2.1,h.2.2.2⟩

/-- R2 for every positive period, with periodicity only of projective classes. -/
theorem R2_projective_periodic {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (Q (n+p)) = normalize j0 (Q n))
    (hnonconstant : ∃ n m, normalize j0 (Q n) ≠ normalize j0 (Q m)) :
    ¬ ∃ L, Tendsto (fun n => scaledOutput K r c (extrap Q n)) atTop (𝓝 L) := by
  have hxp : ∀ n, scaledOutput K r c (extrap Q (n+p)) =
      scaledOutput K r c (extrap Q n) := by
    intro n
    rw [←output_normalize j0 hK hr hQ (n+p),←output_normalize j0 hK hr hQ n]
    have he : extrap (fun n => normalize j0 (Q n)) (n+p) =
        extrap (fun n => normalize j0 (Q n)) n := by
      funext j
      simp only [extrap]
      have hh : n+p+1 = (n+1)+p := by omega
      rw [hh,hperiod,hperiod]
    rw [he]
  rintro ⟨L,hL⟩
  have hconst := periodic_limit_constant hp hxp hL
  have htail : ∀ n, normalize j0 (Q (n+2)) = normalize j0 (Q 2) := by
    intro n
    let pn : I → ℝ := fun i => r i/rowDen K (extrap Q n) i
    let p0 : I → ℝ := fun i => r i/rowDen K (extrap Q 0) i
    have he : ∀ j, 0 < extrap Q n j :=
      fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
    have hpn : ∀ i, 0 < pn i := fun i => div_pos (hr i) (rowDen_pos hK he i)
    apply normalized_factor_unique (p := pn) (p' := p0) j0 hK hpn (hQ (n+2)) (hQ 2)
    intro i j
    have hm := congrFun (congrFun ((hconst n).trans (hconst 0).symm) i) j
    dsimp only [scaledOutput] at hm
    rw [hrec n j,hrec 0 j] at hm
    change r i/rowDen K (extrap Q n) i*K i j*Q (n+2) j =
      r i/rowDen K (extrap Q 0) i*K i j*Q 2 j
    calc
      _ = r i*K i j*Q (n+2) j/rowDen K (extrap Q n) i := by ring
      _ = r i*K i j*Q 2 j/rowDen K (extrap Q 0) i := by simpa using hm
      _ = _ := by ring
  have hall : ∀ n, normalize j0 (Q n) = normalize j0 (Q 2) := by
    intro n
    have hge : 2 ≤ n+p+p := by omega
    have he : n+p+p-2+2 = n+p+p := Nat.sub_add_cancel hge
    have hh := htail (n+p+p-2)
    rw [he,hperiod,hperiod] at hh
    exact hh
  rcases hnonconstant with ⟨n,m,hnm⟩
  exact hnm ((hall n).trans (hall m).symm)

/-- R2 in the topology of actual original matrix iterates. -/
theorem R2_original {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {Q : ℕ → J → ℝ} {p : ℕ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j)
    (hp : 0 < p) (hperiod : ∀ n, normalize j0 (Q (n+p)) = normalize j0 (Q n))
    (hnonconstant : ∃ n m, normalize j0 (Q n) ≠ normalize j0 (Q m)) :
    ¬ ∃ L : I → J → ℝ,
      Tendsto (fun n => ((bdrsStep r c)^[n] (seed K Q)).1) atTop (𝓝 L) := by
  rintro ⟨L,hL⟩
  have ht := hL.comp (tendsto_add_atTop_nat 1)
  have ht' : Tendsto (fun n => scaledOutput K r c (extrap Q n)) atTop (𝓝 L) := by
    simpa only [Function.comp_def,R3_orbit hK hr hQ hrec] using ht
  exact R2_projective_periodic j0 hK hr hQ hrec hp hperiod hnonconstant ⟨L,ht'⟩

/-- The positive second-order recurrence, expressed as a deterministic pair map. -/
def recurrenceStep (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (s : (J → ℝ) × (J → ℝ)) : (J → ℝ) × (J → ℝ) :=
  (s.2,sinkhorn K r c (fun j => (s.2 j)^2/s.1 j))

def recurrence (K : I → J → ℝ) (r : I → ℝ) (c a b : J → ℝ) (n : ℕ) : J → ℝ :=
  ((recurrenceStep K r c)^[n] (a,b)).1

@[simp] lemma recurrence_zero (K : I → J → ℝ) (r : I → ℝ) (c a b : J → ℝ) :
    recurrence K r c a b 0 = a := rfl

lemma recurrence_succ (K : I → J → ℝ) (r : I → ℝ) (c a b : J → ℝ) (n : ℕ) :
    recurrence K r c a b (n+1) = ((recurrenceStep K r c)^[n] (a,b)).2 := by
  unfold recurrence
  rw [Function.iterate_succ_apply']
  rfl

@[simp] lemma recurrence_one (K : I → J → ℝ) (r : I → ℝ) (c a b : J → ℝ) :
    recurrence K r c a b 1 = b := by rw [recurrence_succ]; rfl

lemma recurrence_relation (K : I → J → ℝ) (r : I → ℝ) (c a b : J → ℝ) (n : ℕ) (j : J) :
    sinkhorn K r c (extrap (recurrence K r c a b) n) j =
      recurrence K r c a b (n+2) j := by
  rw [show n+2 = (n+1)+1 by omega,recurrence_succ,Function.iterate_succ_apply']
  unfold extrap
  rw [recurrence_succ]
  rfl

lemma recurrence_positive {K : I → J → ℝ} {r : I → ℝ} {c a b : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) :
    ∀ n j, 0 < recurrence K r c a b n j := by
  have hp : ∀ n,
      (∀ j, 0 < ((recurrenceStep K r c)^[n] (a,b)).1 j) ∧
      (∀ j, 0 < ((recurrenceStep K r c)^[n] (a,b)).2 j) := by
    intro n
    induction n with
    | zero => exact ⟨ha,hb⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      refine ⟨ih.2,?_⟩
      intro j
      exact div_pos (hc j) (colDen_pos hK hr
        (fun j => div_pos (sq_pos_of_pos (ih.2 j)) (ih.1 j)) j)
  exact fun n => (hp n).1

/-- Every valid original initialization is covered by a positive cumulative-vector recurrence. -/
theorem original_has_recurrence {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) :
    ∃ Q : ℕ → J → ℝ, (∀ n j, 0 < Q n j) ∧
      (∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) ∧ seed K Q = (K,v) := by
  let Q := recurrence K r c (fun j => 1/v j) (fun _ => 1)
  refine ⟨Q,recurrence_positive hK hr hc (fun j => div_pos (by norm_num) (hv j))
    (fun _ => by norm_num),recurrence_relation K r c _ _,?_⟩
  apply Prod.ext
  · funext i j
    simp [seed,Q]
  · funext j
    simp [seed,Q,ne_of_gt (hv j)]

#print axioms R1_original
#print axioms R2_original
#print axioms R3_orbit
#print axioms R3_start
#print axioms original_has_recurrence

end
end BDRS.ProjectiveReduction
