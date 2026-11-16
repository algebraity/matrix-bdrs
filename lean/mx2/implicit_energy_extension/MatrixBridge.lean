import TwoColumn
import ProjectiveReduction

namespace BDRS.TwoColumn
open BDRS.Cycle BDRS.ProjectiveReduction
open Filter Set
open scoped Topology BigOperators
noncomputable section
variable {I : Type*} [Fintype I] [Nonempty I]

lemma two_colDen {K : I → Fin 2 → ℝ} {r : I → ℝ} {z : Fin 2 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) :
    colDen K r z 0 = H1 r (fun i => K i 1/K i 0) (z 0/z 1)/z 1 ∧
    colDen K r z 1 = H2 r (fun i => K i 1/K i 0) (z 0/z 1)/z 1 := by
  have hD : ∀ i, rowDen K z i = K i 0*z 0+K i 1*z 1 := by
    intro i
    simp [rowDen,Fin.sum_univ_succ]
  constructor
  · unfold colDen H1
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [hD]
    field_simp [ne_of_gt (hK i 0),ne_of_gt (hz 1)]
    <;> ring
  · unfold colDen H2
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [hD]
    field_simp [ne_of_gt (hK i 0),ne_of_gt (hz 1)]
    <;> ring

lemma two_sinkhorn_ratio {K : I → Fin 2 → ℝ} {r : I → ℝ} {c z : Fin 2 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    sinkhorn K r c z 0/sinkhorn K r c z 1 =
      c 0/c 1*H2 r (fun i => K i 1/K i 0) (z 0/z 1)/
        H1 r (fun i => K i 1/K i 0) (z 0/z 1) := by
  have h1 := H1_pos hr (fun i => div_pos (hK i 1) (hK i 0)) (div_pos (hz 0) (hz 1))
  have h2 := H2_pos hr (fun i => div_pos (hK i 1) (hK i 0)) (div_pos (hz 0) (hz 1))
  unfold sinkhorn
  rw [(two_colDen hK hz).1,(two_colDen hK hz).2]
  field_simp [ne_of_gt h1,ne_of_gt h2,ne_of_gt (hc 1),ne_of_gt (hz 1)]

lemma exp_two_log_sub_log {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Real.exp (2*Real.log a-Real.log b) = a^2/b := by
  have hlog : Real.log (a^2) = 2*Real.log a := by simpa using Real.log_pow a 2
  rw [←hlog,Real.exp_sub,Real.exp_log (pow_pos ha 2),Real.exp_log hb]

lemma log_recurrence {K : I → Fin 2 → ℝ} {r : I → ℝ} {c : Fin 2 → ℝ}
    {Q : ℕ → Fin 2 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) :
    ∀ n, Real.log (Q (n+2) 0/Q (n+2) 1) =
      sigma r (fun i => K i 1/K i 0) (c 0/c 1)
        (2*Real.log (Q (n+1) 0/Q (n+1) 1)-Real.log (Q n 0/Q n 1)) := by
  intro n
  have hz : ∀ j, 0 < extrap Q n j :=
    fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
  have he : extrap Q n 0/extrap Q n 1 =
      (Q (n+1) 0/Q (n+1) 1)^2/(Q n 0/Q n 1) := by
    unfold extrap
    field_simp [ne_of_gt (hQ n 0),ne_of_gt (hQ n 1),ne_of_gt (hQ (n+1) 1)]
    <;> ring
  have hratio := two_sinkhorn_ratio hK hr hc hz
  rw [hrec,hrec,he] at hratio
  rw [hratio]
  dsimp [sigma]
  rw [exp_two_log_sub_log (div_pos (hQ (n+1) 0) (hQ (n+1) 1))
    (div_pos (hQ n 0) (hQ n 1))]
  have h1 := H1_pos hr (fun i => div_pos (hK i 1) (hK i 0))
    (div_pos (sq_pos_of_pos (div_pos (hQ (n+1) 0) (hQ (n+1) 1))) (div_pos (hQ n 0) (hQ n 1)))
  have h2 := H2_pos hr (fun i => div_pos (hK i 1) (hK i 0))
    (div_pos (sq_pos_of_pos (div_pos (hQ (n+1) 0) (hQ (n+1) 1))) (div_pos (hQ n 0) (hQ n 1)))
  rw [Real.log_div (mul_ne_zero (ne_of_gt (div_pos (hc 0) (hc 1))) (ne_of_gt h2)) (ne_of_gt h1),
    Real.log_mul (ne_of_gt (div_pos (hc 0) (hc 1))) (ne_of_gt h2)]

lemma constant_sigma {r k : I → ℝ} {β a t : ℝ} (hr : ∀ i, 0 < r i)
    (ha : 0 < a) (hk : ∀ i, k i = a) :
    sigma r k β t = Real.log β+Real.log a := by
  have hkpos : ∀ i, 0 < k i := by intro i; rw [hk i]; exact ha
  have h1 := H1_pos hr hkpos (Real.exp_pos t)
  have h2 : H2 r k (Real.exp t) = a*H1 r k (Real.exp t) := by
    unfold H2 H1
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [hk i]
    ring
  dsimp [sigma]
  rw [h2,Real.log_mul (ne_of_gt ha) (ne_of_gt h1)]
  ring

theorem log_ratio_converges {K : I → Fin 2 → ℝ} {r : I → ℝ} {c : Fin 2 → ℝ}
    {Q : ℕ → Fin 2 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hQ : ∀ n j, 0 < Q n j)
    (hrec : ∀ n j, sinkhorn K r c (extrap Q n) j = Q (n+2) j) :
    ∃ s : ℝ, Tendsto (fun n => Real.log (Q n 0/Q n 1)) atTop (𝓝 s) := by
  let k : I → ℝ := fun i => K i 1/K i 0
  have hk : ∀ i, 0 < k i := fun i => div_pos (hK i 1) (hK i 0)
  let x : ℕ → ℝ := fun n => Real.log (Q n 0/Q n 1)
  have hlr : ∀ n, x (n+2) = sigma r k (c 0/c 1) (2*x (n+1)-x n) :=
    log_recurrence hK hr hc hQ hrec
  by_cases hne : ∃ i j, k i ≠ k j
  · obtain ⟨i,_,hmin⟩ := Finset.exists_min_image Finset.univ k Finset.univ_nonempty
    obtain ⟨j,_,hmax⟩ := Finset.exists_max_image Finset.univ k Finset.univ_nonempty
    have hlo : ∀ a, k i ≤ k a := fun a => hmin a (Finset.mem_univ _)
    have hhi : ∀ a, k a ≤ k j := fun a => hmax a (Finset.mem_univ _)
    have hij : k i < k j := by
      by_contra hh
      have hji := le_of_not_gt hh
      obtain ⟨a,b,hab⟩ := hne
      have ha : k a = k i := le_antisymm ((hhi a).trans hji) (hlo a)
      have hb : k b = k i := le_antisymm ((hhi b).trans hji) (hlo b)
      exact hab (ha.trans hb.symm)
    obtain ⟨s,_,ht⟩ := sigma_orbit_converges hr hk hne (hk i) hij hlo hhi hlr
    exact ⟨s,ht⟩
  · let i := Classical.arbitrary I
    have hconstant : ∀ j, k j = k i := by
      intro j
      by_contra hh
      exact hne ⟨j,i,hh⟩
    let s := Real.log (c 0/c 1)+Real.log (k i)
    have htail : ∀ n, x (n+2) = s := by
      intro n
      rw [hlr n,constant_sigma hr (hk i) hconstant]
    refine ⟨s,(tendsto_add_atTop_iff_nat 2).1 ?_⟩
    exact tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (htail n).symm))

theorem two_column_bdrs_converges {K : I → Fin 2 → ℝ} {r : I → ℝ} {c v : Fin 2 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j) :
    ∃ a : I → ℝ, ∃ b : Fin 2 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK hr hc hv
  obtain ⟨s,ht⟩ := log_ratio_converges hK hr hc hQ hrec
  let u : Fin 2 → ℝ := ![Real.exp s,1]
  have hu : ∀ j, 0 < u j := by intro j; fin_cases j <;> simp [u,Real.exp_pos]
  have hratio : Tendsto (fun n => Q n 0/Q n 1) atTop (𝓝 (Real.exp s)) := by
    have he := Real.continuous_exp.continuousAt.tendsto.comp ht
    simpa only [Function.comp_def,Real.exp_log (div_pos (hQ _ 0) (hQ _ 1))] using he
  have hnorm : Tendsto (fun n => normalize 1 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    fin_cases j
    · exact hratio
    · change Tendsto (fun n => Q n 1/Q n 1) atTop (𝓝 (1:ℝ))
      exact (tendsto_const_nhds : Tendsto (fun _ : ℕ => (1:ℝ)) atTop (𝓝 1)).congr'
        (Eventually.of_forall (fun n => (div_self (ne_of_gt (hQ n 1))).symm))
  have hresult := R1_original 1 hK hr hc hmass hQ hu hnorm hrec
  let a : I → ℝ := fun i => r i/rowDen K u i
  have ha : ∀ i, 0 < a i := fun i => div_pos (hr i) (rowDen_pos hK hu i)
  have heq : scaledOutput K r c u = (fun i j => a i*K i j*u j) := by
    funext i j
    unfold scaledOutput
    rw [hresult.1 j]
    dsimp [a]
    ring
  refine ⟨a,u,ha,hu,?_,?_,?_⟩
  · simpa only [hseed,heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

#print axioms two_column_bdrs_converges
end
end BDRS.TwoColumn
