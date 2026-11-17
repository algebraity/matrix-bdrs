import AffineReturnPrefix

namespace BDRS.TropicalCertificate
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 100000
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma operatorPrefix_norm {A : ℕ → E →L[ℝ] E} {B : ℝ} {p : ℕ}
    (hB : 0≤B) (hA : ∀ n,n<p → ‖A n‖≤B) :
    ∀ n,n≤p → ‖operatorPrefix A n‖≤B^n :=by
  intro n
  induction n with
  | zero=>intro _;simpa [operatorPrefix] using ContinuousLinearMap.norm_id_le (𝕜:=ℝ) (E:=E)
  | succ n ih=>
    intro hn
    have hnp : n<p :=by omega
    calc
      ‖operatorPrefix A (n+1)‖≤‖A n‖*‖operatorPrefix A n‖ :=(A n).opNorm_comp_le _
      _≤B*B^n :=mul_le_mul (hA n hnp) (ih (by omega)) (norm_nonneg _) hB
      _=B^(n+1) :=by rw [pow_succ];ring

lemma operatorPrefix_difference {A T : ℕ → E →L[ℝ] E} {B e : ℝ} {p : ℕ}
    (hB : 0≤B) (he : 0≤e) (hA : ∀ n,n<p → ‖A n‖≤B)
    (hT : ∀ n,n<p → ‖T n‖≤B) (hclose : ∀ n,n<p → ‖T n-A n‖≤e) :
    ∀ n,n≤p → ‖operatorPrefix T n-operatorPrefix A n‖≤productError B e n :=by
  intro n
  induction n with
  | zero=>intro _;simp [operatorPrefix,productError]
  | succ n ih=>
    intro hn
    have hnp : n<p :=by omega
    have hi:=ih (by omega)
    have hpa:=operatorPrefix_norm hB hA n (by omega)
    have hid : operatorPrefix T (n+1)-operatorPrefix A (n+1)=
        (T n).comp (operatorPrefix T n-operatorPrefix A n)+
          (T n-A n).comp (operatorPrefix A n) :=by
      ext v
      simp only [operatorPrefix,ContinuousLinearMap.sub_apply,ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.add_apply,map_sub]
      abel
    rw [hid]
    calc
      ‖(T n).comp (operatorPrefix T n-operatorPrefix A n)+(T n-A n).comp (operatorPrefix A n)‖≤
          ‖(T n).comp (operatorPrefix T n-operatorPrefix A n)‖+
            ‖(T n-A n).comp (operatorPrefix A n)‖ :=norm_add_le _ _
      _≤‖T n‖*‖operatorPrefix T n-operatorPrefix A n‖+‖T n-A n‖*‖operatorPrefix A n‖ :=
        add_le_add ((T n).opNorm_comp_le _) ((T n-A n).opNorm_comp_le _)
      _≤B*productError B e n+e*B^n :=add_le_add
        (mul_le_mul (hT n hnp) hi (norm_nonneg _) hB)
        (mul_le_mul (hclose n hnp) hpa (norm_nonneg _) he)
      _=productError B e (n+1) :=rfl

/-- Explicit local derivative data supplement the finite C0/affine certificate. -/
structure DerivativeData (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    extends PrefixData E where
  df : E → E →L[ℝ] E
  derivativeError : ℝ
  derivativeError_nonneg : 0≤derivativeError
  local_derivative : ∀ n,n<toPrefixData.period → ∀ x,
    ‖x-toPrefixData.center n‖≤toPrefixData.phaseRadius → HasFDerivAt toPrefixData.f (df x) x
  local_derivative_norm : ∀ n,n<toPrefixData.period → ∀ x,
    ‖x-toPrefixData.center n‖≤toPrefixData.phaseRadius → ‖df x‖≤toPrefixData.bound
  local_derivative_error : ∀ n,n<toPrefixData.period → ∀ x,
    ‖x-toPrefixData.center n‖≤toPrefixData.phaseRadius → ‖df x-toPrefixData.A n‖≤derivativeError
  derivative_budget : productError toPrefixData.bound derivativeError toPrefixData.period≤1/2

namespace DerivativeData
variable (C : DerivativeData E)

def along (x : E) (n : ℕ) : E →L[ℝ] E:=C.df (C.f^[n] x)
def returnJacobian (x : E) : E →L[ℝ] E:=operatorPrefix (C.along x) C.period

theorem iterate_derivative {x : E} (hx : ‖x-C.center 0‖≤C.radius) :
    ∀ n,n≤C.period → HasFDerivAt (C.f^[n]) (operatorPrefix (C.along x) n) x :=by
  intro n
  induction n with
  | zero=>intro _;simpa [operatorPrefix] using hasFDerivAt_id x (𝕜:=ℝ)
  | succ n ih=>
    intro hn
    have hp : n<C.period :=by omega
    have hd:=C.local_derivative n hp (C.f^[n] x) (C.toPrefixData.prefix_in_phase hx (by omega))
    have hh:=hd.comp x (ih (by omega))
    convert hh using 1
    · funext y
      exact Function.iterate_succ_apply' C.f n y
    · rfl

theorem return_derivative_norm {x : E} (hx : ‖x-C.center 0‖≤C.radius) :
    ‖C.returnJacobian x‖≤(1:ℝ)/2 :=by
  have hnorm : ∀ n,n<C.period → ‖C.along x n‖≤C.bound :=by
    intro n hn
    exact C.local_derivative_norm n hn (C.f^[n] x) (C.toPrefixData.prefix_in_phase hx hn.le)
  have hclose : ∀ n,n<C.period → ‖C.along x n-C.A n‖≤C.derivativeError :=by
    intro n hn
    exact C.local_derivative_error n hn (C.f^[n] x) (C.toPrefixData.prefix_in_phase hx hn.le)
  have hh:=operatorPrefix_difference C.bound_nonneg C.derivativeError_nonneg C.norm_bound
    hnorm hclose C.period le_rfl
  rw [C.zero_return,sub_zero] at hh
  exact hh.trans C.derivative_budget

/-- Convex MVT derives return contraction; it was not an assumed certificate field. -/
theorem return_lipschitz :
    LipschitzOnWith (1/2:NNReal) (C.f^[C.period]) (Metric.closedBall (C.center 0) C.radius) :=by
  apply Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le (f':=C.returnJacobian)
  · intro x hx
    have hx' : ‖x-C.center 0‖≤C.radius :=by simpa only [Metric.mem_closedBall,dist_eq_norm] using hx
    exact (C.iterate_derivative hx' C.period le_rfl).hasFDerivWithinAt
  · intro x hx
    have hx' : ‖x-C.center 0‖≤C.radius :=by simpa only [Metric.mem_closedBall,dist_eq_norm] using hx
    exact_mod_cast C.return_derivative_norm hx'
  · exact convex_closedBall _ _

#print axioms operatorPrefix_difference
#print axioms iterate_derivative
#print axioms return_derivative_norm
#print axioms return_lipschitz
end DerivativeData
end
end BDRS.TropicalCertificate
