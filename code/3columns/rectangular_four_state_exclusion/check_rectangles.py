#!/usr/bin/env python3
"""Exact integer-polynomial audit for every positive a,b rectangle."""


def clean(p):return {m:c for m,c in p.items() if c}
def add(*terms):
    out={}
    for p in terms:
        for m,c in p.items():out[m]=out.get(m,0)+c
    return clean(out)
def scale(p,c):return clean({m:v*c for m,v in p.items()})
def mul(a,b):
    out={}
    for (i,j),x in a.items():
        for (k,l),y in b.items():
            m=(i+k,j+l);out[m]=out.get(m,0)+x*y
    return clean(out)
def power(p,n):
    result={(0,0):1}
    for _ in range(n):result=mul(result,p)
    return result
def compose(p,a,b):
    return add(*(scale(mul(power(a,i),power(b,j)),c) for (i,j),c in p.items()))


def main():
    one={(0,0):1};a={(1,0):1};b={(0,1):1};ab=mul(a,b)
    pair_den=mul(add(ab,a,b),add(ab,b,one))
    pair_num=mul(add(a,scale(one,2)),add(mul(a,power(b,2)),power(b,2),a))
    gap=add(pair_den,scale(pair_num,-1))
    expected=mul(mul(add(a,one),add(a,scale(b,-1))),add(b,scale(one,-1)))
    assert gap==expected
    den=mul(mul(add(ab,b,one),add(a,b,one)),add(ab,a,one))
    num=mul(mul(mul(b,add(b,scale(one,2))),add(one,scale(a,2))),add(power(a,2),scale(one,2)))
    f=add(den,scale(num,-1))
    # Output variables now represent u,v, respectively.
    u,v=a,b
    substituted=compose(f,add(one,v),add(one,v,u))
    positive={(3,2):1,(3,1):3,(3,0):2,(2,3):2,(2,2):11,(2,1):16,(2,0):6,
              (1,4):1,(1,3):8,(1,2):20,(1,1):15,(0,3):2,(0,2):3}
    assert substituted==positive
    assert all(c>0 for c in positive.values())
    assert positive[(2,0)]==6 and positive[(0,2)]==3
    print('EXACT PASS: pair-product factorization and positive quadrant polynomial identity.')
    print('Every nonconstant positive two-parameter rectangle is excluded analytically.')
    print('Cyclic time/column conjugacy and generic multiplicative necessity are separate proof steps.')


if __name__=='__main__':main()
