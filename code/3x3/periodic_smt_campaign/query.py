"""Exact positive-real 3x3 periodic BDRS queries with proved failure cuts.

Solver answers are exploratory. SAT requires independent realization/root
verification; UNSAT requires a separately checked proof before promotion.
"""
from itertools import combinations


def build(z3, cfg, *, include_cuts=True, require_nonconstant=True):
    s=z3.SolverFor('QF_NRA')
    s.set(threads=1,max_memory=2048,timeout=cfg.get('slice_ms',900000),random_seed=cfg['seed'])
    variables=[]
    def real(name,role='aux'):
        x=z3.Real(name);variables.append(x);s.add(x>0)
        exponent=cfg.get('matrix_exponent') if role=='kernel' else cfg.get('orbit_exponent') if role=='orbit' else None
        if exponent is not None:
            bound=z3.RealVal(2**exponent);s.add(x>=1/bound,x<=bound)
        return x
    one=z3.RealVal(1)
    family=cfg['family']=='column_dominant'
    if family:
        L=real('L','kernel');T=real('T');s.add(L>=4)
        K=[[one,one,one],[L,one,one],[one,L,one]]
        # Search the complement of the already formally convergent family.
        s.add(T*(L+1)<4*L*L*(L-2))
    else:
        K=[[one,one,one],[one,real('a','kernel'),real('b','kernel')],[one,real('c','kernel'),real('d','kernel')]]
        L=T=None
    def masses(prefix,uniform):
        if uniform:return [z3.RealVal('1/3')]*3
        out=[real(prefix+str(i)) for i in range(3)];s.add(z3.Sum(out)==1)
        floor=cfg.get('mass_floor_exponent')
        if floor is not None:
            for x in out:s.add(x>=z3.RealVal(1)/2**floor)
        return out
    r=masses('r',cfg.get('uniform_rows',False))
    c=masses('w',cfg.get('uniform_columns',False))
    if family:
        s.add(c[0]*(T+2)==1,c[1]==c[0],c[2]==T*c[0])
    p=cfg['period'];assert p>=4
    q=[[real(f'q_{t}_{j}','orbit') for j in range(2)]+[one] for t in range(p)]
    z=[];D=[]
    product=lambda xs: __import__('functools').reduce(lambda a,b:a*b,xs,one)
    encoding=cfg['encoding']
    for t in range(p):
        prev=q[(t-1)%p]
        if encoding=='cleared':
            zz=[q[t][j]**2*product([prev[h] for h in range(3) if h!=j]) for j in range(3)]
            den=[z3.Sum([K[i][j]*zz[j] for j in range(3)]) for i in range(3)]
            dd=[z3.Sum([r[i]*K[i][j]*product([den[l] for l in range(3) if l!=i]) for i in range(3)]) for j in range(3)]
        else:
            zz=[real(f'z_{t}_{j}') for j in range(2)]+[one]
            for j in range(2):s.add(zz[j]*prev[j]==q[t][j]**2)
            inverse=[real(f'u_{t}_{i}') for i in range(3)]
            for i in range(3):s.add(inverse[i]*z3.Sum([K[i][j]*zz[j] for j in range(3)])==r[i])
            expression=[z3.Sum([K[i][j]*inverse[i] for i in range(3)]) for j in range(3)]
            if encoding=='cubic':
                dd=[real(f'D_{t}_{j}') for j in range(3)]
                for j in range(3):s.add(dd[j]==expression[j])
            else:
                assert encoding=='factored';dd=expression
        z.append(zz);D.append(dd)
        for j in range(2):s.add(c[2]*q[(t+1)%p][j]*dd[j]==c[j]*dd[2])
    if require_nonconstant:
        # Phase0 is FREE. No pairwise-distinct-current-phase assumption.
        s.add(z3.Or([q[t][j]!=q[0][j] for t in range(1,p) for j in range(2)]))
    cut_start=len(s.assertions())
    if include_cuts:
        def spread(vectors,prefix):
            B=[[one for _ in range(3)] for _ in range(3)]
            for i,k in combinations(range(3),2):
                value=real(f'{prefix}_{i}_{k}');s.add(value>=1);equalities=[]
                for j,h in combinations(range(3),2):
                    x=vectors[i][j]*vectors[k][h];y=vectors[i][h]*vectors[k][j]
                    s.add(value*y>=x,value*x>=y)
                    equalities.extend([value*y==x,value*x==y])
                s.add(z3.Or(equalities));B[i][k]=B[k][i]=value
            return B
        if family:
            rowB=[[one,L,L],[L,one,L**2],[L,L**2,one]]
            colB=[[one,L**2,L],[L**2,one,L],[L,L,one]];g=L
        else:
            rowB=spread(K,'BR');colB=spread([[K[i][j] for i in range(3)] for j in range(3)],'BC')
            g=real('g');s.add(g>=1)
            values=[rowB[i][k] for i,k in combinations(range(3),2)]
            for b in values:s.add(g*g>=b)
            s.add(z3.Or([g*g==b for b in values]))
        theta=[real('theta_r'+str(i)) for i in range(3)]
        tau=[real('theta_c'+str(j)) for j in range(3)]
        for i in range(3):s.add(theta[i]*z3.Sum([r[l]*rowB[l][i] for l in range(3)])==r[i])
        for j in range(3):s.add(tau[j]*z3.Sum([c[h]*colB[h][j]**2 for h in range(3)])==c[j])
        a=1-z3.Sum(theta);b=1-z3.Sum(tau);s.add(a>=0,b>=0)
        # NONSTRICT complements, with positive (g+1) denominators cleared.
        s.add(3*(g-1)**2>=(g+1)**2,3*(g-1)*a>=g+1,3*(g-1)*b>=g+1,3*a*b>=1)
        # At most two proportional column classes is already convergent.
        for j,h in combinations(range(3),2):
            s.add(z3.Or([K[i][j]*K[0][h]!=K[i][h]*K[0][j] for i in (1,2)]))
        if p in (4,5):
            for i,k in combinations(range(3),2):
                s.add(z3.Or([K[i][j]*K[k][0]!=K[k][j]*K[i][0] for j in (1,2)]))
        if not family:
            # Exact canonical image of K_L; any positive row marginal is allowed.
            aa,bb,cc,dd=K[1][1],K[1][2],K[2][1],K[2][2]
            known=z3.And(aa==bb,dd==1,aa*cc==1,cc>=4,c[0]==c[1],c[2]*(cc+1)>=4*c[0]*cc**2*(cc-2))
            s.add(z3.Not(known))
        if cfg.get('rank_two',False):
            assert not family
            s.add((K[1][1]-1)*(K[2][2]-1)==(K[1][2]-1)*(K[2][1]-1))
        if cfg.get('pair_product_cuts',False):
            H=[[z3.Sum([D[t][j]*z[u][j] for j in range(3)]) for u in range(p)] for t in range(p)]
            for t,u in combinations(range(p),2):s.add(H[t][u]*H[u][t]>=H[t][t]*H[u][u])
    return s,{'variables':variables,'kernel':K,'row_marginals':r,'column_marginals':c,'phases':q,
              'orbit_equations_encoding':encoding,'cut_assertions':len(s.assertions())-cut_start}
