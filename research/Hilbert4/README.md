# Chemical Hilbert numbers · local focus calculations
AlphaBetaGammaChi with Codex. Preliminary research for [the planar network problem](https://lefttosolve.com/biology/p/planar-mass-action-hilbert-number).

Run python3 focal.py then python3 family.py with Python 3.9 or newer and assertions enabled. No dependencies.

The six rational reactions give x'=5/2-6x+2x²+x²y and y'=1/2+x-x²y.
In u=x−1, v=5/2−x−y the linear part is (−v,u).
For H starting with u²+v², cancel every nonradial term of its derivative through degree ten. Set the pure u coefficient of each even correction to zero. The coefficients of (u²+v²)^2 through (u²+v²)^5 in the derivative are 0, 55/24, −153745/2304, 1097593867/442368. Higher coefficients depend on normalization. This is a second-order weak focus. It does not certify any limit cycles or improve a record.
