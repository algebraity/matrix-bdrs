import PhysicalOneSided
import TwoRowOriginal

namespace BDRS.TwoRow.OneSided
open BDRS.TwoRow BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- The literal cumulative recurrence of the original input and auxiliary start. -/
def originalQ (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (c v : J → ℝ) : ℕ → J → ℝ :=
  recurrence K r c (fun j => 1/v j) (fun _ => 1)

/-- The actual scalar history after the exact row-image reduction. -/
def originalScalar (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (c v : J → ℝ) (n : ℕ) : ℝ :=
  rowRatio K r (extrap (originalQ K r c v) n)

theorem original_scalar_spec {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) :
    (∀ n j,0<originalQ K r c v n j) ∧
      (∀ n,0<originalScalar K r c v n) ∧
      (∀ n j,sinkhorn K r c (extrap (originalQ K r c v) n) j=originalQ K r c v (n+2) j) ∧
      seed K (originalQ K r c v)=(K,v) ∧
      (∀ n j,originalQ K r c v (n+2) j=
        (rowDen K (extrap (originalQ K r c v) n) 1/r 1)*
          profile (fun j => K 0 j/K 1 j) (fun j => K 1 j) c (originalScalar K r c v n) j) ∧
      (∀ n,originalScalar K r c v (n+2)=
        scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1)
          (originalScalar K r c v (n+1)) (originalScalar K r c v n)) := by
  have hQ : ∀ n j,0<originalQ K r c v n j :=
    recurrence_positive hK hr hc (fun j => div_pos (by norm_num) (hv j)) (fun _ => by norm_num)
  have hrec : ∀ n j,sinkhorn K r c (extrap (originalQ K r c v) n) j=
      originalQ K r c v (n+2) j := recurrence_relation K r c _ _
  have hseed : seed K (originalQ K r c v)=(K,v) := by
    apply Prod.ext
    · funext i j
      simp [seed,originalQ]
    · funext j
      simp [seed,originalQ,ne_of_gt (hv j)]
  let k : J → ℝ := fun j => K 0 j/K 1 j
  let d : J → ℝ := fun j => K 1 j
  have hk : ∀ j,0<k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hd : ∀ j,0<d j := fun j => hK 1 j
  have hrep : K=matrix k d := positive_matrix_representation hK
  have hrec' : ∀ n j,sinkhorn (matrix k d) r c (extrap (originalQ K r c v) n) j=
      originalQ K r c v (n+2) j := by simpa only [←hrep] using hrec
  have hh := scalar_recurrence_of_column_recurrence hk hd hc hr hQ hrec'
  dsimp only at hh
  simp only [←hrep] at hh
  exact ⟨hQ,hh.1,hrec,hseed,hh.2.1,hh.2.2⟩

/-- A limit of this one actual scalar history suffices for the SAME original matrix/start.
No assertion about every scalar history is assumed. -/
theorem original_converges_of_actual_scalar_limit {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    {s : ℝ} (hs : 0<s) (hxs : Tendsto (originalScalar K r c v) atTop (𝓝 s)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxrec⟩ := original_scalar_spec hK hr hc hv
  let k : J → ℝ := fun j => K 0 j/K 1 j
  let d : J → ℝ := fun j => K 1 j
  let P : ℝ → J → ℝ := fun z => profile k d c z
  have hk : ∀ j,0<k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hd : ∀ j,0<d j := fun j => hK 1 j
  have hP : ∀ j,0<P s j := profile_pos hk hd hc hs
  have hPt : ∀ j,Tendsto (fun n => P (originalScalar K r c v n) j) atTop (𝓝 (P s j)) := by
    intro j
    exact tendsto_const_nhds.div (tendsto_const_nhds.mul
      (tendsto_const_nhds.add (tendsto_const_nhds.mul hxs)))
      (ne_of_gt (mul_pos (hd j) (by nlinarith [mul_pos (hk j) hs])))
  let u : J → ℝ := normalize j0 (P s)
  have hu : ∀ j,0<u j := fun j => div_pos (hP j) (hP j0)
  have hn : ∀ n,normalize j0 (originalQ K r c v (n+2))=
      normalize j0 (P (originalScalar K r c v n)) := by
    intro n
    funext j
    unfold BDRS.ProjectiveReduction.normalize
    rw [himage,himage]
    exact mul_div_mul_left _ _ (ne_of_gt (div_pos
      (rowDen_pos hK (fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)) 1) (hr 1)))
  have ht : Tendsto (fun n => normalize j0 (originalQ K r c v n)) atTop (𝓝 u) := by
    apply (tendsto_add_atTop_iff_nat (f:=fun n => normalize j0 (originalQ K r c v n)) 2).1
    apply tendsto_pi_nhds.2
    intro j
    have hh := (hPt j).div (hPt j0) (ne_of_gt (hP j0))
    have heq : ∀ n,originalQ K r c v (n+2) j/originalQ K r c v (n+2) j0=
        P (originalScalar K r c v n) j/P (originalScalar K r c v n) j0 :=
      fun n => congrFun (hn n) j
    change Tendsto (fun n => originalQ K r c v (n+2) j/originalQ K r c v (n+2) j0)
      atTop (𝓝 (P s j/P s j0))
    simp_rw [heq]
    exact hh
  have hresult := R1_original j0 hK hr hc hmass hQ hu ht hrec
  let a : Fin 2 → ℝ := fun i => r i/rowDen K u i
  have ha : ∀ i,0<a i := fun i => div_pos (hr i) (rowDen_pos hK hu i)
  have heq : scaledOutput K r c u=fun i j => a i*K i j*u j := by
    funext i j
    unfold scaledOutput
    rw [hresult.1]
    dsimp [a]
    ring
  refine ⟨a,u,ha,hu,?_,?_,?_⟩
  · simpa only [hseed,heq] using hresult.2.1
  · simpa only [heq] using hresult.2.2.1
  · simpa only [heq] using hresult.2.2.2

/-- Physical Lemma A for an arbitrary positive original two-row input/start.
Its only orbit restriction is eventual one-sidedness of that very input's scalar history. -/
theorem original_converges_of_eventually_one_sided {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    {s : ℝ} (hs : 0<s)
    (hfix : scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) s s=s)
    (hside : (∃ N,∀ n,N≤n → s≤originalScalar K r c v n) ∨
      (∃ N,∀ n,N≤n → originalScalar K r c v n≤s)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  have ht := scalar_converges_of_eventually_one_sided
    (fun j => div_pos (hK 0 j) (hK 1 j)) hc (div_pos (hr 0) (hr 1)) hs hfix hx hxr hside
  exact original_converges_of_actual_scalar_limit j0 hK hr hc hmass hv hs ht

/-- The required positive physical equilibrium exists for every such original model. -/
theorem original_has_one_sided_convergence_threshold {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j) :
    ∃ s : ℝ,0<s ∧ scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) s s=s ∧
      (((∃ N,∀ n,N≤n → s≤originalScalar K r c v n) ∨
        (∃ N,∀ n,N≤n → originalScalar K r c v n≤s)) →
        ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
          (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
          Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
            atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
          (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j)) := by
  obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze
    (fun j => div_pos (hK 0 j) (hK 1 j)) hc (div_pos (hr 0) (hr 1))
  exact ⟨s,hs,hfix,fun hside => original_converges_of_eventually_one_sided j0 hK hr hc hmass hv hs hfix hside⟩

/-- A nonconvergent actual original orbit visits both strict scalar sides arbitrarily late. -/
theorem nonconvergence_forces_both_sides {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    {s : ℝ} (hs : 0<s)
    (hfix : scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) s s=s)
    (hbad : ¬∃ L : Fin 2 → J → ℝ,
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1) atTop (𝓝 L)) :
    ∀ N, (∃ n,N≤n ∧ originalScalar K r c v n<s) ∧
      (∃ n,N≤n ∧ s<originalScalar K r c v n) := by
  intro N
  constructor
  · by_contra hh
    push Not at hh
    have hside : ∀ n,N≤n → s≤originalScalar K r c v n := by
      intro n hn
      exact hh n hn
    obtain ⟨a,b,ha,hb,ht,hmr,hmc⟩ := original_converges_of_eventually_one_sided
      j0 hK hr hc hmass hv hs hfix (Or.inl ⟨N,hside⟩)
    exact hbad ⟨_,ht⟩
  · by_contra hh
    push Not at hh
    have hside : ∀ n,N≤n → originalScalar K r c v n≤s := by
      intro n hn
      exact hh n hn
    obtain ⟨a,b,ha,hb,ht,hmr,hmc⟩ := original_converges_of_eventually_one_sided
      j0 hK hr hc hmass hv hs hfix (Or.inr ⟨N,hside⟩)
    exact hbad ⟨_,ht⟩

#print axioms original_scalar_spec
#print axioms original_converges_of_actual_scalar_limit
#print axioms original_converges_of_eventually_one_sided
#print axioms original_has_one_sided_convergence_threshold
#print axioms nonconvergence_forces_both_sides
end
end BDRS.TwoRow.OneSided
