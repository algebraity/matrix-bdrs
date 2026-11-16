#!/usr/bin/env python3
"""Six-step log recurrence with arbitrary controlled positive row weights.

Raw controlled weights are exponentials. Normalizing all row weights
does not change the projective map. The parameter forcing is the
difference of two row posteriors, hence bounded by one in magnitude.
"""
import mpmath as mp

from merge_six_columns import log_step


def weights(values,fixed,controlled,state_dimension):
    raw=fixed[:]
    for i,value in zip(controlled,values[state_dimension:]):raw[i]=mp.exp(value)
    assert min(raw)>=0 and sum(raw)>0
    return [v/sum(raw) for v in raw]


def evaluate(K,c,values,fixed,controlled,anchor=None):
    d=len(c)-1;dimension=2*d;k=len(controlled)
    assert len(values)==dimension+k and len(set(controlled))==k
    r=weights(values,fixed,controlled,dimension)
    initial=values[:dimension];current,previous=initial[:d],initial[d:]
    A=mp.eye(dimension);V=mp.matrix(dimension,k);phases=[];first=None
    for phase in range(6):
        phases.append(current[:])
        following,old_current,L=log_step(K,r,c,current,previous)
        z=[mp.exp(2*a-b) for a,b in zip(current,previous)]+[mp.mpf(1)]
        den=[sum(a*b for a,b in zip(row,z)) for row in K]
        D=[sum(ri*row[j]/v for ri,row,v in zip(r,K,den)) for j in range(d+1)]
        B=mp.matrix(dimension,k)
        for h,i in enumerate(controlled):
            last=r[i]*K[i][-1]/(den[i]*D[-1])
            for j in range(d):B[j,h]=last-r[i]*K[i][j]/(den[i]*D[j])
        if phase==0:first=(following[:],L.copy(),B.copy())
        V=L*V+B;A=L*A;current,previous=following,old_current
    residual=[a-b for a,b in zip(current+previous,initial)]
    J=mp.matrix(dimension+int(anchor is not None),dimension+k)
    for i in range(dimension):
        for j in range(dimension):J[i,j]=A[i,j]-int(i==j)
        for h in range(k):J[i,dimension+h]=V[i,h]
    if anchor is not None:
        coordinate,ratio=anchor
        assert 0<=coordinate<d and ratio>0 and ratio!=1
        following,L,B=first
        residual.append(initial[coordinate]-following[coordinate]-mp.log(ratio))
        for j in range(dimension):J[dimension,j]=int(j==coordinate)-L[coordinate,j]
        for h in range(k):J[dimension,dimension+h]=-B[coordinate,h]
    residual=mp.matrix(residual)
    return max(abs(v) for v in residual),residual,J,phases,r


def correct(K,c,values,fixed,controlled,tolerance,anchor=None,max_iterations=80):
    for iteration in range(max_iterations):
        error,residual,J,phases,_=evaluate(K,c,values,fixed,controlled,anchor)
        if error<tolerance:
            gap=min(max(abs(a-b) for a,b in zip(phases[i],phases[j])) for i in range(6) for j in range(i))
            if gap<mp.mpf('1e-5'):return None,error,iteration,'phase collapse'
            return values,error,iteration,'corrected'
        try:delta=J.T*mp.lu_solve(J*J.T,residual)
        except (ZeroDivisionError,ValueError):return None,error,iteration,'rank loss'
        maximum=max(abs(v) for v in delta);step=min(mp.mpf(1),2/maximum) if maximum else mp.mpf(1)
        for _ in range(35):
            trial=[v-step*x for v,x in zip(values,delta)]
            if max(abs(v) for v in trial)<1024 and evaluate(K,c,trial,fixed,controlled,anchor)[0]<error:
                values=trial;break
            step/=2
        else:return None,error,iteration,'line search stalled'
    return None,error,max_iterations,'iteration limit'
