"""Column merging with free positive column probabilities.

The audited physical kernel/row-mass path is unchanged. Add n-1 column
log ratios, with the last column as reference. Unequal masses in the
merged pair are allowed; the endpoint compression is handled by the
driver and independently checked against raw quotient iterations.
"""
import mpmath as mp
import merge_periodic_cycle_columns as physical


def core_count(base,c0,h):
    return 2*(len(c0)-1)+len(base)-1+len(physical.coordinate_pairs(len(base),len(c0),h))


def physical_data(base,c0,h,parameter,values):
    d=len(c0)-1
    count=core_count(base,c0,h)
    assert len(values)==count+d
    k,r,_=physical.physical_data(base,c0,h,parameter,values[:count])
    raw=[mp.exp(x) for x in values[count:]]+[mp.mpf(1)]
    return k,r,[x/sum(raw) for x in raw]


def evaluate(base,c0,h,parameter,values,targets=None):
    m,n=len(base),len(c0);d=n-1;sd=2*d
    count=core_count(base,c0,h)
    controls=physical.coordinate_pairs(m,n,h)
    k,r,c=physical_data(base,c0,h,parameter,values)
    pars=len(values)-sd
    a,v=mp.eye(sd),mp.matrix(sd,pars)
    cur,prev=values[:d],values[d:sd]
    phases=[];first=None;first_derivative=None
    for time in range(6):
        phases.append(cur[:])
        nxt,old_cur,lag=physical.fixed.log_step(k,r,c,cur,prev)
        z=[mp.exp(2*x-y) for x,y in zip(cur,prev)]+[mp.mpf(1)]
        den=[sum(x*y for x,y in zip(row,z)) for row in k]
        gradient=[sum(r[i]*k[i][j]/den[i] for i in range(m)) for j in range(n)]
        posterior=[[r[i]*k[i][j]/(den[i]*gradient[j]) for j in range(n)] for i in range(m)]
        probability=[[k[i][j]*z[j]/den[i] for j in range(n)] for i in range(m)]
        b=mp.matrix(sd,pars)
        for i in range(m-1):
            for j in range(d):b[j,i]=posterior[i][-1]-posterior[i][j]
        for axis,(i,column) in enumerate(controls):
            last_derivative=parameter if column==h else mp.mpf(0)
            mean=probability[i][column]+last_derivative*probability[i][-1]
            for j in range(d):
                b[j,m-1+axis]=(posterior[i][-1]*(last_derivative-mean)
                    -posterior[i][j]*(int(j==column)-mean))
        for j in range(d):b[j,count-sd+j]=1
        a,v=lag*a,lag*v+b
        if time==0:
            first=nxt[:];first_derivative=mp.matrix(d,len(values))
            for j in range(d):
                for axis in range(sd):first_derivative[j,axis]=a[j,axis]
                for axis in range(pars):first_derivative[j,sd+axis]=v[j,axis]
        cur,prev=nxt,old_cur
    f=mp.matrix([x-y for x,y in zip(cur+prev,values[:sd])])
    jmat=mp.matrix(sd,len(values))
    for i in range(sd):
        for axis in range(sd):jmat[i,axis]=a[i,axis]-int(i==axis)
        for axis in range(pars):jmat[i,sd+axis]=v[i,axis]
    if targets is not None:
        keep=[j for j in range(d) if j!=h]
        assert len(targets)==3 and all(len(row)==len(keep) for row in targets)
        full=mp.matrix(sd+3*len(keep),1)
        derivative=mp.matrix(full.rows,len(values))
        for i in range(sd):
            full[i]=f[i]
            for axis in range(len(values)):derivative[i,axis]=jmat[i,axis]
        for axis,j in enumerate(keep):
            i=sd+axis;full[i]=values[j]-targets[0][axis];derivative[i,j]=1
            i+=len(keep);full[i]=values[d+j]-targets[1][axis];derivative[i,d+j]=1
            i+=len(keep);full[i]=first[j]-targets[2][axis]
            for x in range(len(values)):derivative[i,x]=first_derivative[j,x]
        f,jmat=full,derivative
    return max(map(abs,f)),f,jmat,phases


def source_targets(base,c0,h,values):
    d=len(c0)-1
    keep=[j for j in range(d) if j!=h]
    k,r,c=physical_data(base,c0,h,mp.mpf(0),values)
    first=physical.fixed.log_step(k,r,c,values[:d],values[d:2*d])[0]
    return [[values[j] for j in keep],[values[d+j] for j in keep],[first[j] for j in keep]]


def correct(base,c0,h,parameter,values,tolerance,targets=None):
    for iteration in range(80):
        error,f,j,phases=evaluate(base,c0,h,parameter,values,targets)
        if error<tolerance:
            gap=min(max(abs(x-y) for x,y in zip(phases[a],phases[b]))
                    for a in range(6) for b in range(a))
            if gap<mp.mpf('1e-5'):return None,error,iteration,'phase collapse'
            return values,error,iteration,'corrected'
        try:delta=j.T*mp.lu_solve(j*j.T,f)
        except (ZeroDivisionError,ValueError):return None,error,iteration,'rank loss'
        size=max(map(abs,delta));step=min(mp.mpf(1),2/size) if size else mp.mpf(1)
        for _ in range(35):
            trial=[x-step*y for x,y in zip(values,delta)]
            if max(map(abs,trial))<1024 and evaluate(base,c0,h,parameter,trial,targets)[0]<error:
                values=trial;break
            step/=2
        else:return None,error,iteration,'line search stalled'
    return None,error,80,'iteration limit'
