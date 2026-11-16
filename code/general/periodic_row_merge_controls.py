"""Live-kernel row merging with positive conditional masses throughout.

The removed row's anchored log ratios interpolate to a live target row's
anchored log ratios. At t=1 these rows are proportional and their masses
can be combined. Existing numerical deletion code stays unchanged.
"""
import mpmath as mp
import periodic_row_kernel_controls_generic as full


def expanded(base, removed, target, parameter, values):
    m, d = len(base), len(base[0])-1
    assert 0 <= removed < m and 0 <= target < m and removed != target
    assert 0 <= parameter <= 1
    prefix = 2*d+m-1
    live = [i for i in range(m) if i != removed]
    assert len(values) == prefix+d*(m-1)
    control = {i:values[prefix+d*a:prefix+d*(a+1)] for a,i in enumerate(live)}
    merged = []
    for i in range(m):
        if i == removed:
            merged.extend(parameter*(mp.log(base[target][j]/base[target][-1])
                          -mp.log(base[removed][j]/base[removed][-1])+control[target][j])
                          for j in range(d))
        else:
            merged.extend(control[i])
    return values[:prefix]+merged


def evaluate(base,c,removed,target,parameter,values):
    m,d = len(base),len(c)-1
    prefix = 2*d+m-1
    all_rows = list(range(m))
    result = full.evaluate(base,c,all_rows,[mp.mpf(0)]*m,
                           expanded(base,removed,target,parameter,values))
    error,f,j,phases,r,kernel = result
    reduced = mp.matrix(2*d,len(values))
    for h in range(2*d):
        for a in range(prefix):
            reduced[h,a] = j[h,a]
        for a,i in enumerate(i for i in range(m) if i != removed):
            for column in range(d):
                reduced[h,prefix+d*a+column] = j[h,prefix+d*i+column]
                if i == target:
                    reduced[h,prefix+d*a+column] += parameter*j[h,prefix+d*removed+column]
    return error,f,reduced,phases,r,kernel


def correct(base,c,removed,target,parameter,values,tolerance):
    for iteration in range(80):
        error,f,j,phases,_,_ = evaluate(base,c,removed,target,parameter,values)
        if error < tolerance:
            gap = min(max(abs(x-y) for x,y in zip(phases[a],phases[b]))
                      for a in range(6) for b in range(a))
            if gap < mp.mpf('1e-5'):
                return None,error,iteration,'phase collapse'
            return values,error,iteration,'corrected'
        try:
            delta = j.T*mp.lu_solve(j*j.T,f)
        except (ZeroDivisionError,ValueError):
            return None,error,iteration,'rank loss'
        size = max(map(abs,delta))
        step = min(mp.mpf(1),2/size) if size else mp.mpf(1)
        for _ in range(35):
            trial = [v-step*x for v,x in zip(values,delta)]
            if max(map(abs,trial)) < 1024 and evaluate(base,c,removed,target,parameter,trial)[0] < error:
                values = trial
                break
            step /= 2
        else:
            return None,error,iteration,'line search stalled'
    return None,error,80,'iteration limit'
