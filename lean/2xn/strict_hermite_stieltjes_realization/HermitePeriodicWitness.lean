import HermiteResponse
import TwoRowProblemRealization

namespace BDRS.StrictHermite
open Matrix BDRS.Cycle Filter
open scoped BigOperators ComplexOrder Topology
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Strict Hermite feasibility at one periodic word gives a valid original two-row failure.
The period and nonconstancy are premises, not claimed solver outcomes. -/
theorem strict_hermite_periodic_word_realization {R rho : ℝ} {x q d : I → ℝ}
    (hR : 0<R) (hrho : 0<rho) (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB R x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d))
    (a : ℕ → I) {p : ℕ} (hp : 0<p)
    (hphase : ∀ n,
      (x (a (n+2))-rho*x (a n)+2*rho*x (a (n+1)))*q (a (n+1))+
      (x (a n)-x (a (n+1)))*(x (a (n+2))+rho*x (a (n+1)))*d (a (n+1))=rho*R)
    (hperiod : ∀ n, a (n+p)=a n) (hnonconstant : ∃ n m, a n≠a m) :
    ∃ (S : Finset (Option I)) (c : S → ℝ)
      (M : Fin 2 → S → ℝ) (r : Fin 2 → ℝ) (v : S → ℝ),
      S.Nonempty ∧ S.card≤Fintype.card I+1 ∧
      (∀ j, 0<c j) ∧ (∑ j,c j)=R ∧
      (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<v j) ∧
      (∑ i,r i)=R ∧ r 0/r 1=rho ∧
      ¬ ∃ L : Fin 2 → S → ℝ,
        Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  classical
  obtain ⟨S,s,c,hS,hcard,hs,hc,hm,hjets⟩ := positive_finite_interpolation hR hx hxp hB hG
  obtain ⟨j,hj⟩ := hS
  letI : Nonempty S := ⟨⟨j,hj⟩⟩
  let X : ℕ → ℝ := fun n => x (a n)
  have hX : ∀ n, 0<X n := fun n => hxp (a n)
  have hrec : ∀ n, X (n+2)=
      BDRS.TwoRow.scalarMap (fun j => 1/s j) c rho (X (n+1)) (X n) := by
    intro n
    exact (scalar_transition_of_jets hs hc (hX (n+1)) (hX n) hm
      (hjets (a (n+1))).1 (hjets (a (n+1))).2 (hphase n)).symm
  have hper : ∀ n, X (n+p)=X n := by
    intro n
    dsimp [X]
    rw [hperiod]
  have hnc : ∃ n m, X n≠X m := by
    obtain ⟨n,m,hnm⟩ := hnonconstant
    exact ⟨n,m,fun h => hnm (hx h)⟩
  obtain ⟨M,r,v,hM,hr,hv,hmarg,hratio,hbad⟩ :=
    BDRS.TwoRow.scalar_cycle_implies_original_problem_failure
      (fun j => one_div_pos.mpr (hs j)) hc hrho hX hp hrec hper hnc
  refine ⟨S,c,M,r,v,⟨j,hj⟩,hcard,hc,hm,hM,hr,hv,?_,hratio,hbad⟩
  exact hmarg.trans hm

#print axioms strict_hermite_periodic_word_realization
end
end BDRS.StrictHermite
