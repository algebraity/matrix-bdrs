import HankelAlgebra

namespace BDRS.GlobalArc.Correlation
open BDRS.ConditionalMoments
noncomputable section
set_option maxHeartbeats 0

def mobiusDen (sigma q : ℝ) : ℝ := sigma-(sigma-1)*q

lemma mobiusDen_pos {sigma q : ℝ} (hs : 0<sigma) (hq : 0≤q) (hq1 : q≤1) :
    0<mobiusDen sigma q := by
  unfold mobiusDen
  rcases le_total sigma 1 with h|h
  · have hp:=mul_nonneg (sub_nonneg.2 h) hq
    nlinarith
  · have hp:=mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 hq1)
    nlinarith

theorem covariance_minor_residual (sigma : ℝ) (m : ℕ → ℝ) :
    (m 2-m 1*(sigma*m 1-(sigma-1)*m 2))-sigma*minor m 0=
      -m 2*(sigma*m 0-(sigma-1)*m 1-1) := by
  unfold minor
  norm_num
  ring

theorem correlation_hankel_residual (sigma : ℝ) (m : ℕ → ℝ) :
    (((sigma*m 2-(sigma-1)*m 3)-(sigma*m 1-(sigma-1)*m 2)^2)*
        (m 3-m 1*(sigma*m 2-(sigma-1)*m 3))-
      (m 2-m 1*(sigma*m 1-(sigma-1)*m 2))*
        ((sigma*m 3-(sigma-1)*m 4)-
          (sigma*m 1-(sigma-1)*m 2)*(sigma*m 2-(sigma-1)*m 3)))-
      sigma*(sigma-1)*hankel m=
        -(sigma-1)*(m 2*m 4-(m 3)^2)*(sigma*m 0-(sigma-1)*m 1-1) := by
  unfold hankel
  ring

theorem covariance_minor_of_mass {sigma : ℝ} {m : ℕ → ℝ}
    (hm : sigma*m 0-(sigma-1)*m 1=1) :
    m 2-m 1*(sigma*m 1-(sigma-1)*m 2)=sigma*minor m 0 := by
  have hh:=covariance_minor_residual sigma m
  rw [hm,sub_self,mul_zero] at hh
  linarith

theorem correlation_hankel_of_mass {sigma : ℝ} {m : ℕ → ℝ}
    (hm : sigma*m 0-(sigma-1)*m 1=1) :
    ((sigma*m 2-(sigma-1)*m 3)-(sigma*m 1-(sigma-1)*m 2)^2)*
        (m 3-m 1*(sigma*m 2-(sigma-1)*m 3))-
      (m 2-m 1*(sigma*m 1-(sigma-1)*m 2))*
        ((sigma*m 3-(sigma-1)*m 4)-
          (sigma*m 1-(sigma-1)*m 2)*(sigma*m 2-(sigma-1)*m 3))=
      sigma*(sigma-1)*hankel m := by
  have hh:=correlation_hankel_residual sigma m
  rw [hm,sub_self,mul_zero] at hh
  linarith

#print axioms covariance_minor_of_mass
#print axioms correlation_hankel_of_mass
end
end BDRS.GlobalArc.Correlation
