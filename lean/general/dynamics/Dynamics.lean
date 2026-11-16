import Cycle

namespace BDRS.Cycle
open Filter
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

abbrev State (I J : Type*) := (I → J → ℝ) × (J → ℝ)

def bdrsStep (r : I → ℝ) (c : J → ℝ) (s : State I J) : State I J :=
  (matrixUpdate s.1 r c s.2, colUpdate s.1 r c s.2)

def extrap (Q : ℕ → J → ℝ) (n : ℕ) (j : J) : ℝ := (Q (n+1) j)^2 / Q n j

@[simp] lemma extrap_eq (Q : ℕ → J → ℝ) (n : ℕ) :
    extrap Q n = (fun j => (Q (n+1) j)^2/Q n j) := rfl

def seed (K : I → J → ℝ) (Q : ℕ → J → ℝ) : State I J :=
  (fun i j => K i j*Q 1 j, fun j => Q 1 j/Q 0 j)

def explicitState (K : I → J → ℝ) (r : I → ℝ) (α : ℝ)
    (Q : ℕ → J → ℝ) (n : ℕ) : State I J :=
  (fun i j => α*r i*K i j*Q (n+2) j/rowDen K (extrap Q n) i,
   fun j => α^(n+1)*Q (n+2) j/Q (n+1) j)

theorem explicit_orbit {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {α : ℝ} {Q : ℕ → J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hα : 0 < α)
    (hQ : ∀ n j, 0 < Q n j)
    (hS : ∀ n j, sinkhorn K r c (extrap Q n) j = α*Q (n+2) j) :
    ∀ n, (bdrsStep r c)^[n+1] (seed K Q) = explicitState K r α Q n := by
  have hfirst : bdrsStep r c (seed K Q) = explicitState K r α Q 0 := by
    have h := step_from_scalings hK hr (fun _ => by norm_num : ∀ _ : I, (0:ℝ)<1)
      (hQ 1) (hQ 0) (by norm_num : (0:ℝ)<1) (hS 0)
    apply Prod.ext
    · funext i j
      simpa [bdrsStep, seed, explicitState, extrap] using h.2 i j
    · funext j
      simpa [bdrsStep, seed, explicitState, extrap] using h.1 j
  have hnext : ∀ n, bdrsStep r c (explicitState K r α Q n) =
      explicitState K r α Q (n+1) := by
    intro n
    let d : I → ℝ := fun i => α*r i/rowDen K (extrap Q n) i
    have he : ∀ j, 0 < extrap Q n j :=
      fun j => div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)
    have hd : ∀ i, 0 < d i :=
      fun i => div_pos (mul_pos hα (hr i)) (rowDen_pos hK he i)
    have hY : (explicitState K r α Q n).1 =
        fun i j => d i*K i j*Q (n+2) j := by
      funext i j
      dsimp [explicitState, d]
      ring
    have hs : ∀ j, sinkhorn K r c (fun j => (Q (n+2) j)^2/Q (n+1) j) j =
        α*Q (n+3) j := by simpa [extrap, Nat.add_assoc] using hS (n+1)
    have ht := step_from_scalings hK hr hd (hQ (n+2)) (hQ (n+1))
      (pow_pos hα (n+1)) hs
    apply Prod.ext
    · funext i j
      change matrixUpdate (explicitState K r α Q n).1 r c
        (explicitState K r α Q n).2 i j = _
      rw [hY]
      simpa [explicitState, extrap, Nat.add_assoc] using ht.2 i j
    · funext j
      change colUpdate (explicitState K r α Q n).1 r c
        (explicitState K r α Q n).2 j = _
      rw [hY]
      have hp : α^(n+1)*α = α^(n+1+1) := (pow_succ α (n+1)).symm
      simpa [explicitState, Nat.add_assoc, hp, mul_assoc] using ht.1 j
  intro n
  induction n with
  | zero => simpa using hfirst
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    exact hnext n

/-- A nonconstant six-periodic sequence has no limit in any Hausdorff space. -/
theorem periodic_six_not_convergent {A : Type*} [TopologicalSpace A] [T2Space A]
    {x : ℕ → A} (hp : ∀ n, x (n+6) = x n) (hd : x 0 ≠ x 1) :
    ¬ ∃ L, Tendsto x atTop (𝓝 L) := by
  have h0 : ∀ n, x (6*n) = x 0 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.mul_succ, hp, ih]
  have h1 : ∀ n, x (6*n+1) = x 1 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hh : 6*(n+1)+1 = (6*n+1)+6 := by omega
      rw [hh, hp, ih]
  have ht0 : Tendsto (fun n : ℕ => 6*n) atTop atTop := by
    apply StrictMono.tendsto_atTop
    intro a b hab
    change 6*a < 6*b
    omega
  have ht1 : Tendsto (fun n : ℕ => 6*n+1) atTop atTop := by
    apply StrictMono.tendsto_atTop
    intro a b hab
    change 6*a+1 < 6*b+1
    omega
  rintro ⟨L,hL⟩
  have hx0 : Tendsto (fun _ : ℕ => x 0) atTop (𝓝 L) := by
    simpa only [Function.comp_def, h0] using hL.comp ht0
  have hx1 : Tendsto (fun _ : ℕ => x 1) atTop (𝓝 L) := by
    simpa only [Function.comp_def, h1] using hL.comp ht1
  have he0 : x 0 = L := tendsto_nhds_unique tendsto_const_nhds hx0
  have he1 : x 1 = L := tendsto_nhds_unique tendsto_const_nhds hx1
  exact hd (he0.trans he1.symm)

end
end BDRS.Cycle
