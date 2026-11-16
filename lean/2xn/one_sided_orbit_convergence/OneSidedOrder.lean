import Cycle
import Mathlib.Topology.Order.MonotoneConvergence

namespace BDRS.OneSided
open Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

/-- A strict restoring diagonal has exactly one fixed point. -/
lemma fixed_unique {F : ℝ → ℝ → ℝ} {s z : ℝ}
    (hlo : ∀ t, t < s → t < F t t)
    (hhi : ∀ t, s < t → F t t < t) (hz : F z z = z) : z = s := by
  rcases lt_trichotomy z s with h | h | h
  · have hh := hlo z h
    rw [hz] at hh
    exact (lt_irrefl _ hh).elim
  · exact h
  · have hh := hhi z h
    rw [hz] at hh
    exact (lt_irrefl _ hh).elim

/-- Any limit of a continuous second-order recurrence is a diagonal fixed point. -/
lemma limit_is_fixed {F : ℝ → ℝ → ℝ} {u : ℕ → ℝ} {z : ℝ}
    (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hrec : ∀ n, u (n+2) = F (u (n+1)) (u n))
    (hu : Tendsto u atTop (𝓝 z)) : F z z = z := by
  have hu1 := hu.comp (tendsto_add_atTop_nat 1)
  have hu2 := hu.comp (tendsto_add_atTop_nat 2)
  have hp : Tendsto (fun n => (u (n+1),u n)) atTop (𝓝 (z,z)) :=
    hu1.prodMk_nhds hu
  have hh := hF.continuousAt.tendsto.comp hp
  change Tendsto (fun n => F (u (n+1)) (u n)) atTop (𝓝 (F z z)) at hh
  simp only [Function.comp_def] at hu2
  simp_rw [hrec] at hu2
  exact tendsto_nhds_unique hh hu2

/-- Above a restoring fixed point, one inward step persists, including a flat step. -/
lemma inward_step {F : ℝ → ℝ → ℝ} {s x y : ℝ}
    (hprev : ∀ x, Antitone (F x)) (hfix : F s s = s)
    (hhi : ∀ t, s < t → F t t < t)
    (hsx : s ≤ x) (hxy : x ≤ y) : F x y ≤ x := by
  have hh : F x x ≤ x := by
    rcases eq_or_lt_of_le hsx with h | h
    · subst x
      exact hfix.le
    · exact (hhi x h).le
  exact (hprev x hxy).trans hh

/-- A bounded history which stays above the fixed point converges to it. -/
theorem above_converges {F : ℝ → ℝ → ℝ} {s : ℝ} {u : ℕ → ℝ}
    (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hprev : ∀ x, Antitone (F x)) (hfix : F s s = s)
    (hlo : ∀ t, t < s → t < F t t)
    (hhi : ∀ t, s < t → F t t < t)
    (hrec : ∀ n, u (n+2) = F (u (n+1)) (u n))
    (hbdd : BddAbove (range u)) (hside : ∀ n, s ≤ u n) :
    Tendsto u atTop (𝓝 s) := by
  by_cases hstep : ∃ m, u (m+1) ≤ u m
  · obtain ⟨m,hm⟩ := hstep
    let v : ℕ → ℝ := fun n => u (m+n)
    have hvrec : ∀ n, v (n+2) = F (v (n+1)) (v n) := by
      intro n
      simpa only [v, Nat.add_assoc] using hrec (m+n)
    have hvside : ∀ n, s ≤ v n := fun n => hside (m+n)
    have hvstep : ∀ n, v (n+1) ≤ v n := by
      intro n
      induction n with
      | zero => simpa only [v,Nat.add_zero,Nat.zero_add] using hm
      | succ n ih =>
          rw [show n+1+1 = n+2 by omega,hvrec]
          exact inward_step hprev hfix hhi (hvside (n+1)) ih
    have hvanti : Antitone v := antitone_nat_of_succ_le hvstep
    have hvbdd : BddBelow (range v) := ⟨s, by rintro _ ⟨n,rfl⟩; exact hvside n⟩
    have hvlim := tendsto_atTop_ciInf hvanti hvbdd
    have hulim : Tendsto u atTop (𝓝 (⨅ n, v n)) := by
      apply (tendsto_add_atTop_iff_nat (f:=u) m).1
      simpa only [v,Nat.add_comm] using hvlim
    have heq := fixed_unique hlo hhi (limit_is_fixed hF hrec hulim)
    simpa only [heq] using hulim
  · have hstrict : ∀ n, u n < u (n+1) := by
      intro n
      exact lt_of_not_ge (fun hh => hstep ⟨n,hh⟩)
    have hmono : Monotone u := monotone_nat_of_le_succ (fun n => (hstrict n).le)
    have hulim := tendsto_atTop_ciSup hmono hbdd
    have heq := fixed_unique hlo hhi (limit_is_fixed hF hrec hulim)
    have hh := hmono.ge_of_tendsto hulim 1
    rw [heq] at hh
    have h0 := hside 0
    have h01 := hstrict 0
    norm_num at h01
    exact (by linarith : False).elim

/-- The reflected order argument handles a bounded history below the fixed point. -/
theorem below_converges {F : ℝ → ℝ → ℝ} {s : ℝ} {u : ℕ → ℝ}
    (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hprev : ∀ x, Antitone (F x)) (hfix : F s s = s)
    (hlo : ∀ t, t < s → t < F t t)
    (hhi : ∀ t, s < t → F t t < t)
    (hrec : ∀ n, u (n+2) = F (u (n+1)) (u n))
    (hbdd : BddBelow (range u)) (hside : ∀ n, u n ≤ s) :
    Tendsto u atTop (𝓝 s) := by
  let H : ℝ → ℝ → ℝ := fun x y => -F (-x) (-y)
  have hH : Continuous (fun p : ℝ × ℝ => H p.1 p.2) := by
    exact (hF.comp (continuous_fst.neg.prodMk continuous_snd.neg)).neg
  have hHp : ∀ x, Antitone (H x) := by
    intro x a b hab
    dsimp only [H]
    exact neg_le_neg (hprev (-x) (neg_le_neg hab))
  have hHfix : H (-s) (-s) = -s := by simp only [H,neg_neg,hfix]
  have hHlo : ∀ t, t < -s → t < H t t := by
    intro t ht
    have hh := hhi (-t) (by linarith)
    dsimp only [H]
    linarith
  have hHhi : ∀ t, -s < t → H t t < t := by
    intro t ht
    have hh := hlo (-t) (by linarith)
    dsimp only [H]
    linarith
  have hvrec : ∀ n, -u (n+2) = H (-u (n+1)) (-u n) := by
    intro n
    simp only [H,neg_neg,hrec]
  have hvbdd : BddAbove (range (fun n => -u n)) := by
    obtain ⟨b,hb⟩ := hbdd
    exact ⟨-b,by rintro _ ⟨n,rfl⟩; exact neg_le_neg (hb (mem_range_self n))⟩
  have hh := above_converges hH hHp hHfix hHlo hHhi hvrec hvbdd
    (fun n => neg_le_neg (hside n))
  have hh' := hh.neg
  simpa only [neg_neg] using hh'

/-- An eventually one-sided bounded orbit of a restoring negative-lag map converges. -/
theorem eventually_one_sided_converges {F : ℝ → ℝ → ℝ} {s : ℝ} {u : ℕ → ℝ}
    (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hprev : ∀ x, Antitone (F x)) (hfix : F s s = s)
    (hlo : ∀ t, t < s → t < F t t)
    (hhi : ∀ t, s < t → F t t < t)
    (hrec : ∀ n, u (n+2) = F (u (n+1)) (u n))
    (hup : BddAbove (range u)) (hdown : BddBelow (range u))
    (hside : (∃ N, ∀ n, N ≤ n → s ≤ u n) ∨ (∃ N, ∀ n, N ≤ n → u n ≤ s)) :
    Tendsto u atTop (𝓝 s) := by
  rcases hside with ⟨N,hN⟩ | ⟨N,hN⟩
  · have hvrec : ∀ n, u (N+(n+2)) = F (u (N+(n+1))) (u (N+n)) := by
      intro n
      simpa only [Nat.add_assoc] using hrec (N+n)
    have hvbdd : BddAbove (range (fun n => u (N+n))) :=
      hup.mono (by rintro _ ⟨n,rfl⟩; exact mem_range_self (N+n))
    have hh := above_converges hF hprev hfix hlo hhi hvrec hvbdd
      (fun n => hN (N+n) (by omega))
    apply (tendsto_add_atTop_iff_nat (f:=u) N).1
    simpa only [Nat.add_comm] using hh
  · have hvrec : ∀ n, u (N+(n+2)) = F (u (N+(n+1))) (u (N+n)) := by
      intro n
      simpa only [Nat.add_assoc] using hrec (N+n)
    have hvbdd : BddBelow (range (fun n => u (N+n))) :=
      hdown.mono (by rintro _ ⟨n,rfl⟩; exact mem_range_self (N+n))
    have hh := below_converges hF hprev hfix hlo hhi hvrec hvbdd
      (fun n => hN (N+n) (by omega))
    apply (tendsto_add_atTop_iff_nat (f:=u) N).1
    simpa only [Nat.add_comm] using hh

#print axioms eventually_one_sided_converges
end
end BDRS.OneSided
