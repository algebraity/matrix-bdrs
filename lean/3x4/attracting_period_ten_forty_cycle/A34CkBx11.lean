import A34EncBx
namespace BDRS.A34
set_option maxRecDepth 100000

theorem BxK132 : runSched BxE132 BxI132 = BxE133 := by decide +kernel
theorem BxK133 : runSched BxE133 BxI133 = BxE134 := by decide +kernel
theorem BxK134 : runSched BxE134 BxI134 = BxE135 := by decide +kernel

end BDRS.A34
