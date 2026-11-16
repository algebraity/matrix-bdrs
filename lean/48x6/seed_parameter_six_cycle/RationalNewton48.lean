import OrbitCounterexample

namespace BDRS.RationalNewtonCertificate48
open BDRS.Cycle BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Exact data SHA256: 85d8b1f4995c564715389bfab24fe8bc34363cb7aee0e58d21e0f082d4b441b7
def qdata : Fin 6 → ℝ := ![256,8192,32768,2048,1,4]
def periods : Fin 8 → Fin 4 := ![3,3,3,3,3,3,3,3]
-- Six-entry storage repeats short seeds; actual orbits restrict to their declared length.
def seedCenter : Fin 8 → Fin 6 → ℝ := ![![1,(3118322107872325208373714114235070888229/50000000000000000000000000000000000000),(1271745897693587545849730484751948105473/10000000000000000000000000000000000000),(206568933544492289943269296611127416159/200000000000000000000000000000000000000),(779589673483995207779028526340487690887/12500000000000000000000000000000000000),(39758721898598350072911213774118955319/312500000000000000000000000000000000)],![1,(2090358981868053639153245134786575549761/1000000000000000000000000000000000),(840239365056534164505677974596318180981/50000000000000000000000000000000),(1340368319663500509089367612582804101723/20000000000000000000000000000000),(5380182778193488764895570624995252151699/10000000000000000000000000000000),(1639736544297106253816230043807219660987/25000000000000000000000000000000000)],![1,(1567114021228657688187829620091164868467/25000000000000000000000000000000000000),(1020989887030221522854736378393031699207/1000000000000000000000000000000000000000),(6268424520559776126298656209551686941583/100000000000000000000000000000000000000),(1020989890614717700158270664364183796867/1000000000000000000000000000000000000000),(6269341088943175870100146000426721658453/100000000000000000000000000000000000000)],![1,(500022483578258670048369367239547233329/500000000000000000000000000000000000000),(2001469070371895041035032256227934926231/1000000000000000000000000000000000000000),(16764212541719121355798139218820020657/8000000000000000000000000000000),(1717978757547522325330545814104159492783/100000000000000000000000000000),(1024000724810385462283231311759870171543/1000000000000000000000000000000000000)],![1,(1279548482383304128981349522998963919841/10000000000000000000000000000000000000),(1250005973223131135117921114199032473987/10000000000000000000000000000000000000000),(4198205253814957753415084358266860797/31250000000000000000000000000000),(523940301310458556910703378149895364869/62500000000000000000000000000000),(5243308603023174807299837028678398523109/10000000000000000000000000000000)],![1,2,4,8,16,32],![1,2,16,512,65536,33554432],![1,4,1,8,2,16]]
def seedControl : Fin 8 → Fin 6 → Option (Fin 6) := ![![none,none,none,none,none,none],![none,none,none,none,none,none],![none,none,none,none,none,none],![none,none,none,none,none,none],![none,none,none,some 5,none,none],![none,none,none,none,none,none],![none,none,none,none,none,none],![none,none,none,none,none,none]]
def weightCenter : Fin 8 → ℝ := ![(357406720485271438033334341076174151547/625000000000000000000000000000000000000),(89680908822800291194056433652302225279/500000000000000000000000000000000000000),(1886563418281895480687043127413598482279/10000000000000000000000000000000000000000),(1861068211462656444199790829903149160539/1000000000000000000000000000000000000000000),(1456750488457822806141202085056347739459/25000000000000000000000000000000000000000),(1/1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),(1/1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),(1/1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000)]
def weightControl : Fin 8 → Option (Fin 6) := ![some 2,some 3,some 4,some 0,some 1,none,none,none]
def seeds (t : Fin 6 → ℝ) (l : Fin 8) (j : Fin (periodLength (periods l))) : ℝ :=
  seedCenter l (j.val:Fin 6)*(match seedControl l (j.val:Fin 6) with | none => 1 | some h => t h)
def weights (t : Fin 6 → ℝ) (l : Fin 8) : ℝ :=
  weightCenter l*(match weightControl l with | none => 1 | some h => t h)
def residual (t : Fin 6 → ℝ) (j : Fin 6) : ℝ :=
  (∑ l, weights t l*response periods (seeds t) (z qdata) l j)-target qdata j
def radius : ℝ := (1/100000000000000000000)
def savedZ : Fin 6 → ℝ := ![2048,524288,4194304,(1/4),(1/16),8]
def savedAlpha : ℝ := (1655297/49152)
def savedTarget : Fin 6 → ℝ := ![(65536/1655297),(524288/1655297),(1048576/1655297),(1/1655297),(512/1655297),(16384/1655297)]
def savedColumnFactor : Fin 6 → ℝ := ![8192,32768,2048,1,4,256]
def savedInitialV : Fin 6 → ℝ := ![(1/4),16,2048,(1/4),(1/64),(1/32)]

lemma q_positive : ∀ j, 0<qdata j := by
  intro j; fin_cases j <;> norm_num [qdata]
lemma full_rotation : Function.Injective (fun k : Fin 6 => rot k qdata) := by
  apply rotation_injective_of_two_inequalities <;> norm_num [qdata]
lemma center_positive : ∀ l j, 0<seedCenter l j := by
  intro l j; fin_cases l <;> fin_cases j <;> norm_num [seedCenter]
lemma weight_center_positive : ∀ l, 0<weightCenter l := by
  intro l; fin_cases l <;> norm_num [weightCenter]
lemma weight_center_sum_le_two : (∑ l, weightCenter l)≤2 := by
  norm_num [weightCenter,Fin.sum_univ_succ]
lemma seeds_positive {t : Fin 6 → ℝ} (ht : ∀ h, 0<t h) : ∀ l j, 0<seeds t l j := by
  intro l j
  unfold seeds
  apply mul_pos (center_positive l (j.val:Fin 6))
  cases hctrl : seedControl l (j.val:Fin 6) with
  | none => simp [hctrl]
  | some h => simpa only [hctrl] using ht h
lemma weights_positive {t : Fin 6 → ℝ} (ht : ∀ h, 0<t h) : ∀ l, 0<weights t l := by
  intro l
  unfold weights
  apply mul_pos (weight_center_positive l)
  cases hctrl : weightControl l with
  | none => simp [hctrl]
  | some h => simpa only [hctrl] using ht h
lemma z_matches (j : Fin 6) : z qdata j=savedZ j := by
  fin_cases j <;> norm_num [z,qdata,savedZ]
lemma alpha_matches : alpha qdata=savedAlpha := by
  norm_num [alpha,z,qdata,savedAlpha,Fin.sum_univ_succ]
lemma target_matches (j : Fin 6) : target qdata j=savedTarget j := by
  unfold target; rw [z_matches,alpha_matches]
  fin_cases j <;> norm_num [qdata,savedZ,savedAlpha,savedTarget]
lemma initial_factor_matches (j : Fin 6) : Q qdata 1 j=savedColumnFactor j := by
  fin_cases j <;> norm_num [Q,qdata,savedColumnFactor]
lemma initial_v_matches (j : Fin 6) : initialV qdata j=savedInitialV j := by
  fin_cases j <;> norm_num [initialV,Q,qdata,savedInitialV]
lemma row_count : Fintype.card (Rows periods)=48 := by
  rw [card_rows]; norm_num [periods,periodLength,Fin.sum_univ_succ]
lemma box_positive {t : Fin 6 → ℝ} (ht : ∀ h, |t h-1|≤radius) : ∀ h, 0<t h := by
  intro h; have hh := (abs_le.1 (ht h)).1; norm_num [radius] at hh; linarith

/-- Exact consequence of a real root of the frozen six parameter equations; root existence is separate. -/
theorem real_root_implies_counterexample (t : Fin 6 → ℝ) (ht : ∀ h, 0<t h)
    (hroot : ∀ j, residual t j=0) :
    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  apply positive_real_block_counterexample qdata periods (seeds t) (weights t)
    q_positive full_rotation (seeds_positive ht) (weights_positive ht)
  intro j; have h := hroot j; unfold residual at h; linarith
theorem root_in_box_implies_counterexample (t : Fin 6 → ℝ) (ht : ∀ h, |t h-1|≤radius)
    (hroot : ∀ j, residual t j=0) :
    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) :=
  real_root_implies_counterexample t (box_positive ht) hroot
#print axioms real_root_implies_counterexample
#print axioms root_in_box_implies_counterexample
end
end BDRS.RationalNewtonCertificate48
