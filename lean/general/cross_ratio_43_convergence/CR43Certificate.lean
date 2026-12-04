import CR43Cover
import CR43Main
import CertData
import ChunkAn0
import ChunkAn1
import ChunkAp0
import ChunkAp1
import ChunkAp10
import ChunkAp11
import ChunkAp12
import ChunkAp13
import ChunkAp14
import ChunkAp15
import ChunkAp16
import ChunkAp17
import ChunkAp18
import ChunkAp19
import ChunkAp2
import ChunkAp20
import ChunkAp21
import ChunkAp22
import ChunkAp23
import ChunkAp24
import ChunkAp25
import ChunkAp26
import ChunkAp27
import ChunkAp28
import ChunkAp29
import ChunkAp3
import ChunkAp4
import ChunkAp5
import ChunkAp6
import ChunkAp7
import ChunkAp8
import ChunkAp9
import ChunkBn0
import ChunkBp0
import ChunkBp1
import ChunkBp10
import ChunkBp11
import ChunkBp12
import ChunkBp13
import ChunkBp14
import ChunkBp15
import ChunkBp16
import ChunkBp17
import ChunkBp18
import ChunkBp19
import ChunkBp2
import ChunkBp20
import ChunkBp21
import ChunkBp22
import ChunkBp23
import ChunkBp24
import ChunkBp25
import ChunkBp26
import ChunkBp27
import ChunkBp28
import ChunkBp29
import ChunkBp3
import ChunkBp30
import ChunkBp31
import ChunkBp32
import ChunkBp4
import ChunkBp5
import ChunkBp6
import ChunkBp7
import ChunkBp8
import ChunkBp9

/-!
# The certified scalar inequality and the convergence theorem

The plan trees and deferred cell lists are checked by the kernel here; the deferred cells
are checked by the kernel in the certificate modules. Together they give `ScalarIneq`, and
with it convergence of BDRS for every positive matrix whose cross-ratios are at most 43.
-/

namespace BDRS.CR43.Checker
set_option maxRecDepth 100000

theorem planOKBn : coverPlan false (-1) planBn root = true := by decide +kernel

theorem deferredBn : deferred planBn root = cellsBn := by decide +kernel

theorem cellsOKBn : cellsBn.all (cover false (-1) 80) = true := by
  simp only [cellsBn, List.all_append, chunkBn_0, Bool.and_self]

def certBn : ChartCert false (-1) :=
  ⟨planBn, cellsBn, planOKBn, deferredBn, cellsOKBn⟩

theorem planOKBp : coverPlan false (1) planBp root = true := by decide +kernel

theorem deferredBp : deferred planBp root = cellsBp := by decide +kernel

theorem cellsOKBp : cellsBp.all (cover false (1) 80) = true := by
  simp only [cellsBp, List.all_append, chunkBp_0, chunkBp_1, chunkBp_2, chunkBp_3, chunkBp_4, chunkBp_5, chunkBp_6, chunkBp_7, chunkBp_8, chunkBp_9, chunkBp_10, chunkBp_11, chunkBp_12, chunkBp_13, chunkBp_14, chunkBp_15, chunkBp_16, chunkBp_17, chunkBp_18, chunkBp_19, chunkBp_20, chunkBp_21, chunkBp_22, chunkBp_23, chunkBp_24, chunkBp_25, chunkBp_26, chunkBp_27, chunkBp_28, chunkBp_29, chunkBp_30, chunkBp_31, chunkBp_32, Bool.and_self]

def certBp : ChartCert false (1) :=
  ⟨planBp, cellsBp, planOKBp, deferredBp, cellsOKBp⟩

theorem planOKAn : coverPlan true (-1) planAn root = true := by decide +kernel

theorem deferredAn : deferred planAn root = cellsAn := by decide +kernel

theorem cellsOKAn : cellsAn.all (cover true (-1) 80) = true := by
  simp only [cellsAn, List.all_append, chunkAn_0, chunkAn_1, Bool.and_self]

def certAn : ChartCert true (-1) :=
  ⟨planAn, cellsAn, planOKAn, deferredAn, cellsOKAn⟩

theorem planOKAp : coverPlan true (1) planAp root = true := by decide +kernel

theorem deferredAp : deferred planAp root = cellsAp := by decide +kernel

theorem cellsOKAp : cellsAp.all (cover true (1) 80) = true := by
  simp only [cellsAp, List.all_append, chunkAp_0, chunkAp_1, chunkAp_2, chunkAp_3, chunkAp_4, chunkAp_5, chunkAp_6, chunkAp_7, chunkAp_8, chunkAp_9, chunkAp_10, chunkAp_11, chunkAp_12, chunkAp_13, chunkAp_14, chunkAp_15, chunkAp_16, chunkAp_17, chunkAp_18, chunkAp_19, chunkAp_20, chunkAp_21, chunkAp_22, chunkAp_23, chunkAp_24, chunkAp_25, chunkAp_26, chunkAp_27, chunkAp_28, chunkAp_29, Bool.and_self]

def certAp : ChartCert true (1) :=
  ⟨planAp, cellsAp, planOKAp, deferredAp, cellsOKAp⟩

/-- The scalar velocity inequality, certified by kernel-checked interval arithmetic. -/
theorem scalarIneq_certified : BDRS.CR43.ScalarIneq :=
  scalar_of_cert certBn certBp certAn certAp

end BDRS.CR43.Checker

namespace BDRS.CR43
open Filter
open scoped BigOperators Topology

/-- BDRS converges for every positive matrix whose cross-ratios are all at most 43, for all
positive marginals with equal totals and every positive start. -/
theorem cross_ratio_43_bdrs_converges {I J : Type*} [Fintype I] [Fintype J] [Nonempty I]
    [Nonempty J] {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (hK : ∀ i j, 0 < K i j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) :
    ∃ a : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((BDRS.Cycle.bdrsStep r c)^[n] (K, v)).1) atTop
        (𝓝 (fun i j => a i * K i j * b j)) ∧
      (∀ i, ∑ j, a i * K i j * b j = r i) ∧ (∀ j, ∑ i, a i * K i j * b j = c j) :=
  cross_ratio_43_converges_of_scalar Checker.scalarIneq_certified hK hr hc hmass hv hcross

#print axioms cross_ratio_43_bdrs_converges

end BDRS.CR43
