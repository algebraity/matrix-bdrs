import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

namespace BDRS.SixColumnNecessity
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

lemma six_from_divisor {n : ℕ} (hdvd : n∣6) (h2 : ¬n∣2) (h3 : ¬n∣3) : n=6 := by
  have hn : n≤6 := Nat.le_of_dvd (by decide) hdvd
  interval_cases n <;> norm_num at *

/-- Under a sixth-power identity, a point outside all two/three cycles has six distinct iterates. -/
theorem orbit_six_injective (P : Equiv.Perm J) (h6 : P^6=1) (j : J)
    (h2 : (P^2) j≠j) (h3 : (P^3) j≠j) :
    Function.Injective (fun k : Fin 6 => (P^k.val) j) := by
  have hp6 : Function.IsPeriodicPt (P:J → J) 6 j := by
    change (P^6) j=j
    rw [h6]
    rfl
  have hn2 : ¬Function.minimalPeriod (P:J → J) j∣2 := by
    intro hd
    have hh : Function.IsPeriodicPt (P:J → J) 2 j := Function.isPeriodicPt_iff_minimalPeriod_dvd.mpr hd
    exact h2 hh
  have hn3 : ¬Function.minimalPeriod (P:J → J) j∣3 := by
    intro hd
    have hh : Function.IsPeriodicPt (P:J → J) 3 j := Function.isPeriodicPt_iff_minimalPeriod_dvd.mpr hd
    exact h3 hh
  have hmin : Function.minimalPeriod (P:J → J) j=6 := six_from_divisor hp6.minimalPeriod_dvd hn2 hn3
  intro a b hab
  apply Fin.ext
  apply (Function.iterate_eq_iterate_iff_of_lt_minimalPeriod
    (f:=(P:J → J)) (x:=j) (show a.val<Function.minimalPeriod (P:J → J) j by rw [hmin]; exact a.isLt)
    (show b.val<Function.minimalPeriod (P:J → J) j by rw [hmin]; exact b.isLt)).mp
  exact hab

theorem six_columns_of_nonshort_orbit (P : Equiv.Perm J) (h6 : P^6=1) (j : J)
    (h2 : (P^2) j≠j) (h3 : (P^3) j≠j) : 6≤Fintype.card J := by
  simpa only [Fintype.card_fin] using Fintype.card_le_of_injective
    (fun k : Fin 6 => (P^k.val) j) (orbit_six_injective P h6 j h2 h3)

#print axioms orbit_six_injective
end
end BDRS.SixColumnNecessity
