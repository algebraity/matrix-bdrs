import NormalizedNewton12
import RowMinorBounds

namespace BDRS.CompactModel12
open BDRS.RationalRoot BDRS.RationalNewtonCertificate12 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

def rowOffset : Fin 2 → ℕ := ![0,6]
def rowId (i : R) : Fin 12 := ⟨rowOffset i.1+i.2.val,by
  rcases i with ⟨l,s⟩
  change rowOffset l+s.val<12
  have hb : rowOffset l+periodLength (periods l)≤12 := by
    fin_cases l <;> norm_num [rowOffset,periods,periodLength]
  have hs := s.isLt
  omega⟩
def centerKernel (i : R) (j : Fin 6) : ℝ :=
  seedCenter i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)
def minorColumn : Fin 12 → Fin 12 → Fin 6 := ![![0,1,1,1,1,1,1,1,1,1,1,1],![1,0,1,1,1,1,1,1,1,1,1,1],![1,1,0,1,1,1,1,1,1,1,1,1],![1,1,1,0,1,1,1,1,1,1,1,1],![1,1,1,1,0,1,1,1,1,1,1,1],![1,1,1,1,1,0,1,1,1,1,1,1],![1,1,1,1,1,1,0,1,1,1,1,1],![1,1,1,1,1,1,1,0,1,1,1,1],![1,1,1,1,1,1,1,1,0,1,1,1],![1,1,1,1,1,1,1,1,1,0,1,1],![1,1,1,1,1,1,1,1,1,1,0,1],![1,1,1,1,1,1,1,1,1,1,1,0]]

def seedCenterQ : Fin 2 → Fin 6 → ℚ := ![![1,(1234777188745515601340043406018215637669/10000000000000000000000000000000000000000000),(1980351180377040346356757216276321839483/50000000000000000000000000000000000000000000),(2259953042035237265982862461277508009993/50000000000000000000000000000000),(3118982378242163888138068597202836040337/1000000000000000000000),(4711793278027415809686478848690879957221/5000000000000000000000000000000000000)],![1,(3228505236975574852210148973015271508689/1000000000000000000000000000000000000000),(1501006439544715160805575894857847821307/500000000000000000000000000000000000000000),(2181694633402544791279379461245114780387/100000000000000000000000000000000000),(1001650814918484656738910483734039389879/10000000000000000000000000000000),(223637395387019321746781435404508656141/500000000000000000000000000)]]
def radiusQ : ℚ := 1/10^20
def centerKernelQ (i : R) (j : Fin 6) : ℚ :=
  seedCenterQ i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)
lemma seedCenter_cast (l : Fin 2) (j : Fin 6) : (seedCenterQ l j:ℝ)=seedCenter l j := by
  fin_cases l <;> fin_cases j <;> norm_num [seedCenterQ,seedCenter]
lemma centerKernel_cast (i : R) (j : Fin 6) : (centerKernelQ i j:ℝ)=centerKernel i j :=
  seedCenter_cast _ _
lemma radius_cast : (radiusQ:ℝ)=radius := by norm_num [radiusQ,radius]
lemma rational_minor_gap : ∀ i k : R, i≠k →
    let j := minorColumn (rowId i) (rowId k)
    centerKernelQ i j*centerKernelQ k 0*(1+radiusQ)^2<centerKernelQ i 0*centerKernelQ k j*(1-radiusQ)^2 ∨
    centerKernelQ i 0*centerKernelQ k j*(1+radiusQ)^2<centerKernelQ i j*centerKernelQ k 0*(1-radiusQ)^2 := by
  decide +kernel
lemma center_minor_gap (i k : R) (hne : i≠k) :
    let j := minorColumn (rowId i) (rowId k)
    centerKernel i j*centerKernel k 0*(1+radius)^2<centerKernel i 0*centerKernel k j*(1-radius)^2 ∨
    centerKernel i 0*centerKernel k j*(1+radius)^2<centerKernel i j*centerKernel k 0*(1-radius)^2 := by
  have hh := rational_minor_gap i k hne
  dsimp only at hh ⊢
  simp only [←centerKernel_cast,←radius_cast]
  exact_mod_cast hh
#print axioms center_minor_gap
end
end BDRS.CompactModel12
