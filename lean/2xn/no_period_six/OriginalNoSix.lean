import OriginalSixCurve
import NoSixScalar

namespace BDRS.TwoRow.NoSix
open BDRS.Cycle BDRS.TwoRow BDRS.TwoRow.OneSided
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Six-periodic positive scalar histories are constant, with repeated phases allowed. -/
theorem six_periodic_history_constant {k c : J → ℝ} {rho : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hrho : 0<rho)
    {y : ℕ → ℝ} (hy : ∀ n,0<y n)
    (hstep : ∀ n,y (n+2)=scalarMap k c rho (y (n+1)) (y n))
    (hper : ∀ n,y (n+6)=y n) : ∀ n,y n=y 0 := by
  have C : BDRS.DualSixTemporalOrder.Cycle (scalarMap k c rho)
      (y 0) (y 1) (y 2) (y 3) (y 4) (y 5) := by
    refine ⟨hy 0,hy 1,hy 2,hy 3,hy 4,hy 5,?_,?_,?_,?_,?_,?_⟩
    · have hh := hstep 5
      norm_num at hh
      rw [hper 1,hper 0] at hh
      exact hh.symm
    · exact (hstep 0).symm
    · exact (hstep 1).symm
    · exact (hstep 2).symm
    · exact (hstep 3).symm
    · have hh := hstep 4
      norm_num at hh
      rw [hper 0] at hh
      exact hh.symm
  obtain ⟨h01,h02,h03,h04,h05⟩ :=
    scalar_six_cycle_constant hk hc hrho C
  have hsmall : ∀ i : Fin 6,y i.val=y 0 := by
    intro i
    fin_cases i
    · rfl
    · exact h01.symm
    · exact h02.symm
    · exact h03.symm
    · exact h04.symm
    · exact h05.symm
  have hall : ∀ n,y n=y 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n<6
      · exact hsmall ⟨n,hn⟩
      · have hn6 : 6≤n := Nat.le_of_not_gt hn
        have he : n-6+6=n := Nat.sub_add_cancel hn6
        rw [←he,hper (n-6)]
        exact ih (n-6) (by omega)
  exact hall

/-- A six-periodic actual matrix tail of a positive two-row input is constant.
The auxiliary start is arbitrary and need not itself be periodic. -/
theorem original_six_periodic_tail_is_constant
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (N : ℕ)
    (hperiod : ∀ n,((bdrsStep r c)^[N+n+6+1] (K,v)).1=
      ((bdrsStep r c)^[N+n+1] (K,v)).1) :
    ∀ n,((bdrsStep r c)^[N+n+1] (K,v)).1=
      ((bdrsStep r c)^[N+1] (K,v)).1 := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  let y : ℕ → ℝ := fun n => originalScalar K r c v (N+n)
  let k : J → ℝ := fun j => K 0 j/K 1 j
  have hk : ∀ j,0<k j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hy : ∀ n,0<y n := fun n => hx (N+n)
  have hstep : ∀ n,y (n+2)=scalarMap k c (r 0/r 1) (y (n+1)) (y n) := by
    intro n
    simpa only [y,Nat.add_assoc] using hxr (N+n)
  have hper : ∀ n,y (n+6)=y n := by
    intro n
    have hh := hperiod n
    rw [original_matrix_scalar_curve hK hr hc hv (N+n+6),
      original_matrix_scalar_curve hK hr hc hv (N+n)] at hh
    have hh' : scalarMatrix k c (y (n+6))=scalarMatrix k c (y n) := by
      simpa only [y,Nat.add_assoc] using hh
    exact scalarMatrix_injective hk hc (hy (n+6)) (hy n) hh'
  have hall : ∀ n,y n=y 0 :=
    six_periodic_history_constant hk hc (div_pos (hr 0) (hr 1)) hy hstep hper
  intro n
  rw [original_matrix_scalar_curve hK hr hc hv (N+n),
    original_matrix_scalar_curve hK hr hc hv N]
  exact congrArg (scalarMatrix k c) (hall n)

/-- The same conclusion also includes a tail starting at time zero. -/
theorem original_six_periodic_tail_from_any_time_is_constant
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (N : ℕ)
    (hperiod : ∀ n,((bdrsStep r c)^[N+n+6] (K,v)).1=
      ((bdrsStep r c)^[N+n] (K,v)).1) :
    ∀ n,((bdrsStep r c)^[N+n] (K,v)).1=
      ((bdrsStep r c)^[N] (K,v)).1 := by
  have hs : ∀ n,((bdrsStep r c)^[N+n+1] (K,v)).1=
      ((bdrsStep r c)^[N+1] (K,v)).1 :=
    original_six_periodic_tail_is_constant hK hr hc hv N (fun n => by
      convert hperiod (n+1) using 1 <;> congr 2 <;> omega)
  have hb : ((bdrsStep r c)^[N] (K,v)).1=
      ((bdrsStep r c)^[N+1] (K,v)).1 := by
    calc
      _ = ((bdrsStep r c)^[N+6] (K,v)).1 := by simpa using (hperiod 0).symm
      _ = _ := hs 5
  intro n
  cases n with
  | zero => simp
  | succ n => exact (hs n).trans hb.symm

/-- Hence the original positive two-row dynamics has no nonconstant six-periodic tail. -/
theorem no_nonconstant_original_six_tail
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) :
    ¬ ∃ N : ℕ,
      (∀ n,((bdrsStep r c)^[N+n+6+1] (K,v)).1=
        ((bdrsStep r c)^[N+n+1] (K,v)).1) ∧
      (∃ n,((bdrsStep r c)^[N+n+1] (K,v)).1≠
        ((bdrsStep r c)^[N+1] (K,v)).1) := by
  rintro ⟨N,hperiod,n,hn⟩
  exact hn (original_six_periodic_tail_is_constant hK hr hc hv N hperiod n)

#print axioms six_periodic_history_constant
#print axioms original_six_periodic_tail_is_constant
#print axioms original_six_periodic_tail_from_any_time_is_constant
#print axioms no_nonconstant_original_six_tail
end
end BDRS.TwoRow.NoSix
