import ReducedFourThreeTaylorCheck0
import ReducedFourThreeTaylorCheck1
import ReducedFourThreeTaylorCheck2
import ReducedFourThreeTaylorCheck3
import ReducedFourThreeTaylorCheck4
import ReducedFourThreeTaylorCheck5
import ReducedFourThreeTaylorCheck6
import ReducedFourThreeTaylorCheck7
import ReducedFourThreeTaylorCheck8
import ReducedFourThreeTaylorCheck9
import ReducedFourThreeTaylorCheck10
import ReducedFourThreeTaylorBasinCore

namespace BDRS.ReducedFourThree
open Taylor
set_option maxHeartbeats 0
set_option maxRecDepth 200000

def taylorData : TaylorBasinData where
  periods := basinPeriods
  radiusNum := basinRadiusNum
  radiusDen := basinRadiusDen
  degree := basinDegree
  poly := ![taylorPoly0, taylorPoly1, taylorPoly2, taylorPoly3, taylorPoly4, taylorPoly5, taylorPoly6, taylorPoly7, taylorPoly8, taylorPoly9, taylorPoly10, taylorPoly11, taylorPoly12, taylorPoly13, taylorPoly14, taylorPoly15, taylorPoly16, taylorPoly17, taylorPoly18, taylorPoly19, taylorPoly20, taylorPoly21, taylorPoly22, taylorPoly23, taylorPoly24, taylorPoly25, taylorPoly26, taylorPoly27, taylorPoly28, taylorPoly29, taylorPoly30, taylorPoly31, taylorPoly32, taylorPoly33, taylorPoly34, taylorPoly35, taylorPoly36, taylorPoly37, taylorPoly38, taylorPoly39, taylorPoly40, taylorPoly41, taylorPoly42, taylorPoly43, taylorPoly44]
  phaseError := taylorErrors
  defect := taylorDefects
  stepError := ![taylorLocalError0, taylorLocalError1, taylorLocalError2, taylorLocalError3, taylorLocalError4, taylorLocalError5, taylorLocalError6, taylorLocalError7, taylorLocalError8, taylorLocalError9, taylorLocalError10, taylorLocalError11, taylorLocalError12, taylorLocalError13, taylorLocalError14, taylorLocalError15, taylorLocalError16, taylorLocalError17, taylorLocalError18, taylorLocalError19, taylorLocalError20, taylorLocalError21, taylorLocalError22, taylorLocalError23, taylorLocalError24, taylorLocalError25, taylorLocalError26, taylorLocalError27, taylorLocalError28, taylorLocalError29, taylorLocalError30, taylorLocalError31, taylorLocalError32, taylorLocalError33, taylorLocalError34, taylorLocalError35, taylorLocalError36, taylorLocalError37, taylorLocalError38, taylorLocalError39, taylorLocalError40, taylorLocalError41, taylorLocalError42, taylorLocalError43]
  terminal := terminalPolynomial
  orthantCap := terminalOrthantCap
  bound := basinBoundNum

theorem taylorData_checked : taylorData.Checked := by
  constructor
  case phase =>
    intro t
    fin_cases t
    · exact taylor_phase_0
    · exact taylor_phase_1
    · exact taylor_phase_2
    · exact taylor_phase_3
    · exact taylor_phase_4
    · exact taylor_phase_5
    · exact taylor_phase_6
    · exact taylor_phase_7
    · exact taylor_phase_8
    · exact taylor_phase_9
    · exact taylor_phase_10
    · exact taylor_phase_11
    · exact taylor_phase_12
    · exact taylor_phase_13
    · exact taylor_phase_14
    · exact taylor_phase_15
    · exact taylor_phase_16
    · exact taylor_phase_17
    · exact taylor_phase_18
    · exact taylor_phase_19
    · exact taylor_phase_20
    · exact taylor_phase_21
    · exact taylor_phase_22
    · exact taylor_phase_23
    · exact taylor_phase_24
    · exact taylor_phase_25
    · exact taylor_phase_26
    · exact taylor_phase_27
    · exact taylor_phase_28
    · exact taylor_phase_29
    · exact taylor_phase_30
    · exact taylor_phase_31
    · exact taylor_phase_32
    · exact taylor_phase_33
    · exact taylor_phase_34
    · exact taylor_phase_35
    · exact taylor_phase_36
    · exact taylor_phase_37
    · exact taylor_phase_38
    · exact taylor_phase_39
    · exact taylor_phase_40
    · exact taylor_phase_41
    · exact taylor_phase_42
    · exact taylor_phase_43
  case stepDefect => native_decide
  case error =>
    intro n
    fin_cases n <;> native_decide
  case phaseCap => native_decide
  case terminalCheck => native_decide
  case orthants => native_decide
  case terminalBound => native_decide
  all_goals decide +kernel

end BDRS.ReducedFourThree
