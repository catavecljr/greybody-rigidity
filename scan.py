"""Run next to verify.py. Takes about a minute on a laptop."""
from verify import scatter
import csv
with open("scan.csv","w",newline="",encoding="utf8") as fp:
    w=csv.writer(fp)
    w.writerow(["k","scalar_plus","scalar_minus","difference","max_flux_defect"])
    for i in range(40,241,2):
        k=i/1000
        a,e=scatter(1,0,k,1,.005)
        b,g=scatter(-1,0,k,1,.005)
        w.writerow([k,a,b,a-b,max(e,g)])
        assert max(e,g)<1e-7

from verify import metric, y, s
e=s.Rational(1,200)
bound=0
for sign in (1,-1):
    q=-y*metric(sign).diff(y)
    tail=s.integrate(q,(y,0,e))+s.integrate(q,(y,1-e,1))
    bound+=tail*4/(3*s.sqrt(3))/(2*s.Rational(13,100))
assert bound < s.Rational(367,1000000)
print("Truncation bound on probability difference at k=0.13:",float(bound))

