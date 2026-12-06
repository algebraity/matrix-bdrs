"""Generate schedule, stored enclosures, kernel chunk checks, and chain theorems."""
import sys, os, pickle
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mirror import *
from run_mirror import chartEnc, unchartEnc, CENTER, RAD, top_of, plan_bulk

SRC = os.environ['A34_OUT'] + '/'
WORK = os.environ.get('A34_WORK', '.')
P = period
CHECK = [P // 5, P // 2]
LOCAL_CHUNK = 8
PER_FILE = 12

def plan():
    e = chartEnc(CENTER, 0); n = 0; items = []
    while n < P:
        m = top_of(e); N = plan_bulk(m, e, P - n)
        if N > 1:
            for t in CHECK:   # split at checkpoints
                if n < t < n + N:
                    items.append(('blk', m, t - n)); e = bulkEnc(m, t - n, e); N -= t - n; n = t
            items.append(('blk', m, N)); e = bulkEnc(m, N, e); n += N
        else:
            items.append(('loc', m)); e = stepEnc(m, e); n += 1
        assert encOk(e)
    return items

def chunks(items):
    out, cur = [], []
    for it in items:
        if it[0] == 'blk':
            if cur: out.append(cur); cur = []
            out.append([it])
        else:
            cur.append(it)
            if len(cur) == LOCAL_CHUNK: out.append(cur); cur = []
    if cur: out.append(cur)
    return out

def run_chunks(chs, R):
    e = chartEnc(CENTER, R); encs = [e]; ns = [0]; n = 0
    for ch in chs:
        for it in ch:
            if it[0] == 'loc': e = stepEnc(it[1], e); n += 1
            else: e = bulkEnc(it[1], it[2], e); n += it[2]
            assert encOk(e)
        encs.append(e); ns.append(n)
    assert n == P
    return encs, ns

def lean_item(it): return 'Item.loc %d' % it[1] if it[0] == 'loc' else 'Item.blk %d %d' % (it[1], it[2])

def emit(tag, R, encs, ns, chs):
    # enclosure data
    lines = ['import A34Chain', 'namespace BDRS.A34', '']
    lines.append('def %sR : Int := %d' % (tag, R))
    for i, e in enumerate(encs):
        lines.append('def %sE%d : Enc := %s' % (tag, i, lean_enc(e)))
    for i, ch in enumerate(chs):
        lines.append('def %sI%d : List Item := [%s]' % (tag, i, ', '.join(map(lean_item, ch))))
    lines += ['', 'end BDRS.A34']
    open(SRC + 'A34Enc%s.lean' % tag, 'w').write('\n'.join(lines) + '\n')
    # chunk checks
    files = []
    for f0 in range(0, len(chs), PER_FILE):
        name = 'A34Ck%s%d' % (tag, f0 // PER_FILE); files.append(name)
        L = ['import A34Enc%s' % tag, 'namespace BDRS.A34', 'set_option maxRecDepth 100000', '']
        for i in range(f0, min(f0 + PER_FILE, len(chs))):
            L.append('theorem %sK%d : runSched %sE%d %sI%d = %sE%d := by decide +kernel' % (tag, i, tag, i, tag, i, tag, i + 1))
        L += ['', 'end BDRS.A34']
        open(SRC + name + '.lean', 'w').write('\n'.join(L) + '\n')
    # chain
    L = ['\n'.join('import ' + f for f in files), '', 'namespace BDRS.A34', 'set_option maxRecDepth 100000', '',
         'def %sC : Fin 4 → Int := ![%s]' % (tag, ', '.join(map(str, CENTER))), '']
    L.append('theorem %sAt0 : EncAt %sC %sR 0 %sE0 := by' % (tag, tag, tag, tag))
    L.append('  have h : chartEnc %sC %sR = %sE0 := by decide +kernel' % (tag, tag, tag))
    L.append('  rw [← h]; exact encAt_chart _ _')
    for i in range(len(chs)):
        L.append('theorem %sAt%d : EncAt %sC %sR %d %sE%d :=' % (tag, i + 1, tag, tag, ns[i + 1], tag, i + 1))
        L.append('  encAt_chunk %sAt%d %sI%d %sK%d (by decide)' % (tag, i, tag, i, tag, i))
    L += ['', 'end BDRS.A34']
    open(SRC + 'A34Run%s.lean' % tag, 'w').write('\n'.join(L) + '\n')
    return files

if __name__ == '__main__':
    items = plan()
    chs = chunks(items)
    print('items', len(items), 'chunks', len(chs), 'bulk', [(i[1], i[2]) for i in items if i[0] == 'blk'])
    meta = {}
    for tag, R in (('Cn', 0), ('Bx', RAD)):
        encs, ns = run_chunks(chs, R)
        files = emit(tag, R, encs, ns, chs)
        meta[tag] = dict(ns=ns, files=files, last=len(chs), checkpoints={t: ns.index(t) for t in CHECK})
        print(tag, 'files', len(files), 'checkpoint chunk indices', meta[tag]['checkpoints'])
        pickle.dump((encs, ns, chs), open(os.path.join(WORK, 'chain_%s.pkl' % tag), 'wb'))
    pickle.dump(meta, open(os.path.join(WORK, 'chain_meta.pkl'), 'wb'))
