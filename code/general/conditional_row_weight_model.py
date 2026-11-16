#!/usr/bin/env python3
"""Periodic states with fixed auxiliary probabilities and retained total.

Only conditional proportions inside the retained group vary. This removes
the raw-weight common-scale escape in the earlier deletion experiment.
"""
import mpmath as mp

from merge_six_columns import log_step
from six_column_shape_continuation import correct as newton


def weights(values,background,group,state_dimension):
    assert len(values)==state_dimension+len(group)-1
    assert min(background)>=0 and sum(background)<1 and all(background[i]==0 for i in group)
    conditional=[mp.exp(x) for x in values[state_dimension:]]+[mp.mpf(1)]
    conditional=[x/sum(conditional) for x in conditional]
    total=1-sum(background);r=background[:]
    for i,p in zip(group,conditional):r[i]=total*p
    return r


def evaluate(K,c,values,background,group):
    d=len(c)-1;dimension=2*d;k=len(group)-1
    r=weights(values,background,group,dimension)
    total=1-sum(background);conditional=[r[i]/total for i in group]
    initial=values[:dimension];current,previous=initial[:d],initial[d:]
    A=mp.eye(dimension);V=mp.matrix(dimension,k);phases=[]
    for _ in range(6):
        phases.append(current[:]);following,old_current,L=log_step(K,r,c,current,previous)
        z=[mp.exp(2*a-b) for a,b in zip(current,previous)]+[mp.mpf(1)]
        den=[sum(a*b for a,b in zip(row,z)) for row in K]
        D=[sum(ri*row[j]/v for ri,row,v in zip(r,K,den)) for j in range(d+1)]
        posterior=[[r[i]*K[i][j]/(den[i]*D[j]) for j in range(d+1)] for i in group]
        group_posterior=[sum(row[j] for row in posterior) for j in range(d+1)]
        B=mp.matrix(dimension,k)
        for h in range(k):
            for j in range(d):
                B[j,h]=posterior[h][-1]-posterior[h][j]-conditional[h]*(group_posterior[-1]-group_posterior[j])
        V=L*V+B;A=L*A;current,previous=following,old_current
    residual=mp.matrix([a-b for a,b in zip(current+previous,initial)])
    J=mp.matrix(dimension,dimension+k)
    for i in range(dimension):
        for j in range(dimension):J[i,j]=A[i,j]-int(i==j)
        for h in range(k):J[i,dimension+h]=V[i,h]
    return max(abs(v) for v in residual),residual,J,phases,r


def correct(K,c,values,background,group,tolerance):
    def evaluator(v):
        error,residual,J,_,_=evaluate(K,c,v,background,group)
        return error,residual,J
    result,error,iteration=newton(values,[],[],[],[],tolerance,evaluator)
    if result is None:return None,error,iteration,'correction failed'
    phases=evaluate(K,c,result,background,group)[3]
    gap=min(max(abs(a-b) for a,b in zip(phases[i],phases[j])) for i in range(6) for j in range(i))
    if gap<mp.mpf('1e-5'):return None,error,iteration,'phase collapse'
    return result,error,iteration,'corrected'
