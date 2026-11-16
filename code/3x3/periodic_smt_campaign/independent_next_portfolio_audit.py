#!/usr/bin/env python3
"""Independent immutable-query portfolio prelaunch checks; never calls solver.check()."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime,timezone
from itertools import combinations
import argparse,ast,hashlib,importlib.util,json,sys

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True);args=ap.parse_args()
 start=datetime.now(timezone.utc).isoformat();sys.path.insert(0,'/hdd/math/matrix-bdrs-verification/.work/deps');import z3
 mp=Path('results/3x3/periodic_smt_campaign/NEXT_PORTFOLIO_MANIFEST.json');manifest=json.loads(mp.read_text());assert len(manifest['records'])==6
 builder_expected={'code/3x3/periodic_smt_campaign/query.py':'6d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019','code/2xn/stieltjes_periodic_search/search.py':'a1915d4ca64f65caae39904f708995709c463d76f67c0d84c55dce0052cebf88'}
 assert all(sha(p)==v==manifest['builder_sources'][p] for p,v in builder_expected.items())
 driver_path=Path('code/general/solver_backend_compare_cnf.py');assert sha(driver_path)==manifest['driver_sha256']=='8988b584c388b97e2ab5efc7c53042341458054a27328be43d0b2ce344d6b881'
 matrix=load('independent_next_matrix','code/3x3/periodic_smt_campaign/query.py');row=load('independent_next_row','code/2xn/stieltjes_periodic_search/search.py');driver=load('independent_next_driver',driver_path)
 prior=load('independent_exact_poly','code/2xn/stieltjes_periodic_search/independent_backend_audit.py')
 # Reuse only the previously reviewed pure commutative-polynomial normalizers.
 own_path=Path('code/3x3/periodic_smt_campaign/independent_native_input_audit.py');assert sha(own_path)=='ef092ff59ad845ee929b56eb6b5c8a75bd59af12d0f213e550e46cffc7fcd9c7'
 tree=ast.parse(own_path.read_text());defs=[n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name in ['poly','boolean']];assert len(defs)==2
 env={'z3':z3,'F':F,'plus':prior.plus,'times':prior.times};exec(compile(ast.Module(body=defs,type_ignores=[]),str(own_path),'exec'),env);canonical=env['boolean']
 sources={str(driver_path.resolve()):sha(driver_path)};records=[]
 expected=[(63,178,85),(73,198,85),(83,215,82),(74,157,21),(106,210,0),(129,256,0)]
 for index,item in enumerate(manifest['records']):
  cfg=item['config'];kind=item['kind'];assert item['backend']=='native_nlsat_cnf'
  if kind=='matrix':
   assert cfg['period']==[4,5,6,6][index] and cfg['family']==('column_dominant' if index==3 else 'general') and cfg['encoding']=='cubic' and cfg['seed']==17
   assert all(cfg[n] is False for n in ['uniform_rows','uniform_columns','rank_two','pair_product_cuts'])
   assert all(cfg[n] is None for n in ['matrix_exponent','orbit_exponent','mass_floor_exponent'])
   original,data=matrix.build(z3,cfg)
  else:
   assert kind=='two_row' and cfg==dict(period=index+3,terms=index+3,seed=21116)
   original,data=row.build(z3,**cfg)
  query=Path(item['input']);raw=query.read_bytes();assert sha(query)==item['input_sha256'];assert raw==original.sexpr().encode()
  parsed=z3.parse_smt2_string(raw.decode());counts=(len(data['variables']),len(parsed),data.get('cut_assertions',0));assert counts==expected[index]==(item['variables'],item['assertions'],item['derived_cuts'])
  assert len(parsed)==len(original.assertions()) and all(canonical(a)==canonical(b) for a,b in zip(original.assertions(),parsed))
  native=driver.make_solver(z3,parsed,'native_nlsat_cnf',cfg['seed']);assert len(native.assertions())==len(parsed) and all(a.eq(b) for a,b in zip(parsed,native.assertions()))
  if kind=='matrix':
   family=cfg['family']=='column_dominant';L=F(109)
   K=[[F(1)]*3,[L,F(1),F(1)],[F(1),L,F(1)]] if family else [[F(1)]*3,[F(1),F(10000),F(100)],[F(1),F(100),F(10000)]]
   q=[F(1,10),F(1,10),F(1)] if family else [F(100),F(1),F(1)];r=c=[F(1,3)]*3
   inv=[r[i]/sum(K[i][j]*q[j] for j in range(3)) for i in range(3)];D=[sum(K[i][j]*inv[i] for i in range(3)) for j in range(3)]
   assert [c[j]/D[j] for j in range(3)]==q
   def spread(vecs):
    B=[[F(1)]*3 for _ in range(3)]
    for i,l in combinations(range(3),2):
     ratios=[vecs[i][j]/vecs[l][j] for j in range(3)];B[i][l]=B[l][i]=max(ratios)/min(ratios)
    return B
   BR=spread(K);BC=spread([[K[i][j] for i in range(3)] for j in range(3)])
   g=L if family else F(100);assert g*g==max(BR[i][j] for i,j in combinations(range(3),2))
   theta=[r[i]/sum(r[l]*BR[l][i] for l in range(3)) for i in range(3)];tau=[c[j]/sum(c[l]*BC[l][j]**2 for l in range(3)) for j in range(3)]
  subs=[]
  for var in data['variables']:
   n=str(var)
   if kind=='two_row':
    if n=='a' or n.startswith('inv_'):v=F(1,2)
    elif n.startswith(('b_','bt_')):v=F(1,cfg['terms'])
    elif n.startswith('D_'):v=F(1,4)
    elif n.startswith(('U_','W_')):v=F(2)
    else:v=F(1)
   elif n in ('r0','r1','r2','w0','w1','w2'):v=F(1,3)
   elif n in ('a','b','c','d'):v={'a':K[1][1],'b':K[1][2],'c':K[2][1],'d':K[2][2]}[n]
   elif n=='L':v=L
   elif n=='T':v=F(1)
   elif n=='g':v=g
   elif n.startswith('theta_r'):v=theta[int(n[-1])]
   elif n.startswith('theta_c'):v=tau[int(n[-1])]
   elif n.startswith(('BR_','BC_')):
    pre,i,j=n.split('_');v=(BR if pre=='BR' else BC)[int(i)][int(j)]
   else:
    pre,t,j=n.split('_');j=int(j);assert pre in ['q','z','u','D'];v=q[j] if pre in ['q','z'] else inv[j] if pre=='u' else D[j]
   subs.append((var,z3.RealVal(str(v))))
  false=[]
  for i,a in enumerate(parsed):
   v=z3.simplify(z3.substitute(a,*subs));assert z3.is_true(v) or z3.is_false(v)
   if z3.is_false(v):false.append(i)
  assert false==item['fixed_ray_false_indices'] and len(false)==1 and z3.is_or(parsed[false[0]])
  runtime=Path(item['runtime']);status=json.loads((runtime/'status.json').read_text());assert status['stage']=='waiting_for_audit' and status['backend']=='native_nlsat_cnf' and status['seed']==cfg['seed']
  sources[str(query.resolve())]=sha(query);assert all(sources[p]==v==sha(p) for p,v in status['source_hashes'].items())
  records.append(dict(name=item['name'],kind=kind,variables=counts[0],assertions=counts[1],derived_cuts=counts[2],exact_builder_input_bytes=True,exact_polynomial_roundtrip=True,exact_AST_forwarding=True,constant_fixture_only_false_clause=false[0],waiting_source_hashes_match=True))
 result=dict(status='PASS',started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),source_hashes=sources,builder_sources=builder_expected,manifest_sha256=sha(mp),auditor_sha256=sha(__file__),normalizer_source_sha256=sha(own_path),records=records,solver_checks_run=0,scope='Six immutable inputs from accepted builders and previously reviewed nativeCNF backend; no production query checked, solver verdict, physical orbit or convergence claim.')
 assert not args.out.exists();args.out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
