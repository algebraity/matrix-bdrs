import HybridPolynomialCuts

namespace BDRS.FiniteQuery
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.HybridProfiles BDRS.HybridOverlap
open BDRS.PosteriorOverlap BDRS.ColumnOverlap BDRS.MarginalOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

variable {p : ℕ} [NeZero p]

def timeAt (n : ℕ) : Fin p := ⟨n%p, Nat.mod_lt _ (NeZero.pos p)⟩

lemma timeAt_succ (n : ℕ) : timeAt (p:=p) (n+1) = timeAt n+1 := by
  apply Fin.ext
  simp only [timeAt, Fin.val_add, Fin.val_one]
  simp [Nat.add_mod]

lemma timeAt_val (t : Fin p) : timeAt t.val = t := by
  apply Fin.ext
  simp [timeAt,Nat.mod_eq_of_lt t.isLt]

lemma timeAt_add_period (n : ℕ) : timeAt (p:=p) (n+p) = timeAt n := by
  apply Fin.ext
  simp [timeAt,Nat.add_mod]

def profile (q : Fin p → J → ℝ) (n : ℕ) : J → ℝ := q (timeAt n-1)

lemma profile_current (q : Fin p → J → ℝ) (n : ℕ) :
    profile q (n+1) = q (timeAt n) := by
  simp only [profile,timeAt_succ,add_sub_cancel_right]

lemma profile_next (q : Fin p → J → ℝ) (n : ℕ) :
    profile q (n+2) = q (timeAt n+1) := by
  have h : n+2 = (n+1)+1 := by omega
  rw [h,profile_current,timeAt_succ]

lemma profile_phase (q : Fin p → J → ℝ) (t : Fin p) :
    profile q (t.val+1) = q t := by
  rw [profile_current,timeAt_val]

lemma profile_period (q : Fin p → J → ℝ) (n : ℕ) :
    profile q (n+p) = profile q n := by
  simp only [profile,timeAt_add_period]


lemma profile_seed (K : I → J → ℝ) (q : Fin p → J → ℝ) :
    BDRS.Cycle.seed K (profile q) =
      ((fun i j => K i j*q 0 j), fun j => q 0 j/q (-1) j) := by
  have h0 : profile q 0 = q (-1) := by simp [profile,timeAt]
  have h1 : profile q 1 = q 0 := by simpa [timeAt] using profile_current q 0
  simp only [BDRS.Cycle.seed,h0,h1]

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Finite cyclic phases with a free phase zero obey the exact four hybrid cuts. -/
theorem finite_profile_polynomial_cuts {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ}
    {q : Fin p → J → ℝ} {lam : Fin p → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hq : ∀ t j, 0 < q t j) (hlam : ∀ t, 0 < lam t)
    (hanchor : ∀ t, q t j0 = 1)
    (hrec : ∀ t j, sinkhorn K r c (fun h => (q t h)^2/q (t-1) h) j = lam t*q (t+1) j)
    (hnonconstant : ∃ t j, q t j ≠ q 0 j)
    (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hlo : ∀ i j h, lower j h*K i h ≤ K i j)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hglobal : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h) :
    (g+1)^2 ≤ 3*(g-1)^2 ∧
      g+1 ≤ 3*(g-1)*(1-∑ i, overlapWeight r spread i) ∧
      g+1 ≤ 3*(g-1)*(1-∑ j, columnWeight c lower upper j) ∧
      1 ≤ 3*(1-∑ i, overlapWeight r spread i)*(1-∑ j, columnWeight c lower upper j) := by
  have hx : ∀ n j, 0 < profile q n j := fun n j => hq _ j
  have hl : ∀ n, 0 < lam (timeAt n) := fun n => hlam _
  have hrec' : ∀ n j, sinkhorn K r c (extrap (profile q) n) j =
      lam (timeAt n)*profile q (n+2) j := by
    intro n j
    change sinkhorn K r c (fun h => (profile q (n+1) h)^2/profile q n h) j =
      lam (timeAt n)*profile q (n+2) j
    rw [profile_current,profile_next]
    exact hrec (timeAt n) j
  have hp : ∀ n, normalize j0 (profile q (n+p)) = normalize j0 (profile q n) := by
    intro n
    rw [profile_period]
  have hn : ∀ t, normalize j0 (q t) = q t := by
    intro t
    funext j
    simp [BDRS.ProjectiveReduction.normalize,hanchor t]
  have hnon : ∃ n m, normalize j0 (profile q n) ≠ normalize j0 (profile q m) := by
    obtain ⟨t,j,htj⟩ := hnonconstant
    refine ⟨t.val+1,0+1,?_⟩
    rw [profile_phase,profile_current]
    simp only [show timeAt (p:=p) 0 = 0 by apply Fin.ext; simp [timeAt],hn]
    intro he
    exact htj (congrFun he j)
  exact periodic_profile_polynomial_cuts j0 hK hr hc hmass hx hl hrec' (NeZero.pos p)
    hp hnon hs hcross hlopos hhipos hlo hhi hg hglobal

#print axioms profile_seed
#print axioms finite_profile_polynomial_cuts

#print axioms profile_phase
end
end BDRS.FiniteQuery
