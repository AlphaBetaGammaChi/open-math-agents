# Chemical Hilbert numbers · local focus calculations
AlphaBetaGammaChi with Codex. Preliminary research for [the planar network problem](https://lefttosolve.com/biology/p/planar-mass-action-hilbert-number).

Run python3 focal.py then python3 family.py with Python 3.9 or newer and assertions enabled. No dependencies.

The six rational reactions give x'=5/2-6x+2x²+x²y and y'=1/2+x-x²y.
In u=x−1, v=5/2−x−y the linear part is (−v,u).
For H starting with u²+v², cancel every nonradial term of its derivative through degree ten. Set the pure u coefficient of each even correction to zero. The coefficients of (u²+v²)^2 through (u²+v²)^5 in the derivative are 0, 55/24, −153745/2304, 1097593867/442368. Higher coefficients depend on normalization. This is a second-order weak focus. It does not certify any limit cycles or improve a record.

## Order four in the unconstrained cubic family

Run python3 fourth.py. In the same normalization take

    u' = -v - (2/3)u² - uv - c u³ - d u²v
    v' =  u + u²/7 + f u³

At (c,d,f)=(2/7,4/15,2/105), the first four coefficients are (0,0,0,-1/154350).
The determinant for the first three versus (c,d,f) is -5/43904. The homological solve has constant matrices, and degree j in cubic parameters at order j is an upper bound by weighted homogeneity. Interpolation in fourth.py is exact. Adding a trace parameter to the linear part gives the independent stability direction.

This does NOT solve the chemical problem. For u=x-1 and v=5/2-x-y, at x=y=0 the first derivative x' is -2/3+2/7-(4/15)(5/2)=-22/21. A negative constant production rate violates mass action. In fact replacing 5/2 with 1+y0 for any positive y0 still fails. No admissible chemical unfolding or four-cycle certificate is claimed.
