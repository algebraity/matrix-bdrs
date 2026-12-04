import CertData

namespace BDRS.CR43.Checker
set_option maxRecDepth 100000

-- 39 evaluations
theorem okAn_1_0 : cover true (-1) 80 ⟨⟨272766844618670, 282508517640765⟩, ⟨-140737488355328, -131941395333120⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okAn_1_1 : cover true (-1) 80 ⟨⟨272766844618670, 282508517640765⟩, ⟨-131941395333120, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_2 : cover true (-1) 80 ⟨⟨282508517640765, 292250190662861⟩, ⟨-140737488355328, -131941395333120⟩, ⟨0, 35184372088832⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_3 : cover true (-1) 80 ⟨⟨282508517640765, 292250190662861⟩, ⟨-140737488355328, -131941395333120⟩, ⟨35184372088832, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okAn_1_4 : cover true (-1) 80 ⟨⟨282508517640765, 292250190662861⟩, ⟨-131941395333120, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_5 : cover true (-1) 80 ⟨⟨272766844618670, 292250190662861⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_6 : cover true (-1) 80 ⟨⟨272766844618670, 292250190662861⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 3 evaluations
theorem okAn_1_7 : cover true (-1) 80 ⟨⟨272766844618670, 292250190662861⟩, ⟨-123145302310912, -105553116266496⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_8 : cover true (-1) 80 ⟨⟨292250190662861, 301991863684956⟩, ⟨-140737488355328, -131941395333120⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_9 : cover true (-1) 80 ⟨⟨292250190662861, 301991863684956⟩, ⟨-131941395333120, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 29 evaluations
theorem okAn_1_10 : cover true (-1) 80 ⟨⟨301991863684956, 311733536707052⟩, ⟨-140737488355328, -131941395333120⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_11 : cover true (-1) 80 ⟨⟨301991863684956, 311733536707052⟩, ⟨-131941395333120, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_12 : cover true (-1) 80 ⟨⟨292250190662861, 311733536707052⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_13 : cover true (-1) 80 ⟨⟨292250190662861, 311733536707052⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_14 : cover true (-1) 80 ⟨⟨292250190662861, 311733536707052⟩, ⟨-123145302310912, -105553116266496⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_15 : cover true (-1) 80 ⟨⟨272766844618670, 311733536707052⟩, ⟨-140737488355328, -105553116266496⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_16 : cover true (-1) 80 ⟨⟨272766844618670, 311733536707052⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_17 : cover true (-1) 80 ⟨⟨233800152530289, 311733536707052⟩, ⟨-70368744177664, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_18 : cover true (-1) 80 ⟨⟨0, 77933384176763⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 25 evaluations
theorem okAn_1_19 : cover true (-1) 80 ⟨⟨77933384176763, 155866768353526⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_20 : cover true (-1) 80 ⟨⟨0, 77933384176763⟩, ⟨140737488355328, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_21 : cover true (-1) 80 ⟨⟨77933384176763, 155866768353526⟩, ⟨140737488355328, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_22 : cover true (-1) 80 ⟨⟨155866768353526, 233800152530289⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_23 : cover true (-1) 80 ⟨⟨233800152530289, 311733536707052⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 17 evaluations
theorem okAn_1_24 : cover true (-1) 80 ⟨⟨155866768353526, 233800152530289⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_25 : cover true (-1) 80 ⟨⟨155866768353526, 233800152530289⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 25 evaluations
theorem okAn_1_26 : cover true (-1) 80 ⟨⟨233800152530289, 311733536707052⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_27 : cover true (-1) 80 ⟨⟨233800152530289, 311733536707052⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 3 evaluations
theorem okAn_1_28 : cover true (-1) 80 ⟨⟨311733536707052, 389666920883815⟩, ⟨-281474976710656, -211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 5 evaluations
theorem okAn_1_29 : cover true (-1) 80 ⟨⟨311733536707052, 350700228795433⟩, ⟨-211106232532992, -175921860444160⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_30 : cover true (-1) 80 ⟨⟨311733536707052, 331216882751242⟩, ⟨-175921860444160, -140737488355328⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_31 : cover true (-1) 80 ⟨⟨331216882751242, 350700228795433⟩, ⟨-175921860444160, -140737488355328⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_32 : cover true (-1) 80 ⟨⟨311733536707052, 350700228795433⟩, ⟨-175921860444160, -140737488355328⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 5 evaluations
theorem okAn_1_33 : cover true (-1) 80 ⟨⟨350700228795433, 389666920883815⟩, ⟨-211106232532992, -175921860444160⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_34 : cover true (-1) 80 ⟨⟨350700228795433, 370183574839624⟩, ⟨-175921860444160, -140737488355328⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_35 : cover true (-1) 80 ⟨⟨370183574839624, 389666920883815⟩, ⟨-175921860444160, -140737488355328⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_36 : cover true (-1) 80 ⟨⟨350700228795433, 389666920883815⟩, ⟨-175921860444160, -140737488355328⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 3 evaluations
theorem okAn_1_37 : cover true (-1) 80 ⟨⟨389666920883815, 467600305060578⟩, ⟨-281474976710656, -211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okAn_1_38 : cover true (-1) 80 ⟨⟨389666920883815, 428633612972196⟩, ⟨-211106232532992, -140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_39 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨-211106232532992, -140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 25 evaluations
theorem okAn_1_40 : cover true (-1) 80 ⟨⟨311733536707052, 321475209729147⟩, ⟨-140737488355328, -131941395333120⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 17 evaluations
theorem okAn_1_41 : cover true (-1) 80 ⟨⟨311733536707052, 321475209729147⟩, ⟨-131941395333120, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 29 evaluations
theorem okAn_1_42 : cover true (-1) 80 ⟨⟨321475209729147, 331216882751242⟩, ⟨-140737488355328, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_43 : cover true (-1) 80 ⟨⟨311733536707052, 331216882751242⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_44 : cover true (-1) 80 ⟨⟨311733536707052, 331216882751242⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_45 : cover true (-1) 80 ⟨⟨331216882751242, 350700228795433⟩, ⟨-140737488355328, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_46 : cover true (-1) 80 ⟨⟨331216882751242, 350700228795433⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okAn_1_47 : cover true (-1) 80 ⟨⟨331216882751242, 350700228795433⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_48 : cover true (-1) 80 ⟨⟨311733536707052, 350700228795433⟩, ⟨-140737488355328, -105553116266496⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_49 : cover true (-1) 80 ⟨⟨311733536707052, 350700228795433⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_50 : cover true (-1) 80 ⟨⟨350700228795433, 370183574839624⟩, ⟨-140737488355328, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_51 : cover true (-1) 80 ⟨⟨350700228795433, 370183574839624⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_52 : cover true (-1) 80 ⟨⟨350700228795433, 370183574839624⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_53 : cover true (-1) 80 ⟨⟨370183574839624, 389666920883815⟩, ⟨-140737488355328, -123145302310912⟩, ⟨0, 70368744177664⟩⟩ = true := by
  decide +kernel

-- 1 evaluations
theorem okAn_1_54 : cover true (-1) 80 ⟨⟨370183574839624, 389666920883815⟩, ⟨-140737488355328, -123145302310912⟩, ⟨70368744177664, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 17 evaluations
theorem okAn_1_55 : cover true (-1) 80 ⟨⟨370183574839624, 389666920883815⟩, ⟨-123145302310912, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_56 : cover true (-1) 80 ⟨⟨350700228795433, 389666920883815⟩, ⟨-140737488355328, -105553116266496⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_57 : cover true (-1) 80 ⟨⟨350700228795433, 389666920883815⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 29 evaluations
theorem okAn_1_58 : cover true (-1) 80 ⟨⟨311733536707052, 389666920883815⟩, ⟨-70368744177664, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 37 evaluations
theorem okAn_1_59 : cover true (-1) 80 ⟨⟨389666920883815, 409150266928005⟩, ⟨-140737488355328, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_60 : cover true (-1) 80 ⟨⟨409150266928005, 428633612972196⟩, ⟨-140737488355328, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_61 : cover true (-1) 80 ⟨⟨389666920883815, 428633612972196⟩, ⟨-140737488355328, -105553116266496⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 29 evaluations
theorem okAn_1_62 : cover true (-1) 80 ⟨⟨389666920883815, 428633612972196⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_63 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨-140737488355328, -105553116266496⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_64 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨-140737488355328, -105553116266496⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 17 evaluations
theorem okAn_1_65 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_66 : cover true (-1) 80 ⟨⟨389666920883815, 467600305060578⟩, ⟨-70368744177664, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_67 : cover true (-1) 80 ⟨⟨467600305060578, 545533689237341⟩, ⟨-281474976710656, -140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_68 : cover true (-1) 80 ⟨⟨545533689237341, 623467073414104⟩, ⟨-281474976710656, -140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okAn_1_69 : cover true (-1) 80 ⟨⟨467600305060578, 506566997148959⟩, ⟨-140737488355328, -105553116266496⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 11 evaluations
theorem okAn_1_70 : cover true (-1) 80 ⟨⟨467600305060578, 506566997148959⟩, ⟨-105553116266496, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 25 evaluations
theorem okAn_1_71 : cover true (-1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨-140737488355328, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_72 : cover true (-1) 80 ⟨⟨467600305060578, 545533689237341⟩, ⟨-70368744177664, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_73 : cover true (-1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨-140737488355328, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_74 : cover true (-1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨-140737488355328, -70368744177664⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 13 evaluations
theorem okAn_1_75 : cover true (-1) 80 ⟨⟨545533689237341, 623467073414104⟩, ⟨-70368744177664, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_76 : cover true (-1) 80 ⟨⟨311733536707052, 389666920883815⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_77 : cover true (-1) 80 ⟨⟨389666920883815, 467600305060578⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_78 : cover true (-1) 80 ⟨⟨311733536707052, 389666920883815⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_79 : cover true (-1) 80 ⟨⟨311733536707052, 350700228795433⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_80 : cover true (-1) 80 ⟨⟨350700228795433, 389666920883815⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 31 evaluations
theorem okAn_1_81 : cover true (-1) 80 ⟨⟨389666920883815, 467600305060578⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 11 evaluations
theorem okAn_1_82 : cover true (-1) 80 ⟨⟨389666920883815, 428633612972196⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_83 : cover true (-1) 80 ⟨⟨389666920883815, 428633612972196⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_84 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 3 evaluations
theorem okAn_1_85 : cover true (-1) 80 ⟨⟨428633612972196, 467600305060578⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_86 : cover true (-1) 80 ⟨⟨428633612972196, 448116959016387⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_87 : cover true (-1) 80 ⟨⟨448116959016387, 467600305060578⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 39 evaluations
theorem okAn_1_88 : cover true (-1) 80 ⟨⟨467600305060578, 623467073414104⟩, ⟨0, 140737488355328⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_89 : cover true (-1) 80 ⟨⟨467600305060578, 506566997148959⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 27 evaluations
theorem okAn_1_90 : cover true (-1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_91 : cover true (-1) 80 ⟨⟨467600305060578, 506566997148959⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_92 : cover true (-1) 80 ⟨⟨467600305060578, 506566997148959⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_93 : cover true (-1) 80 ⟨⟨467600305060578, 487083651104768⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_94 : cover true (-1) 80 ⟨⟨487083651104768, 506566997148959⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_95 : cover true (-1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 37 evaluations
theorem okAn_1_96 : cover true (-1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨211106232532992, 246290604621824⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_97 : cover true (-1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_98 : cover true (-1) 80 ⟨⟨506566997148959, 526050343193150⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_99 : cover true (-1) 80 ⟨⟨526050343193150, 545533689237341⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okAn_1_100 : cover true (-1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 11 evaluations
theorem okAn_1_101 : cover true (-1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨140737488355328, 175921860444160⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 37 evaluations
theorem okAn_1_102 : cover true (-1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨175921860444160, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_103 : cover true (-1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_104 : cover true (-1) 80 ⟨⟨545533689237341, 565017035281531⟩, ⟨211106232532992, 246290604621824⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_105 : cover true (-1) 80 ⟨⟨565017035281531, 584500381325722⟩, ⟨211106232532992, 246290604621824⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_106 : cover true (-1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_107 : cover true (-1) 80 ⟨⟨545533689237341, 565017035281531⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_108 : cover true (-1) 80 ⟨⟨565017035281531, 584500381325722⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_109 : cover true (-1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨211106232532992, 246290604621824⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_110 : cover true (-1) 80 ⟨⟨584500381325722, 603983727369913⟩, ⟨211106232532992, 246290604621824⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 21 evaluations
theorem okAn_1_111 : cover true (-1) 80 ⟨⟨603983727369913, 623467073414104⟩, ⟨211106232532992, 246290604621824⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okAn_1_112 : cover true (-1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨246290604621824, 281474976710656⟩, ⟨0, 140737488355328⟩⟩ = true := by
  decide +kernel

-- 23 evaluations
theorem okAn_1_113 : cover true (-1) 80 ⟨⟨584500381325722, 603983727369913⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okAn_1_114 : cover true (-1) 80 ⟨⟨603983727369913, 623467073414104⟩, ⟨246290604621824, 281474976710656⟩, ⟨140737488355328, 281474976710656⟩⟩ = true := by
  decide +kernel

theorem chunkAn_1 : cellsAn_1.all (cover true (-1) 80) = true := by
  simp only [cellsAn_1, List.all_cons, List.all_nil, okAn_1_0, okAn_1_1, okAn_1_2, okAn_1_3, okAn_1_4, okAn_1_5, okAn_1_6, okAn_1_7, okAn_1_8, okAn_1_9, okAn_1_10, okAn_1_11, okAn_1_12, okAn_1_13, okAn_1_14, okAn_1_15, okAn_1_16, okAn_1_17, okAn_1_18, okAn_1_19, okAn_1_20, okAn_1_21, okAn_1_22, okAn_1_23, okAn_1_24, okAn_1_25, okAn_1_26, okAn_1_27, okAn_1_28, okAn_1_29, okAn_1_30, okAn_1_31, okAn_1_32, okAn_1_33, okAn_1_34, okAn_1_35, okAn_1_36, okAn_1_37, okAn_1_38, okAn_1_39, okAn_1_40, okAn_1_41, okAn_1_42, okAn_1_43, okAn_1_44, okAn_1_45, okAn_1_46, okAn_1_47, okAn_1_48, okAn_1_49, okAn_1_50, okAn_1_51, okAn_1_52, okAn_1_53, okAn_1_54, okAn_1_55, okAn_1_56, okAn_1_57, okAn_1_58, okAn_1_59, okAn_1_60, okAn_1_61, okAn_1_62, okAn_1_63, okAn_1_64, okAn_1_65, okAn_1_66, okAn_1_67, okAn_1_68, okAn_1_69, okAn_1_70, okAn_1_71, okAn_1_72, okAn_1_73, okAn_1_74, okAn_1_75, okAn_1_76, okAn_1_77, okAn_1_78, okAn_1_79, okAn_1_80, okAn_1_81, okAn_1_82, okAn_1_83, okAn_1_84, okAn_1_85, okAn_1_86, okAn_1_87, okAn_1_88, okAn_1_89, okAn_1_90, okAn_1_91, okAn_1_92, okAn_1_93, okAn_1_94, okAn_1_95, okAn_1_96, okAn_1_97, okAn_1_98, okAn_1_99, okAn_1_100, okAn_1_101, okAn_1_102, okAn_1_103, okAn_1_104, okAn_1_105, okAn_1_106, okAn_1_107, okAn_1_108, okAn_1_109, okAn_1_110, okAn_1_111, okAn_1_112, okAn_1_113, okAn_1_114, Bool.and_self]

end BDRS.CR43.Checker
