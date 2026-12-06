import A34EncCn
namespace BDRS.A34
set_option maxRecDepth 100000

theorem CnK0 : runSched CnE0 CnI0 = CnE1 := by decide +kernel
theorem CnK1 : runSched CnE1 CnI1 = CnE2 := by decide +kernel
theorem CnK2 : runSched CnE2 CnI2 = CnE3 := by decide +kernel
theorem CnK3 : runSched CnE3 CnI3 = CnE4 := by decide +kernel
theorem CnK4 : runSched CnE4 CnI4 = CnE5 := by decide +kernel
theorem CnK5 : runSched CnE5 CnI5 = CnE6 := by decide +kernel
theorem CnK6 : runSched CnE6 CnI6 = CnE7 := by decide +kernel
theorem CnK7 : runSched CnE7 CnI7 = CnE8 := by decide +kernel
theorem CnK8 : runSched CnE8 CnI8 = CnE9 := by decide +kernel
theorem CnK9 : runSched CnE9 CnI9 = CnE10 := by decide +kernel
theorem CnK10 : runSched CnE10 CnI10 = CnE11 := by decide +kernel
theorem CnK11 : runSched CnE11 CnI11 = CnE12 := by decide +kernel

end BDRS.A34
