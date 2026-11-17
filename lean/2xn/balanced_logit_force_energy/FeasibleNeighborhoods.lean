import FeasibleLogistic

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

lemma secondProbability_G_continuous (a H : ℝ) : Continuous (secondProbability a H) :=
  (continuous_const.sub (logistic_continuous.const_mul a)).div_const (1-a)

lemma secondProbability_H_continuous (a G : ℝ) :
    Continuous (fun H=>secondProbability a H G) :=
  (logistic_continuous.sub continuous_const).div_const (1-a)

lemma feasible_G_nhds {a H G : ℝ} (hf : Feasible a H G) :
    ∀ᶠ g in 𝓝 G,Feasible a H g :=
  (secondProbability_G_continuous a H).continuousAt.eventually (Ioo_mem_nhds hf.1 hf.2)

lemma feasible_H_nhds {a H G : ℝ} (hf : Feasible a H G) :
    ∀ᶠ h in 𝓝 H,Feasible a h G :=
  (secondProbability_H_continuous a G).continuousAt.eventually (Ioo_mem_nhds hf.1 hf.2)

#print axioms feasible_G_nhds
#print axioms feasible_H_nhds
end
end BDRS.BalancedForce
