"""Replay the frozen finite temporal proof for a reciprocal pair of maps.

Only the new namespace, removal of same-map reciprocity, reciprocal-cycle
transport and its two higher uses change. The frozen source is read-only.
"""
from pathlib import Path

root = Path(__file__).resolve().parents[3]
source = root / 'lean/2xn/reciprocal_symmetric_no_six/SixTemporalOrder.lean'
target = root / 'lean/2xn/no_period_six/DualSixTemporalOrder.lean'
text = source.read_text().replace('BDRS.SixTemporalOrder', 'BDRS.DualSixTemporalOrder')
field = '  reciprocal : ∀ x y,0<x → 0<y → F (1/x) (1/y)=1/F x y\n'
assert text.count(field) == 1
text = text.replace(field, '')
begin = text.index('theorem inverse ')
end = text.index('end Cycle', begin)
text = text[:begin] + '''theorem inverse {F G : ℝ → ℝ → ℝ}
    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y)
    {a b c d e f : ℝ} (h : Cycle F a b c d e f) :
    Cycle G (1/a) (1/b) (1/c) (1/d) (1/e) (1/f) := by
  refine ⟨one_div_pos.mpr h.pa,one_div_pos.mpr h.pb,one_div_pos.mpr h.pc,
    one_div_pos.mpr h.pd,one_div_pos.mpr h.pe,one_div_pos.mpr h.pf,?_,?_,?_,?_,?_,?_⟩
  · rw [hdual a f h.pa h.pf,h.s0]
  · rw [hdual b a h.pb h.pa,h.s1]
  · rw [hdual c b h.pc h.pb,h.s2]
  · rw [hdual d c h.pd h.pc,h.s3]
  · rw [hdual e d h.pe h.pd,h.s4]
  · rw [hdual f e h.pf h.pe,h.s5]
''' + text[end:]
text = text.replace('variable {F : ℝ → ℝ → ℝ}', 'variable {F G : ℝ → ℝ → ℝ}')
for name in ['opposite_order', 'minimum_cycle_constant', 'six_cycle_constant']:
    old = f'theorem {name} (D : Data F)'
    new = old + ' (Ddual : Data G)\n    (hdual : ∀ x y,0<x → 0<y → G (1/x) (1/y)=1/F x y)'
    assert text.count(old) == 1
    text = text.replace(old, new)
text = text.replace('opposite_predecessor_lt D (C.inverse D)',
                    'opposite_predecessor_lt Ddual (C.inverse hdual)')
text = text.replace('no_maximum_four D (C.inverse D)',
                    'no_maximum_four Ddual (C.inverse hdual)')
text = text.replace('opposite_order D C', 'opposite_order D Ddual hdual C')
text = text.replace('minimum_cycle_constant D hno C',
                    'minimum_cycle_constant D Ddual hdual hno C')
assert 'C.inverse D' not in text and 'D.reciprocal' not in text
assert not target.exists()
target.write_text(text)
print(target.relative_to(root))
