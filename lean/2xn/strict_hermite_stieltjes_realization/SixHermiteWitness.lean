import CholeskyPositive

namespace BDRS.StrictHermite
open Matrix BDRS.Cycle Filter
open scoped BigOperators ComplexOrder Topology
noncomputable section
set_option maxHeartbeats 0

/-- The actual predecessor and successor used by the six-state Hermite query. -/
def sixPrev (i : Fin 6) : Fin 6 := phaseIndex (by decide) (i.val+5)
def sixNext (i : Fin 6) : Fin 6 := phaseIndex (by decide) (i.val+1)

/-- The finite phase equations have the same orientation as the strict six-word query.
Matrix positivity is explicit; `cholesky_posDef` supplies it from positive-diagonal factors. -/
theorem six_strict_hermite_witness {rho : ℝ} {x q d : Fin 6 → ℝ}
    (hrho : 0<rho) (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB 1 x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d))
    (hphase : ∀ i : Fin 6,
      (x (sixNext i)-rho*x (sixPrev i)+2*rho*x i)*q i+
      (x (sixPrev i)-x i)*(x (sixNext i)+rho*x i)*d i=rho) :
    ∃ (S : Finset (Option (Fin 6))) (c : S → ℝ)
      (M : Fin 2 → S → ℝ) (r : Fin 2 → ℝ) (v : S → ℝ),
      S.Nonempty ∧ S.card≤7 ∧
      (∀ j, 0<c j) ∧ (∑ j,c j)=1 ∧
      (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<v j) ∧
      (∑ i,r i)=1 ∧ r 0/r 1=rho ∧
      ¬ ∃ L : Fin 2 → S → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  apply finite_strict_hermite_witness (by decide) (by norm_num) hrho hx hxp hB hG
  · intro i
    have hh := hphase (phaseIndex (by decide) (i.val+1))
    fin_cases i <;> simpa [sixPrev,sixNext,phaseIndex] using hh
  · exact ⟨0,1,by decide⟩

#print axioms six_strict_hermite_witness
end
end BDRS.StrictHermite
