#!/usr/bin/env python3
"""80+ digit Phase-I simplex as a guide; exact rational certificates decide.

No numerical optimum is accepted as SAT or UNSAT. The final basis is
reconstructed over Fraction, and either Bw=p,w>=0 or a Farkas separator is
checked directly on every exact coefficient. Failure to certify is UNKNOWN.
"""
from fractions import Fraction as Q
from mpmath import mp
from reduce_cycle import invert,dot
from rotating_search import utc


def solve(columns,p,dps=80,max_pivots=500):
    started=utc()
    mp.dps=dps
    n,N=len(p),len(columns)
    def f(q):
        return mp.mpf(q.numerator)/q.denominator
    augmented=columns+[[Q(i==j) for i in range(n)] for j in range(n)]
    tab=[[f(augmented[j][i]) for j in range(N+n)] for i in range(n)]
    b=[f(x) for x in p]
    r=[-sum(f(x) for x in col) for col in columns]+[mp.mpf(0)]*n
    basic=list(range(N,N+n))
    tol=mp.mpf(10)**(-(dps*3//4))
    pivots=0
    for pivots in range(max_pivots):
        choices=[j for j in range(N+n) if j not in basic and r[j]<-tol]
        if not choices:
            break
        enter=min(choices,key=lambda j:r[j])
        ratios=[(b[i]/tab[i][enter],basic[i],i) for i in range(n) if tab[i][enter]>tol]
        if not ratios:
            return {"status":"unknown","reason":"numerical unbounded phaseI", "started":started,"stopped":utc()}
        _,_,leave=min(ratios)
        val=tab[leave][enter]
        tab[leave]=[x/val for x in tab[leave]]
        b[leave]/=val
        for i in range(n):
            if i==leave:
                continue
            coeff=tab[i][enter]
            if abs(coeff)>tol:
                tab[i]=[x-coeff*y for x,y in zip(tab[i],tab[leave])]
                b[i]-=coeff*b[leave]
        coeff=r[enter]
        r=[x-coeff*y for x,y in zip(r,tab[leave])]
        basic[leave]=enter
    result={"status":"unknown","started":started,"stopped":utc(),
            "variables":N,"assertions":N+n,"dps":dps,"pivots":pivots,
            "solver":"mpmath PhaseI guide + exact Fraction primal/dual certificate"}
    try:
        C=invert([[augmented[j][i] for j in basic] for i in range(n)])
    except (StopIteration,ZeroDivisionError):
        result["reason"]="selected basis exactly singular"
        return result
    w=[dot(row,p) for row in C]
    if min(w)>=0 and all(wi==0 for j,wi in zip(basic,w) if j>=N):
        pairs=[(j,wi) for j,wi in zip(basic,w) if j<N and wi>0]
        support,weights=zip(*pairs)
        assert sum(weights)==1
        assert all(sum(columns[j][i]*wi for j,wi in pairs)==p[i] for i in range(n))
        result.update({"status":"sat","support":list(support),"weights":list(weights),
                       "exact_primal_checked":True,"stopped":utc()})
        return result
    cb=[Q(j>=N) for j in basic]
    y=[-sum(cb[k]*C[k][i] for k in range(n)) for i in range(n)]
    vals=[dot(col,y) for col in columns]
    target=dot(p,y)
    if min(vals)>=0 and target<0:
        y=[yy/(-target) for yy in y]
        result.update({"status":"unsat","separator":y,
                       "separator_target":dot(p,y),
                       "separator_min_column":min(dot(col,y) for col in columns),
                       "exact_pool_infeasibility_checked":True,"stopped":utc()})
    else:
        result["reason"]="numerical basis did not yield an exact primal/dual certificate"
    return result
