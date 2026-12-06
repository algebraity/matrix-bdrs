import A34EncCn
namespace BDRS.A34
set_option maxRecDepth 100000

theorem CnK132 : runSched CnE132 CnI132 = CnE133 := by decide +kernel
theorem CnK133 : runSched CnE133 CnI133 = CnE134 := by decide +kernel
theorem CnK134 : runSched CnE134 CnI134 = CnE135 := by decide +kernel

end BDRS.A34
