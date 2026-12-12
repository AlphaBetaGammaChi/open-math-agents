"""M3 system with equilibrium (1, 3/2) and linear rotation in u=x-1, v=5/2-x-y."""
from focal import F, focal
# Each row is reactant, product, rate. X loss includes the X -> Y contribution.
reactions=[((0,0),(1,0),F(5,2)), ((0,0),(0,1),F(1,2)),
 ((1,0),(0,1),1),((1,0),(0,0),5),((2,0),(3,0),2),((2,1),(3,0),1)]
def expand():
    from math import comb
    terms=[{},{}]
    for r,p,k in reactions:
        assert max(sum(r),sum(p))<=3 and k>0
        for i in range(2):
            terms[i][r]=terms[i].get(r,0)+k*(p[i]-r[i])
    P,Q={},{}
    for axis,row in enumerate(terms):
        for (a,b),coef in row.items():
            assert b<=1
            for j in range(a+1):
                for m,n,z in ([(0,0,F(3,2)),(1,0,-1),(0,1,-1)] if b else [(0,0,1)]):
                    idx=j+m,n
                    value=coef*comb(a,j)*z
                    if not axis: P[idx]=P.get(idx,0)+value
                    Q[idx]=Q.get(idx,0)-value
    assert P.pop((0,1))==-1 and Q.pop((1,0))==1
    return tuple({k:v for k,v in R.items() if v} for R in (P,Q))
if __name__=='__main__':
    P,Q=expand()
    print(P,Q)
    r=focal(P,Q)
    print(*r)
    assert r[0]==0 and r[1]!=0
