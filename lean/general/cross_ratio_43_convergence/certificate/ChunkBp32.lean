import CertData

namespace BDRS.CR43.Checker
set_option maxRecDepth 100000

-- 37 evaluations
theorem okBp_32_0 : cover false (1) 80 ⟨⟨506566997148959, 545533689237341⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 19 evaluations
theorem okBp_32_1 : cover false (1) 80 ⟨⟨467600305060578, 545533689237341⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 33 evaluations
theorem okBp_32_2 : cover false (1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨140737488355328, 175921860444160⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 11 evaluations
theorem okBp_32_3 : cover false (1) 80 ⟨⟨545533689237341, 584500381325722⟩, ⟨175921860444160, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 35 evaluations
theorem okBp_32_4 : cover false (1) 80 ⟨⟨584500381325722, 623467073414104⟩, ⟨140737488355328, 211106232532992⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 7 evaluations
theorem okBp_32_5 : cover false (1) 80 ⟨⟨545533689237341, 623467073414104⟩, ⟨211106232532992, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

theorem chunkBp_32 : cellsBp_32.all (cover false (1) 80) = true := by
  simp only [cellsBp_32, List.all_cons, List.all_nil, okBp_32_0, okBp_32_1, okBp_32_2, okBp_32_3, okBp_32_4, okBp_32_5, Bool.and_self]

end BDRS.CR43.Checker
