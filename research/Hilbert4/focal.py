"""Exact local focus screening for u'=-v+P, v'=u+Q. No existence claim."""
from fractions import Fraction as F
from math import comb

def solve(A):
    n=len(A)
    B=[list(map(F,r)) for r in A]
    for i in range(n):
        j=next(j for j in range(i,n) if B[j][i])
        B[i],B[j]=B[j],B[i]
        B[i]=[x/B[i][i] for x in B[i]]
        for k in range(n):
            if k!=i:
                B[k]=[x-B[k][i]*y for x,y in zip(B[k],B[i])]
    z=[r[-1] for r in B]
    assert all(sum(a*b for a,b in zip(row,z))==row[-1] for row in A)
    return z

def focal(P,Q,order=4):
    # dictionaries indexed by (u exponent,v exponent)
    assert all(i+j>=2 and min(i,j)>=0 and isinstance(c,(int,F))
               for p in (P,Q) for (i,j),c in p.items())
    H={2:[1,0,1]}
    result=[]
    for d in range(3,2*order+3):
        even=(d%2==0)
        n=d+1+even
        A=[[0]*(n+1) for _ in range(n)]
        for j in range(d+1):
            if j: A[j-1][j]+=j
            if j<d: A[j+1][j]-=d-j
            if even and j%2==0: A[j][d+1]=-comb(d//2,j//2)
        if even: A[-1][0]=1
        for axis,p in enumerate((P,Q)):
            for (a,b),c in p.items():
                k=d+1-a-b
                for j,h in enumerate(H.get(k,[])):
                    factor=j if axis else k-j
                    if factor: A[j+b-axis][-1]-=h*c*factor
        sol=solve(A)
        H[d]=sol[:d+1]
        if even: result.append(sol[-1])
    return result

if __name__=='__main__':
    zero=[0]*4
    assert focal({(2,0):1},{(1,1):-2})==zero # Hamiltonian
    for m in range(1,5):
        assert focal({(2*m-2*j+1,2*j):comb(m,j) for j in range(m+1)},
                     {(2*m-2*j,2*j+1):comb(m,j) for j in range(m+1)})==[2*(i==m) for i in range(1,5)]
    # Brusselator A=1,B=2; u=x-1,v=3-x-y
    r=focal({(1,1):-2,(3,0):-1,(2,1):-1},{})
    assert r[0]==F(-3,4)
    print("Six checks passed. Brusselator:",*r)
