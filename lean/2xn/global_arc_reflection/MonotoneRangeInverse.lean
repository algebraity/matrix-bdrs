import ArcRealLine
import Mathlib.Topology.OpenPartialHomeomorph.Basic

namespace BDRS.GlobalArc
open Set Filter Topology
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

lemma increasing_range_ordConnected {f : ℝ → ℝ} (hc : Continuous f) :
    OrdConnected (range f) :=by
  simpa only [image_univ] using (isPreconnected_univ.image f hc.continuousOn).ordConnected

lemma increasing_range_open {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f) :
    IsOpen (range f) :=by
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨a,rfl⟩
  apply Filter.mem_of_superset (Ioo_mem_nhds (hm (sub_one_lt a)) (hm (lt_add_one a)))
  intro y hy
  exact intermediate_value_univ (a-1) (a+1) hc ⟨hy.1.le,hy.2.le⟩

def increasingOpenEmbedding {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f) :
    IsOpenEmbedding f where
  toIsEmbedding:=hm.isEmbedding_of_ordConnected (increasing_range_ordConnected hc)
  isOpen_range:=increasing_range_open hm hc

def increasingHomeomorph {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f) :
    OpenPartialHomeomorph ℝ ℝ :=
  (increasingOpenEmbedding hm hc).toOpenPartialHomeomorph f

def increasingInverse {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f) : ℝ → ℝ :=
  (increasingHomeomorph hm hc).symm

lemma increasingInverse_apply {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f) (x : ℝ) :
    increasingInverse hm hc (f x)=x :=by
  exact (increasingOpenEmbedding hm hc).toOpenPartialHomeomorph_left_inv f

lemma apply_increasingInverse {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f)
    {y : ℝ} (hy : y∈range f) : f (increasingInverse hm hc y)=y :=by
  exact (increasingOpenEmbedding hm hc).toOpenPartialHomeomorph_right_inv f hy

lemma increasingInverse_continuousAt {f : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f)
    {y : ℝ} (hy : y∈range f) : ContinuousAt (increasingInverse hm hc) y :=by
  apply (increasingHomeomorph hm hc).symm.continuousAt
  simpa only [increasingHomeomorph,IsOpenEmbedding.toOpenPartialHomeomorph_target,
    OpenPartialHomeomorph.symm_source] using hy

lemma increasingInverse_derivative {f df : ℝ → ℝ} (hm : StrictMono f) (hc : Continuous f)
    (hd : ∀ x,HasDerivAt f (df x) x) (hp : ∀ x,0<df x)
    {y : ℝ} (hy : y∈range f) :
    HasDerivAt (increasingInverse hm hc) ((df (increasingInverse hm hc y))⁻¹) y :=by
  apply (hd _).of_local_left_inverse (increasingInverse_continuousAt hm hc hy)
    (ne_of_gt (hp _))
  filter_upwards [(increasing_range_open hm hc).mem_nhds hy] with z hz
  exact apply_increasingInverse hm hc hz

#print axioms increasing_range_open
#print axioms increasingInverse_derivative
end
end BDRS.GlobalArc
