import A34EncBx
namespace BDRS.A34
set_option maxRecDepth 100000

theorem BxK0 : runSched BxE0 BxI0 = BxE1 := by decide +kernel
theorem BxK1 : runSched BxE1 BxI1 = BxE2 := by decide +kernel
theorem BxK2 : runSched BxE2 BxI2 = BxE3 := by decide +kernel
theorem BxK3 : runSched BxE3 BxI3 = BxE4 := by decide +kernel
theorem BxK4 : runSched BxE4 BxI4 = BxE5 := by decide +kernel
theorem BxK5 : runSched BxE5 BxI5 = BxE6 := by decide +kernel
theorem BxK6 : runSched BxE6 BxI6 = BxE7 := by decide +kernel
theorem BxK7 : runSched BxE7 BxI7 = BxE8 := by decide +kernel
theorem BxK8 : runSched BxE8 BxI8 = BxE9 := by decide +kernel
theorem BxK9 : runSched BxE9 BxI9 = BxE10 := by decide +kernel
theorem BxK10 : runSched BxE10 BxI10 = BxE11 := by decide +kernel
theorem BxK11 : runSched BxE11 BxI11 = BxE12 := by decide +kernel

end BDRS.A34
