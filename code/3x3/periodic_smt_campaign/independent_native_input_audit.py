from pathlib import Path
from fractions import Fraction as F
from datetime import datetime,timezone
import hashlib,importlib.util,json,sys
sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps');import z3
root=Path.cwd();start=datetime.now(timezone.utc).isoformat()
def h(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
old=load('old_auditor','code/2xn/stieltjes_periodic_search/independent_backend_audit.py');plus,times=old.plus,old.times
builder=load('native_matrix_builder','code/3x3/periodic_smt_campaign/query.py');driver=load('native_audited_driver','code/general/solver_backend_compare.py')
assert h('code/3x3/periodic_smt_campaign/query.py')=='6d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019'
assert h('code/general/solver_backend_compare.py')=='1bfe174113fa389f4822197ed22f1a667110f0d450a87d59f4e795c229077d0d'
def poly(e):
 if z3.is_rational_value(e):return {():e.as_fraction()} if e.as_fraction() else {}
 if z3.is_int_value(e):return {():F(e.as_long())} if e.as_long() else {}
 op=e.decl().kind();cs=e.children()
 if op==z3.Z3_OP_UNINTERPRETED:assert not cs;return {((str(e),1),):F(1)}
 if op==z3.Z3_OP_DIV:
  assert len(cs)==2;den=poly(cs[1]);assert set(den)=={()} and den[()]!=0
  return {k:v/den[()] for k,v in poly(cs[0]).items()}
 if op==z3.Z3_OP_TO_REAL:return poly(cs[0])
 if op==z3.Z3_OP_UMINUS:return {k:-v for k,v in poly(cs[0]).items()}
 if op==z3.Z3_OP_POWER:
  nn=poly(cs[1]);assert set(nn)=={()} and nn[()].denominator==1 and nn[()]>=0
  out={():F(1)}
  for _ in range(int(nn[()])):out=times(out,poly(cs[0]))
  return out
 if op in (z3.Z3_OP_ADD,z3.Z3_OP_SUB,z3.Z3_OP_MUL):
  out={():F(1)} if op==z3.Z3_OP_MUL else {}
  for i,c in enumerate(cs):
   cc=poly(c)
   if op==z3.Z3_OP_SUB and i:cc={k:-v for k,v in cc.items()}
   out=times(out,cc) if op==z3.Z3_OP_MUL else plus(out,cc)
  return out
 raise AssertionError(e.sexpr())
def boolean(e):
 op=e.decl().kind()
 if op in (z3.Z3_OP_AND,z3.Z3_OP_OR,z3.Z3_OP_NOT):return op,tuple(boolean(c) for c in e.children())
 assert op in (z3.Z3_OP_EQ,z3.Z3_OP_DISTINCT,z3.Z3_OP_LT,z3.Z3_OP_GT,z3.Z3_OP_LE,z3.Z3_OP_GE) and e.num_args()==2
 return op,tuple(sorted(plus(poly(e.arg(0)),{k:-v for k,v in poly(e.arg(1)).items()}).items()))
record=json.loads(Path('results/3x3/periodic_smt_campaign/ROOT_NATIVE_INPUT_CHECK.json').read_text());cfg=record['config'];solver,data=builder.build(z3,cfg)
assert cfg['period']==6 and cfg['encoding']=='factored' and cfg['family']=='general' and cfg['uniform_rows'] and cfg['uniform_columns'] and not cfg['rank_two'] and not cfg['pair_product_cuts']
assert all(cfg[k] is None for k in ['matrix_exponent','orbit_exponent','mass_floor_exponent'])
query=Path(record['input']);raw=query.read_bytes();assert h(query)=='849cda0e830a5d0df841854d79187c8469d22cbf4dae9e2b0172aebd703661ca'
parsed=z3.parse_smt2_string(raw.decode());original=solver.assertions();assert len(data['variables'])==59 and len(parsed)==len(original)==171 and data['cut_assertions']==82
assert all(boolean(a)==boolean(b) for a,b in zip(original,parsed))
native=driver.make_solver(z3,parsed,'native_nlsat',17);assert len(native.assertions())==171 and all(a.eq(b) for a,b in zip(native.assertions(),parsed))
sub=[]
for var in data['variables']:
 n=str(var)
 if n in ('a','b','c','d'):v={'a':F(10000),'b':F(100),'c':F(100),'d':F(10000)}[n]
 elif n=='g':v=F(100)
 elif n.startswith(('BR_','BC_')):v=F(10000)
 elif n.startswith('theta_r'):v=F(1,20001)
 elif n.startswith('theta_c'):v=F(1,200000001)
 else:
  kind,t,j=n.split('_');j=int(j)
  if kind in ['q','z']:v=[F(100),F(1),F(1)][j]
  else:assert kind=='u';v=[F(1,306),F(1,30600),F(1,30600)][j]
 sub.append((var,z3.RealVal(str(v))))
false=[]
for i,a in enumerate(parsed):
 v=z3.simplify(z3.substitute(a,*sub));assert z3.is_true(v) or z3.is_false(v)
 if z3.is_false(v):false.append(i)
assert len(false)==1 and z3.is_or(parsed[false[0]]) and all('q_' in c.sexpr() for c in parsed[false[0]].children())
runtime=Path('.work/three-native-p6-uniform-20261116-1429');status=json.loads((runtime/'status.json').read_text());assert status['stage']=='waiting_for_audit' and status['backend']=='native_nlsat' and status['seed']==17
sources={str(Path('code/general/solver_backend_compare.py').resolve()):h('code/general/solver_backend_compare.py'),str(query.resolve()):h(query)};assert sources==status['source_hashes']
out=Path('results/3x3/periodic_smt_campaign/AGENT4_NATIVE_MATRIX_PRELAUNCH.json');assert not out.exists()
rec=dict(status='PASS',started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),source_hashes=sources,builder_sha256=h('code/3x3/periodic_smt_campaign/query.py'),auditor_sha256=h(__file__),configuration=cfg,variables=59,assertions=171,derived_cuts=82,exact_polynomial_roundtrip=True,exact_AST_forwarding=True,fixed_ray_fixture=dict(clauses=171,only_false_clause='Nonconstant phase word',false_indices=false),solver_checks_run=0,scope='Immutable already-audited query and native backend; no solver conclusion or physical nonconstant cycle.')
out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
