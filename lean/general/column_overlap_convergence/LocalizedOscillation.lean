import Oscillation

namespace BDRS.Oscillation
open Filter Set
open scoped Topology
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

/-- A normalized map contracting on a closed input set converges inertially once two image states exist. -/
theorem normalized_inertial_converges_on {G : (J → ℝ) → J → ℝ} {κ : ℝ}
    {x : ℕ → J → ℝ} {Q B : Set (J → ℝ)} (j0 : J)
    (hκ : 0 ≤ κ) (hκ3 : κ < 1/3) (hclosed : IsClosed B)
    (himage : ∀ v, G v ∈ Q) (hQB : Q ⊆ B)
    (hextrap : ∀ v ∈ Q, ∀ w ∈ Q, (fun j => 2*v j-w j) ∈ B)
    (hnorm : ∀ v, G v j0 = 0)
    (hcontract : ∀ v ∈ B, ∀ w ∈ B, osc (G v-G w) ≤ κ*osc (v-w))
    (hrec : ∀ n, x (n+2) = G (fun j => 2*x (n+1) j-x n j)) :
    ∃ s : J → ℝ, G s = s ∧ Tendsto x atTop (𝓝 s) := by
  letI : CompleteSpace B := hclosed.isComplete.completeSpace_coe
  letI : Nonempty B := ⟨⟨G 0,hQB (himage 0)⟩⟩
  let GB : B → B := fun v => ⟨G v,hQB (himage v)⟩
  let k : NNReal := ⟨2*κ,by positivity⟩
  have hk : (k:ℝ) < 1 := by change 2*κ < 1; linarith
  have hLip : LipschitzWith k GB := by
    apply LipschitzWith.of_dist_le_mul
    intro v w
    change dist (G (v:J → ℝ)) (G (w:J → ℝ)) ≤ (k:ℝ)*dist (v:J → ℝ) (w:J → ℝ)
    rw [dist_eq_norm,dist_eq_norm]
    calc
      ‖G (v:J → ℝ)-G (w:J → ℝ)‖ ≤ osc (G (v:J → ℝ)-G (w:J → ℝ)) :=
        norm_le_osc j0 (by simp [hnorm])
      _ ≤ κ*osc ((v:J → ℝ)-(w:J → ℝ)) := hcontract v v.property w w.property
      _ ≤ κ*(2*‖(v:J → ℝ)-(w:J → ℝ)‖) :=
        mul_le_mul_of_nonneg_left (osc_le_two_norm _) hκ
      _ = (k:ℝ)*‖(v:J → ℝ)-(w:J → ℝ)‖ := by
        change κ*(2*‖(v:J → ℝ)-(w:J → ℝ)‖) = (2*κ)*‖(v:J → ℝ)-(w:J → ℝ)‖
        ring
  have hG : ContractingWith k GB := ⟨hk,hLip⟩
  let sb : B := hG.fixedPoint GB
  let s : J → ℝ := sb
  have hs : G s = s := congrArg Subtype.val hG.fixedPoint_isFixedPt
  have hsB : s ∈ B := sb.property
  have hs0 : s j0 = 0 := by rw [←hs]; exact hnorm s
  have hxQ : ∀ n, x (n+2) ∈ Q := by intro n; rw [hrec n]; exact himage _
  let y : ℕ → J → ℝ := fun n => x (n+2)
  have hyrec : ∀ n, y (n+2) = G (fun j => 2*y (n+1) j-y n j) := by
    intro n
    simpa [y,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hrec (n+2)
  let e : ℕ → ℝ := fun n => osc (y n-s)
  have he : ∀ n, 0 ≤ e n := fun n => osc_nonneg _
  have her : ∀ n, e (n+2) ≤ κ*(2*e (n+1)+e n) := by
    intro n
    dsimp [e]
    rw [hyrec n]
    calc
      osc (G (fun j => 2*y (n+1) j-y n j)-s) =
          osc (G (fun j => 2*y (n+1) j-y n j)-G s) := by rw [hs]
      _ ≤ κ*osc ((fun j => 2*y (n+1) j-y n j)-s) :=
        hcontract _ (hextrap _ (hxQ (n+1)) _ (hxQ n)) s hsB
      _ = κ*osc (fun j => 2*(y (n+1) j-s j)-(y n j-s j)) := by
        congr 2
        ext j
        simp only [Pi.sub_apply]
        ring
      _ ≤ κ*(2*osc (y (n+1)-s)+osc (y n-s)) :=
        mul_le_mul_of_nonneg_left (osc_inertial _ _) hκ
  have hezero := BDRS.OverlapPrimitives.inertial_error_tendsto_zero hκ hκ3 he her
  have hnzero : Tendsto (fun n => ‖y n-s‖) atTop (𝓝 0) := by
    have hb : ∀ n, ‖y n-s‖ ≤ e n := by
      intro n
      apply norm_le_osc j0
      dsimp [y]
      simp only [Pi.sub_apply,hrec n,hnorm,hs0,sub_self]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hezero
      (fun n => norm_nonneg _) hb
  have ht : Tendsto y atTop (𝓝 s) := tendsto_iff_norm_sub_tendsto_zero.2 hnzero
  exact ⟨s,hs,(tendsto_add_atTop_iff_nat 2).1 ht⟩

#print axioms normalized_inertial_converges_on
end
end BDRS.Oscillation
