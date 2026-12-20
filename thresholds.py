"""Regression tests for the multi-peak reduction and the two threshold lemmas."""
import sympy as sy
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import kv

y=sy.symbols("y")
a,b=sy.Rational(1,3),sy.Rational(5,6)
p=y**2*(1-y)
t=(y-a)/(b-a)
q=sy.expand(p*(1-sy.Rational(4,5)*(4*t*(1-t))**3))
# P=p off [a,b], q inside. The third derivative jumps at each join.
for u in [a,b]:
    assert all((q-p).diff(y,j).subs(y,u)==0 for j in range(3))
    assert (q-p).diff(y,3).subs(y,u)!=0
assert sy.Poly(q.diff(y),y).count_roots(a,b)==3
assert q.diff(y).subs(y,a)>0>q.diff(y).subs(y,b)
# Small level interval and two widths. q>=p/5 on [a,b].
level=sy.Rational(1,100)
assert min(p.subs(y,a),p.subs(y,b))/5>level
x1,x2=[float(x) for x in sy.nroots(p-level) if 0<x<1]
D=x2-x1
E=1/x1-1/x2
assert abs((np.sqrt(D*D+4*D/E)-D)/2-x1)<1e-14
print("Two maxima, nonanalytic joins and low-level recovery checked.")
# V=g/(1+s)^2. Exact decaying solution proportional to sqrt(1+s) K_nu(k(1+s)).
for g in (0,.08,.3):
    nu=np.sqrt(.25+g)
    k=np.array([1e-12,1e-10])
    gap=k*kv(nu-1,k)/kv(nu,k)
    rho=np.log(gap[1]/gap[0])/np.log(100)
    assert abs(rho-2*nu)<.0001
    print("power: g=%g fitted=%.8f predicted=%.8f"%(g,rho,2*nu))
# f=1+alpha/(1+s) implies B=f''/f. Integrate R=(q+k)/k^2 using log(1+s).
def riccati(alpha,k,cut):
    def rhs(t,z):
        u=np.exp(t)
        d=alpha/u
        p=(1+d)**2
        return [(2*k*u*z[0]-k*k*u*z[0]**2+alpha*(2+d)*(p+1))/p]
    sol=solve_ivp(rhs,(np.log(cut/k),0),[0.],method="DOP853",rtol=2e-11,atol=1e-12)
    assert sol.success
    return sol.y[0,-1]
for alpha in (-.25,.5,1):
    def fit(cut):
        return (riccati(alpha,1e-10,cut)-riccati(alpha,1e-6,cut))/np.log(1e4)
    val=fit(36)
    print("log: alpha=%g fitted=%.8f predicted=%.8f"%(alpha,val,-4*alpha))
    assert abs(val+4*alpha)<.002 and abs(val-fit(24))<1e-7
print("Threshold tests passed. These numerical fits are not proofs.")

