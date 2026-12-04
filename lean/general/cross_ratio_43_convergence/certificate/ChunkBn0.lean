import CertData

namespace BDRS.CR43.Checker
set_option maxRecDepth 100000

-- 31 evaluations
theorem okBn_0_0 : cover false (-1) 80 ⟨⟨0, 311733536707052⟩, ⟨-281474976710656, 0⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 37 evaluations
theorem okBn_0_1 : cover false (-1) 80 ⟨⟨0, 311733536707052⟩, ⟨0, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

-- 37 evaluations
theorem okBn_0_2 : cover false (-1) 80 ⟨⟨311733536707052, 623467073414104⟩, ⟨-281474976710656, 281474976710656⟩, ⟨0, 281474976710656⟩⟩ = true := by
  decide +kernel

theorem chunkBn_0 : cellsBn_0.all (cover false (-1) 80) = true := by
  simp only [cellsBn_0, List.all_cons, List.all_nil, okBn_0_0, okBn_0_1, okBn_0_2, Bool.and_self]

end BDRS.CR43.Checker
