import CompactRaw5

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma collect_0 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 0=unshiftedCoefficients t 0 := by
  change (1*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 3)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1)=(0+t*(0+t*(0+t*(0+t*(0+t*(0+t*(0+t*((-34544421961728)+t*(137438953472+t*(67108864))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_0

lemma collect_1 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 1=unshiftedCoefficients t 1 := by
  change (1*(2*(V t) 0 + (V t) 1 + (V t) 2)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 2)^1 + 1*((V t) 0 + (V t) 1 + 2*(V t) 3)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^2 + 1*((V t) 0 + 2*(V t) 2 + (V t) 3)*((Z t) 0)^1*((Z t) 2)^2*((Z t) 3)^1 + 1*(2*(V t) 1 + (V t) 2 + (V t) 3)*((Z t) 1)^2*((Z t) 2)^1*((Z t) 3)^1)=(0+t*(0+t*(0+t*(0+t*((-271957329182720)+t*(2130303778816+t*(1073741824+t*(329853488332800+t*(66112431587328+t*((-1992294400)+t*(25165824)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_1

lemma collect_2 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 2=unshiftedCoefficients t 2 := by
  change (1*(2*(V t) 0 + (V t) 1 + (V t) 3)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 3)^1 + 1*((V t) 0 + 2*(V t) 1 + (V t) 2)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 2)^1 + 1*((V t) 0 + (V t) 2 + 2*(V t) 3)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^2 + 1*((V t) 1 + 2*(V t) 2 + (V t) 3)*((Z t) 1)^1*((Z t) 2)^2*((Z t) 3)^1)=(0+t*(0+t*(0+t*(0+t*(0+t*((-68135361183744)+t*((-28823257088)+t*(1342177280+t*(73117523771392+t*(81604378624+t*(17179869184)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_2

lemma collect_3 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 3=unshiftedCoefficients t 3 := by
  change (1*(2*(V t) 0 + (V t) 2 + (V t) 3)*((Z t) 0)^2*((Z t) 2)^1*((Z t) 3)^1 + 1*((V t) 0 + 2*(V t) 1 + (V t) 3)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 3)^1 + 1*((V t) 0 + (V t) 1 + 2*(V t) 2)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^2 + 1*((V t) 1 + (V t) 2 + 2*(V t) 3)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^2)=(0+t*(0+t*(0+t*(0+t*(0+t*(1147890139398144+t*(134793253617664+t*(585357066240+t*(520093696+t*(131072+t*((-4386772221952)+t*(1073741824))))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_3

lemma collect_4 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 4=unshiftedCoefficients t 4 := by
  change (1*(2*(V t) 0 + (V t) 1 + (V t) 3)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 3)^1 + 1*(2*(V t) 0 + 2*(V t) 2)*((Z t) 0)^2*((Z t) 2)^2 + 1*((V t) 0 + 2*(V t) 1 + (V t) 2)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 2)^1 + 1*((V t) 0 + (V t) 2 + 2*(V t) 3)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^2 + 1*(2*(V t) 1 + 2*(V t) 3)*((Z t) 1)^2*((Z t) 3)^2 + 1*((V t) 1 + 2*(V t) 2 + (V t) 3)*((Z t) 1)^1*((Z t) 2)^2*((Z t) 3)^1)=(0+t*(0+t*(0+t*(0+t*(4890627720347648+t*(1057764545658880+t*(520932556800+t*(1342177280+t*(73117523771392+t*(81604378624+t*(20971520)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_4

lemma collect_5 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 5=unshiftedCoefficients t 5 := by
  change (1*(3*(V t) 0 + (V t) 1)*((Z t) 0)^3*((Z t) 1)^1 + 2*(2*(V t) 0 + (V t) 2 + (V t) 3)*((Z t) 0)^2*((Z t) 2)^1*((Z t) 3)^1 + 2*((V t) 0 + 2*(V t) 1 + (V t) 3)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 3)^1 + 2*((V t) 0 + (V t) 1 + 2*(V t) 2)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^2 + 1*((V t) 0 + 3*(V t) 3)*((Z t) 0)^1*((Z t) 3)^3 + 1*(3*(V t) 1 + (V t) 2)*((Z t) 1)^3*((Z t) 2)^1 + 2*((V t) 1 + (V t) 2 + 2*(V t) 3)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^2 + 1*(3*(V t) 2 + (V t) 3)*((Z t) 2)^3*((Z t) 3)^1)=(0+t*(0+t*((-536286796447744)+t*(6184752906240+t*(3221225472+t*(2295780278796288+t*(269586507235328+t*(1170714132480+t*(236617728+t*(58823872413696+t*(1946693926912+t*(4294967296))))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_5

lemma collect_6 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 6=unshiftedCoefficients t 6 := by
  change (1*(3*(V t) 0 + (V t) 2)*((Z t) 0)^3*((Z t) 2)^1 + 1*(2*(V t) 0 + 2*(V t) 1)*((Z t) 0)^2*((Z t) 1)^2 + 1*(2*(V t) 0 + 2*(V t) 3)*((Z t) 0)^2*((Z t) 3)^2 + 4*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 3)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1 + 1*((V t) 0 + 3*(V t) 2)*((Z t) 0)^1*((Z t) 2)^3 + 1*(3*(V t) 1 + (V t) 3)*((Z t) 1)^3*((Z t) 3)^1 + 1*(2*(V t) 1 + 2*(V t) 2)*((Z t) 1)^2*((Z t) 2)^2 + 1*((V t) 1 + 3*(V t) 3)*((Z t) 1)^1*((Z t) 3)^3 + 1*(2*(V t) 2 + 2*(V t) 3)*((Z t) 2)^2*((Z t) 3)^2)=(0+t*(0+t*(13686720742555648+t*(3236962232172544+t*(568277860352+t*(4026531840+t*(1737228373983232+t*(244452358619136+t*(447582568448+t*(134512640+t*(6047313952768+t*(536870912))))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_6

lemma collect_7 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 7=unshiftedCoefficients t 7 := by
  change (1*(2*(V t) 0 + 2*(V t) 1)*((Z t) 0)^2*((Z t) 1)^2 + 1*(2*(V t) 0 + 2*(V t) 3)*((Z t) 0)^2*((Z t) 3)^2 + 2*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 3)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1 + 1*(2*(V t) 1 + 2*(V t) 2)*((Z t) 1)^2*((Z t) 2)^2 + 1*(2*(V t) 2 + 2*(V t) 3)*((Z t) 2)^2*((Z t) 3)^2)=(0+t*(0+t*(0+t*(0+t*((-1080989581312)+t*(4026531840+t*(268280839274496+t*((-3118146256896)+t*(35265708032+t*(201326592+t*(6047313952768+t*(1099511627776))))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_7

lemma collect_8 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 8=unshiftedCoefficients t 8 := by
  change (1*(3*(V t) 0 + (V t) 3)*((Z t) 0)^3*((Z t) 3)^1 + 2*(2*(V t) 0 + (V t) 1 + (V t) 2)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 2)^1 + 1*((V t) 0 + 3*(V t) 1)*((Z t) 0)^1*((Z t) 1)^3 + 2*((V t) 0 + (V t) 1 + 2*(V t) 3)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^2 + 2*((V t) 0 + 2*(V t) 2 + (V t) 3)*((Z t) 0)^1*((Z t) 2)^2*((Z t) 3)^1 + 2*(2*(V t) 1 + (V t) 2 + (V t) 3)*((Z t) 1)^2*((Z t) 2)^1*((Z t) 3)^1 + 1*((V t) 1 + 3*(V t) 2)*((Z t) 1)^1*((Z t) 2)^3 + 1*((V t) 2 + 3*(V t) 3)*((Z t) 2)^1*((Z t) 3)^3)=(0+t*(0+t*(0+t*(3272146604261376+t*(247733713633280+t*(4672924418048+t*(547618816+t*(659706978631680+t*(62328565400576+t*(47555018752+t*(50331648+t*(343597383680+t*(137438953472)))))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_8

lemma collect_10 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 10=unshiftedCoefficients t 10 := by
  change (1*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1)=(0+t*(0+t*(0+t*(0+t*(0+t*((-34510062223360)+t*(69007239544832+t*(17624465408000+t*((-4373870542848)+t*(1073741824))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_10

lemma collect_11 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 11=unshiftedCoefficients t 11 := by
  change (1*(2*(V t) 0 + (V t) 1 + (V t) 4)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 2 + (V t) 4)*((Z t) 0)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^2*((Z t) 4)^1 + 1*((V t) 0 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 2 + (V t) 4)*((Z t) 1)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 3 + (V t) 4)*((Z t) 1)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(2*(V t) 2 + (V t) 3 + (V t) 4)*((Z t) 2)^2*((Z t) 3)^1*((Z t) 4)^1)=(0+t*(0+t*(0+t*(1115007869779968+t*(273194279763968+t*(313073319542784+t*(143774030233600+t*(34632724643840+t*(7978493149184+t*(4831838208))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_11

lemma collect_12 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 12=unshiftedCoefficients t 12 := by
  change (1*(2*(V t) 0 + (V t) 1 + (V t) 4)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 3 + (V t) 4)*((Z t) 0)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 1 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 2 + (V t) 4)*((Z t) 1)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 2 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^2*((Z t) 4)^1 + 1*((V t) 1 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*(2*(V t) 2 + (V t) 3 + (V t) 4)*((Z t) 2)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 2 + 2*(V t) 3 + (V t) 4)*((Z t) 2)^1*((Z t) 3)^2*((Z t) 4)^1)=(0+t*(0+t*(0+t*((-68066641707008)+t*(277592326275072+t*(31324773548032+t*(69041850941440+t*(17104963239936+t*(8004233592832+t*(1996086050816+t*(137438953472)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_12

lemma collect_13 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 13=unshiftedCoefficients t 13 := by
  change (1*(2*(V t) 0 + (V t) 2 + (V t) 4)*((Z t) 0)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 3 + (V t) 4)*((Z t) 0)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 1 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^1 + 1*((V t) 0 + (V t) 1 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^2*((Z t) 4)^1 + 1*((V t) 0 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 3 + (V t) 4)*((Z t) 1)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 2 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^2*((Z t) 4)^1 + 1*((V t) 1 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*((V t) 2 + 2*(V t) 3 + (V t) 4)*((Z t) 2)^1*((Z t) 3)^2*((Z t) 4)^1)=(0+t*(0+t*(0+t*(1183074511486976+t*(549755813888000+t*(378907618443264+t*(143808641630208+t*(165423480832+t*((-4382431117312)+t*((-203474075648)+t*(137438953472)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_13

lemma collect_14 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 14=unshiftedCoefficients t 14 := by
  change (1*(3*(V t) 0 + (V t) 4)*((Z t) 0)^3*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 1 + (V t) 4)*((Z t) 0)^2*((Z t) 1)^1*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 2 + (V t) 4)*((Z t) 0)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*(2*(V t) 0 + (V t) 3 + (V t) 4)*((Z t) 0)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 1 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^2*((Z t) 4)^1 + 2*((V t) 0 + (V t) 1 + (V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^1 + 2*((V t) 0 + (V t) 1 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 2 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^2*((Z t) 4)^1 + 2*((V t) 0 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 0 + 2*(V t) 3 + (V t) 4)*((Z t) 0)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(3*(V t) 1 + (V t) 4)*((Z t) 1)^3*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 2 + (V t) 4)*((Z t) 1)^2*((Z t) 2)^1*((Z t) 4)^1 + 1*(2*(V t) 1 + (V t) 3 + (V t) 4)*((Z t) 1)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 2 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^2*((Z t) 4)^1 + 2*((V t) 1 + (V t) 2 + (V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 1 + 2*(V t) 3 + (V t) 4)*((Z t) 1)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(3*(V t) 2 + (V t) 4)*((Z t) 2)^3*((Z t) 4)^1 + 1*(2*(V t) 2 + (V t) 3 + (V t) 4)*((Z t) 2)^2*((Z t) 3)^1*((Z t) 4)^1 + 1*((V t) 2 + 2*(V t) 3 + (V t) 4)*((Z t) 2)^1*((Z t) 3)^2*((Z t) 4)^1 + 1*(3*(V t) 3 + (V t) 4)*((Z t) 3)^3*((Z t) 4)^1)=(0+t*(3342515348439040+t*(791648371998720+t*(1115420186640384+t*(550271209963520+t*(344397824655360+t*(212815881175040+t*(86440633925632+t*(10210282307584+t*(899258777600+t*(68719476736)))))))))))
  norm_num [V,Z]
  ring
#print axioms collect_14

lemma collect_15 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 15=unshiftedCoefficients t 15 := by
  change (1*((V t) 0 + (V t) 1 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 4)^2 + 1*((V t) 0 + (V t) 2 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 4)^2 + 1*((V t) 0 + (V t) 3 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*((V t) 1 + (V t) 2 + 2*(V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^2 + 1*((V t) 1 + (V t) 3 + 2*(V t) 4)*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*((V t) 2 + (V t) 3 + 2*(V t) 4)*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^2)=(0+t*(0+t*(0+t*(0+t*(73276437037056+t*(35766340157440+t*((-246406971392)+t*(349502963712+t*(137438953472)))))))))
  norm_num [V,Z]
  ring
#print axioms collect_15

lemma collect_16 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 16=unshiftedCoefficients t 16 := by
  change (1*(2*(V t) 0 + 2*(V t) 4)*((Z t) 0)^2*((Z t) 4)^2 + 1*((V t) 0 + (V t) 1 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 4)^2 + 2*((V t) 0 + (V t) 2 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 2)^1*((Z t) 4)^2 + 1*((V t) 0 + (V t) 3 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*(2*(V t) 1 + 2*(V t) 4)*((Z t) 1)^2*((Z t) 4)^2 + 1*((V t) 1 + (V t) 2 + 2*(V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^2 + 2*((V t) 1 + (V t) 3 + 2*(V t) 4)*((Z t) 1)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*(2*(V t) 2 + 2*(V t) 4)*((Z t) 2)^2*((Z t) 4)^2 + 1*((V t) 2 + (V t) 3 + 2*(V t) 4)*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*(2*(V t) 3 + 2*(V t) 4)*((Z t) 3)^2*((Z t) 4)^2)=(0+t*(0+t*(285873023221760+t*(65970697666560+t*(155224413044736+t*(53358526201856+t*(10190401306624+t*(352187318272+t*(206158430208)))))))))
  norm_num [V,Z]
  ring
#print axioms collect_16

lemma collect_17 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 17=unshiftedCoefficients t 17 := by
  change (1*(2*(V t) 0 + 2*(V t) 4)*((Z t) 0)^2*((Z t) 4)^2 + 2*((V t) 0 + (V t) 1 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 1)^1*((Z t) 4)^2 + 2*((V t) 0 + (V t) 3 + 2*(V t) 4)*((Z t) 0)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*(2*(V t) 1 + 2*(V t) 4)*((Z t) 1)^2*((Z t) 4)^2 + 2*((V t) 1 + (V t) 2 + 2*(V t) 4)*((Z t) 1)^1*((Z t) 2)^1*((Z t) 4)^2 + 1*(2*(V t) 2 + 2*(V t) 4)*((Z t) 2)^2*((Z t) 4)^2 + 2*((V t) 2 + (V t) 3 + 2*(V t) 4)*((Z t) 2)^1*((Z t) 3)^1*((Z t) 4)^2 + 1*(2*(V t) 3 + 2*(V t) 4)*((Z t) 3)^2*((Z t) 4)^2)=(0+t*(0+t*(285873023221760+t*(65970697666560+t*((-17239998726144)+t*(36348308226048+t*(9918224531456+t*(3992172101632+t*(343597383680)))))))))
  norm_num [V,Z]
  ring
#print axioms collect_17

lemma collect_18 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 18=unshiftedCoefficients t 18 := by
  change (1*((V t) 0 + 3*(V t) 4)*((Z t) 0)^1*((Z t) 4)^3 + 1*((V t) 1 + 3*(V t) 4)*((Z t) 1)^1*((Z t) 4)^3 + 1*((V t) 2 + 3*(V t) 4)*((Z t) 2)^1*((Z t) 4)^3 + 1*((V t) 3 + 3*(V t) 4)*((Z t) 3)^1*((Z t) 4)^3)=(0+t*(0+t*(0+t*(19241453486080+t*(4123168604160+t*(899258777600+t*(343597383680)))))))
  norm_num [V,Z]
  ring
#print axioms collect_18

lemma collect_19 (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) 19=unshiftedCoefficients t 19 := by
  change (1*(4*(V t) 4)*((Z t) 4)^4)=(0+t*(0+t*(0+t*(0+t*(343597383680)))))
  norm_num [V,Z]
  ring
#print axioms collect_19
end
end BDRS.ParametricQuarticTail
