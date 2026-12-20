"""Exact certificates and independent real-frequency scattering checks.
Run with Python >=3.10, numpy, scipy and sympy. No external data."""
from math import pi
import numpy as np
import sympy as s
from scipy.integrate import solve_ivp
from functools import lru_cache

y = s.symbols("y", real=True)
w = y*(1-y)
def metric(sign):
    return s.expand((1-y)**2*(1-w+sign*w**2*(2*y-1)/2))
def minimum_coefficient(poly,n=10):
    q=s.Poly(s.cancel(poly),y)
    assert q.degree()<=n
    coeff=[sum(q.nth(j)*s.binomial(k,j)/s.binomial(n,j) for j in range(k+1)) for k in range(n+1)]
    assert s.expand(sum(c*s.binomial(n,k)*y**k*(1-y)**(n-k) for k,c in enumerate(coeff))-q.as_expr())==0
    return min(coeff)
def certify():
    f,g=metric(1),metric(-1)
    assert s.expand(y**2*f-(1-y)**2*g.subs(y,1-y))==0
    assert (f-g).subs(y,s.Rational(1,4))==-s.Rational(81,8192)
    assert s.integrate(f-g,(y,0,1))==-s.Rational(1,420)
    print('Columns: sign, D-, D+, monotonicity, single peak, scalar integral')
    for sign in (1,-1):
        F=metric(sign); P=y*y*F
        assert F.subs(y,0)==1 and F.diff(y).subs(y,0)==-3
        assert F.subs(y,1)==F.diff(y).subs(y,1)==0 and F.diff(y,2).subs(y,1)==2
        rho=1-F+y*F.diff(y); pt=y*y*F.diff(y,2)/2
        bounds=[minimum_coefficient(h) for h in ((rho-pt)/(y**3*(1-y)),(rho+pt)/y**2,
                 -F.diff(y)/(1-y),-s.cancel(P.diff(y)/w).diff(y))]
        assert bounds[0]>=0 and min(bounds[1:])>0
        print(sign,*bounds,s.integrate(F,(y,0,1)))
        for n in range(1,6):
            # B dx = -y F_y dy when integrated in increasing y.
            assert s.integrate(s.expand(P**(n-1)*(-y*F.diff(y)-(2-s.Rational(1,n))*F)),(y,0,1))==0
    # Non-extremal deformation, tested at endpoints of an affine family.
    for sign in (1,-1):
        F=metric(sign)+y*y*(1-y)/10
        rho=1-F+y*F.diff(y); pt=y*y*F.diff(y,2)/2
        assert min(minimum_coefficient(q) for q in ((rho-pt)/y**3,(rho+pt)/y**2,-F.diff(y)))>=0
    print('Exact tests passed. Scalar log-area gap = -pi/840 = %.12g'%(-pi/840))
@lru_cache(None)
def functions(sign):
    F=metric(sign)
    return (s.lambdify(y,y*y*F,'math'),s.lambdify(y,-y*F.diff(y),'math'))
def scatter(sign,ell,k,scalar,eps,tol=2.e-10):
    # Cut the physical potential to zero at both y endpoints.
    # psi = c exp(-ikx) + d exp(ikx), outgoing into the horizon initially.
    P,B_over_P=functions(sign)
    def ode(t,u):
        x,c,d=u
        z=np.exp(2j*k*x.real)
        factor=(ell*(ell+1)+scalar*B_over_P(t))/(2j*k)
        return [-1/P(t),factor*(c+d*z),-factor*(c/z+d)]
    sol=solve_ivp(ode,(1-eps,eps),[0j,1+0j,0j],method='DOP853',rtol=tol,atol=tol*0.01)
    assert sol.success
    x,c,d=sol.y[:,-1]
    return 1/abs(c)**2,abs(1-(abs(d/c)**2+1/abs(c)**2))
if __name__=='__main__':
    certify()
    print('cut,spin,ell,k,Gamma_plus,Gamma_minus,delta,max_flux_defect')
    for eps in (0.01,0.005,0.002):
        for spin,ell,k in [(1,1,.25),(1,1,.32),(1,2,.53),(0,0,.12),(0,1,.32)]:
            a,e=scatter(1,ell,k,1-spin,eps)
            b,h=scatter(-1,ell,k,1-spin,eps)
            print(f'{eps},{spin},{ell},{k},{a:.10f},{b:.10f},{a-b:+.4e},{max(e,h):.3e}')
            assert max(e,h)<1e-7
            if spin: assert abs(a-b)<1e-7
            else: assert abs(a-b)>1e-5
