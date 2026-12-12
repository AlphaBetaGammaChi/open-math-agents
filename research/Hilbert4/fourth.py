"""Rational planar cubic screen. The displayed translation fails mass action."""
from focal import F, focal
from itertools import permutations
from math import comb
a=F(-2,3)
base=[F(2,7),F(4,15),F(2,105)]
def evaluate(c,d,f,order=4):
    return focal({(2,0):a,(1,1):-1,(3,0):-c,(2,1):-d},
                 {(2,0):F(1,7),(3,0):f},order)
def jac():
    # Weight m-1 for degree-m vector terms. V_j has weight 2j,
    # so its degree in cubic coefficients is at most j (j <= 3).
    A=[]
    for j in range(3):
        row=[]
        for i in range(3):
            ys=[evaluate(*(x+(k if l==i else 0) for l,x in enumerate(base)),order=3)[j] for k in range(4)]
            row.append((-11*ys[0]+18*ys[1]-9*ys[2]+2*ys[3])/6)
        A.append(row)
    return A
if __name__=='__main__':
    vals=evaluate(*base)
    assert vals==[0,0,0,F(-1,154350)]
    A=jac()
    det=sum((-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))*A[0][p[0]]*A[1][p[1]]*A[2][p[2]] for p in permutations(range(3)))
    print(vals,A,det)
    assert det
