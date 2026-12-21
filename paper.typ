#set document(title:"Two-field greybody rigidity for spherical black-hole exteriors",author:"张皓钦",keywords:("inverse scattering","greybody factors","black holes"))
#set page(paper:"a4",margin:(x:26mm,top:24mm,bottom:24mm),numbering:"1",number-align:center,header:context if counter(page).get().first()>1 {set text(size:9pt); [#smallcaps[Two-field greybody rigidity] #h(1fr) _张皓钦_ #line(length:100%,stroke:.35pt)]})
#set text(font:("Libertinus Serif","Microsoft YaHei"),size:11pt,lang:"en")
#set par(justify:true,leading:.565em,spacing:.65em)
#set heading(numbering:"1.1")
#show heading.where(level:1):set text(size:14pt)
#show heading.where(level:2):set text(size:11.8pt)
#show heading:set block(above:1.25em,below:.58em,sticky:true)
#set math.equation(numbering:"(1)")
#show math.equation.where(block:true):set block(above:.65em,below:.65em)
#let arxiv(id)=link("https://arxiv.org/abs/"+id)[arXiv:#id]
#let refeq(label)=context link(label,numbering("(1)",..counter(math.equation).at(label)))
#let sub(body)=heading(level:2,body)
#let cap(n,body)=block(sticky:true,above:1em,below:.4em)[#set text(size:10pt)
#align(center)[*Table #n.* #body]]
#align(center)[
#set par(justify:false,leading:.35em)
#text(size:19pt,weight:"bold")[Two-field greybody rigidity for #linebreak() spherical black-hole exteriors]
#v(2mm)
#text(size:12pt)[张皓钦] #linebreak()
#text(size:10.5pt)[_Shanghai Jiao Tong University_] #linebreak()
#v(1mm)
#text(size:10pt)[21 December 2026 · Preprint, version 1.1.0]
]
#v(2mm)
#block(inset:(x:5mm))[
#set text(size:10.2pt)
*Abstract.* We study a four-dimensional static spherical metric determined by one radial function. For asymptotically flat exteriors we prove uniqueness from all positive-frequency, mode-resolved transmission probabilities of Maxwell and minimally coupled massless scalar test fields for simple horizons and for double horizons satisfying the dominant energy condition. The proof allows arbitrary interior peaks and only two continuous derivatives in reciprocal radius. Two families of trace moments locate the exterior tails and fix the intervening tortoise length. A bounded-type interpolation argument and distinct threshold asymptotics then recover the compact middle. We also give an exact Maxwell counterexample and a failure of uniform stability near extremality.

*Keywords:* Inverse scattering, greybody factors, Weyl functions, extremal horizons. #linebreak()
*2020 Mathematics Subject Classification:* 81U40, 83C57, 34B24.
]
= Introduction
Can two different black-hole exteriors transmit the same fraction of incident radiation at every frequency and angular momentum? A single real scattering potential and its mirror have identical transmission probabilities. The geometric question is whether the same ambiguity persists across an entire family of partial waves constrained by a common metric.

The data retain angular labels and omit phases. They differ from the thermal sum in [1] and from fixed-energy Dirac data in a parametrized family [5]. We combine scattering invariants [2,3] and branch reconstruction ideas [4] with a comparison of the two known tails. A general survey is [7]. The proof uses exact data and makes no inference about practical access to a scalar probe.

We first exhibit two distinct extremal metrics that Maxwell transmission cannot separate. A scalar sum rule distinguishes them. For the general two-field problem we recover both exterior tails from low superlevel sets, even when higher levels have many components. The remaining comparison takes place on a compact interval. The small-energy behavior of the two ends constrains its transfer matrix and yields the uniqueness result in Theorem 1.

= Geometry and scattering data
Use $G=c=1$ and the areal radius $r$. The Killing time is normalized at infinity. Set $y=1/r$, $h=1/r_H$, and write
$ d s^2 = -F(y) d t^2 + F(y)^(-1) d r^2 + r^2 d Omega^2,
 quad 0 < y < h. $
Assume $F in C^2 ([0,h])$, $F(0)=1$, $F>0$ in the interior and $F(h)=0$. At $h$ either $F_y (h)<0$, or $F_y (h)=0$ and $F_(y y)(h)>0$. These are the simple and double cases. The ADM mass is $-(F_y (0))/2$. This metric ansatz imposes a physical restriction once $r$ has been fixed by sphere area. The exteriors need not be vacuum solutions or share a matter Lagrangian.

#sub[From wave equations to one-dimensional scattering]
Define the tortoise coordinate $x$ by $(d x)/(d r)=1/F$ and choose any additive constant. Put
$ P(y)=y^2 F(y), quad y'(x)=-P(y), quad A(x)=P(y(x)), quad
 B(x)=(r''(x))/(r(x))=-y F_y (y) P(y). $
Primes on functions of $x$ denote $x$ derivatives. The horizon is at $x=-infinity$ and spatial infinity at $x=+infinity$. For $lambda=ell(ell+1)$ the radial equations for source-free test Maxwell waves and a massless minimally coupled test scalar are
$ -u''+V u=k^2 u, quad
 V_"em"=lambda A quad (ell>=1), quad V_"sc"=lambda A+B quad (ell>=0). $
Indeed, the scalar substitution is $phi=e^(-i k t) Y_(ell m) u/r$. For Maxwell one may use an axial vector harmonic $cal(A)_a=e^(-i k t) u epsilon_a^b nabla_b Y_(ell m)$ on the sphere with vanishing time and radial components. The sphere divergence of its curl gives the angular eigenvalue $-lambda$, and Maxwell duality supplies the other parity. These are test fields, without coupled metric perturbations.

Both potentials belong to $L^1 inter L^infinity$ since $integral A d x=h$ and $B/A$ is bounded. Also $A',A''$ are continuous, bounded and integrable by $partial_x=-P partial_y$. Neither operator has negative eigenvalues. For the scalar, on compactly supported smooth functions, $W=r'/r$ gives
$ -partial_x^2+B=(partial_x+W)(-partial_x+W), $
and the angular term is nonnegative. This argument allows $B$ to change sign.

#sub[Scattering data and main theorem]
At each measured $ell$ we know $Gamma(k)=|T(k)|^2$ for all $k>0$ in common units. For the moment extraction in Section 4.3 alone, any infinite set per probe suffices. The full theorem uses the Maxwell sampling condition in Section 5.2 and the scalar monopole in addition to infinitely many scalar channels. Write $L(k)=-log Gamma(k)$. A time-normalization ambiguity would change the frequency scale.

*Theorem 1 (two probes).* Let two profiles as specified above have equal data for both fields at every allowed multipole. Then $h$ and the endpoint germs agree. At a simple horizon the profiles agree everywhere. At a double horizon put
$ C=(h^2 F_(y y) (h))/2, quad M=-(F_y (0))/2. $
Uniqueness holds unless $C=1$ and $M h=±1$ simultaneously. Even in this last case there is uniqueness if both profiles satisfy the dominant energy condition, or if both optical profiles are strictly single-peaked.

= An electromagnetic ambiguity at extremality
Take $h=1$, $w=y(1-y)$, $sigma in {+1,-1}$ and
$ F_sigma (y)=(1-y)^2 [1-w+sigma/2 w^2 (2y-1)], quad P_sigma (y)=y^2 F_sigma (y). $
Since $0<=w<=1/4$, the bracket is at least $1-1/4-1/32>0$. Each profile has $F_y (0)=-3$ and a double zero with $F_(y y)(1)=2$. Thus both have $M=3/2$, horizon area $4pi$, and zero surface gravity. The double zero is a regular Killing horizon in ingoing coordinates, where the radial metric is $-F d v^2+2 d v d r$. These are exterior models. No specific global collapse or interior is assumed.

They are inequivalent as normalized spherical exteriors. At a sphere of invariant radius $r=4$ one finds
$ F_+ (1/4)-F_- (1/4)=-81/8192. $
Here $F=g(nabla r,nabla r)$ is itself invariant at fixed areal radius.

#sub[Why every electromagnetic partial wave agrees]
The optical profiles satisfy $P_- (y)=P_+ (1-y)$. Fix both origins at $y=1/2$. Uniqueness of $y'=-P(y)$ gives $y_- (x)=1-y_+ (-x)$ and therefore $A_- (x)=A_+ (-x)$. Full-line reflection interchanges left and right incidence. The two transmission amplitudes agree by constancy of the Wronskian of the two outgoing Jost solutions. Thus
$ Gamma_("em",+)(k,ell)=Gamma_("em",-)(k,ell) quad (k>0, thin ell>=1). $
This does not imply equality of reflection phases. Reflection in reciprocal radius is related to interchanging the two ends under an extremal conformal inversion [6].

#sub[One scalar channel separates the pair exactly]
For the real integrable potentials here the first trace formula without bound states [3] gives $integral_0^infinity L(k) d k=pi/2 integral_RR V d x$. In particular,
$ integral_RR B d x=integral_0^h -y F_y d y=integral_0^h F d y. $
The last integral is $79/280$ for the plus profile and $239/840$ for the minus profile. The angular terms cancel, so for every fixed allowed scalar multipole
$ integral_0^infinity [L_("sc",+)(k,ell)-L_("sc",-)(k,ell)] d k = -pi/840. $
This is a difference of integrals of negative logarithms in horizon-radius units. It is not a constant difference of probabilities. Extremality also precludes interpreting the example as a measurement of a nonzero thermal Hawking flux.

== Energy conditions and loss of uniform stability
Regard the Einstein tensor as defining an effective stress tensor $T=G/(8pi)$, with zero cosmological constant. Substitution in the static orthonormal frame gives $p_r=-rho$ and
$ 8pi rho=y^2 (1-F+y F_y), quad 8pi p_t=y^4 F_(y y)/2. $
The dominant energy condition reduces to $D_+ >=0$ and $D_- >=0$, where $D_±=1-F+y F_y ± y^2 F_(y y)/2$. This checks the effective stress tensor only. No assertion of causal matter dynamics or linear stability follows.

*Polynomial certificate.*
For a polynomial $q=sum_j a_j y^j$ of degree at most 10, its degree-10 Bernstein coefficients are $b_k=sum_(j=0)^k a_j binom(k,j)/binom(10,j)$. The Bernstein basis is nonnegative and sums to one, hence $q>=min_k b_k$ on the unit interval. Table 1 lists these minima after cancellation of the indicated factors. Set $Q=P_y/w$.

#block(breakable:false)[#cap(1)[Minimum Bernstein coefficients of the four normalized polynomials.]
#align(center)[#table(columns:(auto,auto,auto,auto,auto),align:center,inset:5pt,stroke:none,table.hline(stroke:.7pt),
[$sigma$],[$D_-/(y^3 (1-y))$],[$D_+/y^2$],[$-F_y/(1-y)$],[$-Q_y$],table.hline(stroke:.4pt),
[$+1$],[$0$],[$5/3$],[$335/252$],[$383/210$],
[$-1$],[$23/10$],[$23/15$],[$79/60$],[$383/210$],table.hline(stroke:.7pt))]]
Both exteriors satisfy the condition. Since $Q(0)=2$ and $Q(1)=-2$, the last column guarantees a single interior peak of $P$. The accompanying script verifies each polynomial identity using exact rational arithmetic.

*Approach to extremality.*
For $0<delta<=1/10$ add $delta y^2 (1-y)$ to both $F_sigma$. The horizons become simple with surface gravity $delta/2$, the masses are unchanged and the gap at $r=4$ persists. The increments of $D_-$ and $D_+$ are $delta y^3$ and $delta y^2 (2-5y)$, so the energy inequalities persist. The scalar integral gap in Section 3 is unchanged as well.

Fix $y(0)=1/2$. Continuous dependence for the radial ODE gives pointwise convergence of each $A_(sigma,delta)$ to $A_(sigma,0)$. These nonnegative functions all have integral 1, so convergence is in $L^1$ by Scheffé's lemma. For each fixed $ell$, continuity of $L$ in $L^1$ [3] and the exact reflection at zero imply
$ norm(L_("em",+,delta)-L_("em",-,delta))_(L^1 (0,infinity)) -> 0. $
Thus no uniform inverse modulus controls the metric gap by any fixed finite collection of these norms, or even by $sum_(ell>=1) 2^(-ell) min(1,norm(Delta L_ell)_1)$ by dominated convergence. This concerns that data topology, not every possible high-multipole norm.

= Trace invariants and reconstruction
Write $a(k)=1/(T(k))$. For a real $L^1$ potential without negative eigenvalues the Poisson representation [3, Eq. (4.7) with $gamma=0$] gives
$ H_V (kappa):=log a(i kappa)=kappa/pi integral_0^infinity L(k)/(k^2+kappa^2) d k, quad kappa>0. $ <poisson>
This step matters for inverse-square tails, where a finite first spatial moment cannot be assumed. For large $kappa$ set $R_kappa=(-partial_x^2+kappa^2)^(-1)$ with kernel $e^(-kappa |x-z|)/(2kappa)$. Write $C_m (V)="tr"[(R_kappa V)^m]$ in the cyclic, symmetrized sense below. Then
$ H_V=sum_(m>=1) (-1)^(m+1) (C_m (V))/m. $
Indeed use $K=|V|^(1/2) R_kappa |V|^(1/2) "sgn"(V)$, a trace-class operator by Hilbert–Schmidt factorization through $R_kappa^(1/2)$. Its trace norm is at most $norm(V)_1/(2kappa)$ and its operator norm at most $norm(V)_infinity/kappa^2$. Here $C_m="tr"(K^m)$. The logarithmic determinant expansion follows for large $kappa$, and the tail after $m=n$ is $O(kappa^(-2n-1))$ for fixed potentials.

#sub[Why the determinant equals the inverse transmission amplitude]
On ordered points $x_1<dots<x_m$ the free kernel determinant is $(2kappa)^(-m) product_(j=1)^(m-1)(1-e^(-2kappa(x_(j+1)-x_j)))$ by successive row elimination, starting at the bottom. Thus the Fredholm series for $det(I+K)$ equals the iteration of
$ b(x)=1+integral_x^infinity (1-e^(-2kappa(t-x)))/(2kappa) V(t)b(t) d t, $
evaluated at $x=-infinity$ by a limit. Here $e^(-kappa x)b(x)$ is the right Jost solution, so $b(-infinity)=a(i kappa)$. Both series converge absolutely by the ordered simplex bound. Equivalently one can first take continuous compactly supported truncations and pass in trace norm by the same factorization. This is the one-dimensional Jost–Pais identity.

#sub[Leading term of a cyclic integral]
Put $u_1=u_(m+1)=0$, $d mu_m=2^(-m) exp(-sum_(j=1)^m |u_(j+1)-u_j|) d u_2 dots d u_m$, $c_m=integral d mu_m$. For $m=1$ the mass is $1/2$. Changing variables $x_j=x+u_j/kappa$ in the cyclic trace yields
$ kappa^(2m-1) C_m (V)=integral d mu_m integral_RR product_(j=1)^m V(x+u_j/kappa) d x
 -> c_m integral_RR V^m d x. $
All polynomial moments of $mu_m$ are finite because the path length controls the largest displacement. Dominated convergence uses $|V(x)| norm(V)_infinity^(m-1)$ and continuity. No high-order spatial derivatives are required.

== Angular interpolation and two measures of width
For $n>=1$, let $[lambda^j]_n$ mean coefficient extraction from the interpolating polynomial of degree at most $n$ at $n+1$ distinct measured angular parameters. Use a separate node set for each field if necessary, keeping the nodes fixed as $kappa$ grows. Each $C_m (lambda A+B)$ is a polynomial of degree at most $m$ with top coefficient $C_m (A)$, exactly at every $kappa>0$. Thus in the two expressions
$ [lambda^n]_n H_"em", quad
 [lambda^(n-1)]_n H_"sc"-[lambda^(n-1)]_n H_"em" $
all orders $m<n$ cancel. In the second expression the coefficient for $m=n-1$ is common to both fields. By Section 4, multiplying by $(-1)^(n+1) n kappa^(2n-1)/c_n$ and taking the limit gives respectively
$ integral A^n d x, quad n integral A^(n-1) B d x. $
The remainder estimate persists under each fixed finite linear combination. This avoids angular analytic continuation and a formal exchange of an infinite series with interpolation.

*The width measures.*
From $d x=-(d y)/P$ along increasing $x$, the first integral equals $integral_0^h P^(n-1) d y$. For the second, use $-y F_y=2P/y^2-P_y/y$ and integrate by parts. Since $P^n/y$ vanishes at both ends,
$ integral A^(n-1) B d x = (2-1/n) integral_0^h P^n/y^2 d y. $
Consequently we have every nonnegative integer moment of the pushforwards $mu=P_* (d y)$ and $nu=P_* (F d y)$. These measures are finite and compactly supported. Polynomial density on a common compact interval gives uniqueness, even if the upper bound was not known beforehand. In particular $h=mu(RR)$.

Suppose $P$ is strictly increasing up to its peak and strictly decreasing thereafter. For $0<t<max P$, write ${y:P(y)>t}=(a,b)$. The data give
$ D=mu((t,infinity))=b-a, quad E=integral_((t,infinity)) s^(-1) d nu(s)=1/a-1/b. $ <widths>
Hence $a=(sqrt(D^2+4D/E)-D)/2$ and $b=a+D$.
This determines the superlevel sets for all positive levels. Taking their supremal level at each point recovers $P$ and then $F=P/y^2$, proving the single-peak assertion. In a multiple-barrier problem the same measurements sum over components, so this step alone cannot locate all endpoints.

== Maxwell data for analytic profiles
*Proposition 1.* For profiles real analytic in the open exterior, equality of all Maxwell transmission probabilities implies equality of the optical profiles up to reflection in reciprocal radius. A simple horizon excludes reflection.

_Proof._
Assume now that $F$ is real analytic on $(0,h)$ in addition to the hypotheses in Section 2. Maxwell data alone give $mu$ by Section 4.3. As in related inverse spectral methods [4], a second measure follows from the next term of the cyclic integral. For $p>=2$, extract $[lambda^p]_(p+1) H_"em"$ using $p+2$ nodes. All orders through $p+1$ except $p$ vanish because each term is homogeneous. Therefore this extracts $(-1)^(p+1) (C_p (A))/p$ up to $O(kappa^(-2p-3))$.

*The derivative term.*
In the cyclic formula in Section 4, expand the translated product to second order in $1/kappa$. The linear term integrates to zero by symmetry. Integration by parts gives $integral A^(p-1) A'' d x=-(p-1) integral A^(p-2) (A')^2 d x$. The combined quadratic factor is
$ sum_(i<j) u_i u_j - (p-1)/2 sum_i u_i^2 = -1/2 sum_(i<j) (u_i-u_j)^2. $
Consequently for $d_p=1/2 integral sum_(i<j) (u_i-u_j)^2 d mu_p>0$,
$ kappa^(2p-1) C_p (A)=c_p integral A^p d x
 - d_p/kappa^2 integral A^(p-2) (A')^2 d x + o(kappa^(-2)). $
The factor at $u_1=0$ remains $A(x)$, giving an integrable bound for Taylor remainders after division by $kappa^(-2)$ via bounded first and second derivatives and the finite quadratic moments. Thus all moments of $eta=P_* (P P_y^2 d y)$ are known, since $A'=-P P_y$.

*Branch identification.*
For sufficiently small $t>0$ there are exactly two preimages, $a(t)$ near 0 and $b(t)$ near $h$. This follows from endpoint monotonicity and strict positivity on the remaining compact interval. Set $u=P_y (a)>0$ and $v=-P_y (b)>0$. Change of variables gives
$ (d mu)/(d t)=1/u+1/v, quad 1/t thin (d eta)/(d t)=u+v. $
The sum and product determine the unordered pair. For two candidates their slope functions are analytic on a common small open interval. If $tilde(u)$ is one candidate's left slope then $(tilde(u)-u)(tilde(u)-v)=0$ identically, so one factor vanishes identically. Integrating $a'=1/u$ or $-b'=1/v$ with $a(0)=0$, $b(0)=h$ identifies the left branch directly or by reflection. Analytic continuation on $(0,h)$ gives $tilde(P)=P$ or $tilde(P)(y)=P(h-y)$.

Reflection is sufficient whenever the reflected profile is admissible, by Section 3.1. A simple zero at $h$ cannot become the required quadratic zero at 0. Even a double zero needs leading coefficient one there after reflection. This proves the assertion. #h(1fr) $square$

= Proof of Theorem 1
The proof has three steps. We first locate the unknown compact interval. We then continue the matching identity in angular momentum. Finally, we distinguish the two ends at low energy, using the scalar monopole when the Maxwell exponents coincide.

*Lemma 1 (coincidence of both tails).* Under the joint data hypothesis the functions $P$ coincide in neighborhoods of both endpoints. In a common tortoise coordinate they differ only on a finite interval.

_Proof._ The two pushforwards in Section 4 are determined without a shape assumption. The expansion $P=y^2+O(y^3)$ at zero and the simple or quadratic zero at $h$ imply strict monotonicity near each endpoint. Outside these neighborhoods each continuous profile has a positive minimum on the remaining compact set. Hence for all sufficiently small $t>0$ the superlevel set is a single interval for both profiles. The two-width formula #refeq(<widths>) determines its endpoints individually for all those levels, giving the common tails. Choose one such level $t_0$ with endpoints $a,b$. Set $x(b)=0$. Then
$ x(a)=L=integral_a^b (d y)/(P(y))=integral_((t_0,infinity)) s^(-1) d mu(s). $
The second equality fixes the relative translation of the two tails. Thus $A$ and $B$ agree on $x<=0$ and $x>=L$. We can decrease $t_0$ further whenever needed. #h(1fr) $square$

#sub[The matching identity]
Fix a common channel. Write $U_j (E)$ for the transfer matrix mapping $(u,u')$ from 0 to $L$ for candidate $j=1,2$. The entries are entire in energy $E$ by iteration on the finite interval. At $E=-kappa^2<0$, let $v_-$ and $v_+$ be the Jost boundary columns of the common left and right tails, respectively, in the increasing $x$ direction. Their plane-wave normalizations agree between candidates since $L$ agrees. The inverse transmission amplitude is a common nonzero multiple of the Wronskian at $L$. The Poisson formula #refeq(<poisson>) therefore gives
$ det((U_1-U_2)v_-, v_+)=0. $ <matching>
Here and below the two arguments of the determinant are columns. Nonzero scalar multiples of either column are harmless.

Choose a fixed real basis on each end and express its decaying column projectively as $(1,q_±)^T$ wherever its first component is nonzero. The displayed condition takes the form
$ a+b q_- + c q_+ + d q_- q_+=0, quad a,b,c,d " entire in " E. $
Fixed nonsingular changes of basis preserve the equivalence between all four coefficients vanishing and $U_1=U_2$. If the latter holds for all energies in one channel, its finite-interval potential is unique. Indeed, extend each potential by zero beyond $L$. Pulling the same decaying column back to 0 gives equal half-line Weyl functions, hence equal potentials by Borg–Marchenko [8]. Equality on a negative-energy interval suffices by analytic continuation.

== Continuation in angular momentum
*Lemma 2.* The Maxwell matching identity #refeq(<matching>) holds at each $kappa>0$ for every real $lambda>0$, even between physical values. It suffices for the measured Maxwell set to obey $sum_(ell) 1/ell=infinity$.

_Proof._ Fix $kappa$. Write $lambda=z^2$ for $Re z>0$. On each common half-line use outward distance $s$ from the cut. For the solution $u$ decaying at infinity normalize $u(0)=1$, and put $m(z)=u_s (0)$. The unnormalized Jost solution is holomorphic in $z$ by the Volterra series with integrable coefficient $A$ at fixed $kappa$. It cannot vanish at the cut. Indeed integration by parts for a general decaying solution gives
$ -overline(u(0)) u_s (0)=integral_0^infinity (|u_s|^2+kappa^2 |u|^2) d s+z^2 integral_0^infinity A |u|^2 d s. $
After division by $z$, the right side has strictly positive real part. Thus $-m(z)/z$ is holomorphic with positive real part, hence of bounded type (a quotient of bounded holomorphic functions by the Cayley transform). So are $z$ and $m$. Use columns $(1,-m_-)^T$ and $(1,m_+)^T$ in increasing $x$ coordinates.

_Control of the finite interval._
For either interior change variables to $tau=integral_0^x sqrt(A) d x$ with upper endpoint $S$. Setting $v=A^(1/4) u$ yields
$ v_(tau tau)=(z^2+Q)v, quad Q=kappa^2/A+(A'')/(4 A^2)-(5(A')^2)/(16 A^3). $
All coefficients are bounded there since $A>0$ is $C^2$. The free kernels are $cosh(z tau)$ and $sinh(z tau)/z$. For $|z|>=1$, divide the Volterra estimate by $exp(tau Re z)$ and apply Gronwall. Differentiating once costs at most a factor $1+|z|$. The endpoint basis changes are fixed. Thus each transfer entry times $e^(-S z)/(1+z)^2$ is bounded on the right half-plane, using entire dependence on bounded disks. Every entry is of bounded type.

The normalized determinant is consequently of bounded type. It vanishes at $z_ell=sqrt(ell(ell+1))$. The half-plane Blaschke condition for a nonzero function of bounded type would require $sum (Re z_ell)/(1+|z_ell|^2)<infinity$, a contradiction. This application of complex angular momentum [5,9] only interpolates the comparison after removing both common infinite tails. #h(1fr) $square$

== Low-energy asymptotics of the Maxwell tails
*Lemma 3.* On a Maxwell tail let $V=lambda A>=0$, $s^2 V(s)->g>=0$ in outward distance. Suppose $rho=sqrt(1+4g)<2$. For the logarithmic derivative $m_kappa$ at the cut of the decaying solution at energy $-kappa^2$,
$ m_0-m_kappa=kappa^(rho+o(1)) quad (kappa -> 0^+). $
Here the power describes logarithmic order and $m_0$ is defined by the limit.

_Proof._ Normalize the positive decaying solution $f_kappa$ to one at the cut. Positivity and monotone decrease follow from the positive Jost integral equation and convexity. By comparison it increases as $kappa$ decreases, and is bounded by one. Local ODE compactness gives a positive nonincreasing zero-energy limit $f_0$ with convergence of first derivatives. Put $beta=(rho-1)/2$. For any sufficiently small $epsilon>0$ and large $s$,
$ c (1+s)^(-beta-epsilon) <= f_0 (s) <= C_0 (1+s)^(-beta+epsilon). $
Indeed the lower power is a subsolution of $-f''+V f=0$, and the upper power a supersolution when $epsilon<beta$. Match at a large cut and compare to infinity. For $g>0$ the limit of $f_0$ there must be zero, since a positive limit would force $-f_0'$ to dominate a multiple of $1/s$ by integration. For $g=0$ use one as upper bound. The maximum principle also gives
$ f_0 (s)e^(-kappa s)<=f_kappa (s)<=f_0 (s), $
since applying the operator at $-kappa^2$ to the left side gives $2kappa f_0' e^(-kappa s)<=0$. Beyond $R=1/kappa$, comparison with a free exponential gives $f_kappa (s)<=f_0 (R)e^(-kappa (s-R))$. The Wronskian identity
$ m_0-m_kappa=kappa^2 integral_0^infinity f_0 f_kappa d s $
now gives the lower estimate on $[R/2,R]$ and the upper estimate by splitting at $R$. The exponents are $1+2beta±2epsilon$ since $2beta<1$. Let $epsilon$ decrease to zero. #h(1fr) $square$

_Application to the metric._
Integration of $y'=-P$ yields $s^2 A->1$ at spatial infinity. At a simple horizon $A$ decays exponentially. At a double horizon $P ∼ C(h-y)^2$, so $h-y ∼ 1/(C s)$ and $s^2 A->1/C$. By Lemma 2 take $lambda$ sufficiently small and positive. The two exponents lie in $[1,2)$ and are distinct for every simple horizon and every double horizon with $C != 1$.

== Separation by unequal powers
_Proof in the unequal-power case._ In the matching identity in Section 5.1 take $q_±=m_0^± - m_kappa^±$ by shifting and changing signs in the two endpoint bases. If the coefficient functions are not all zero, divide by the largest common power of $E$ at zero. The constant term forces $a(0)=0$. The smaller and then the larger of the two distinct powers below 2 force $b(0)=c(0)=0$. Their sum exceeds 2, so $a'(0)=0$. Their sum is also strictly smaller than 4 and than either exponent plus 2. Thus $d(0)=0$, a contradiction. The transfer matrices coincide. Equality of $lambda A$ at this one coupling fixes $A$ and then $y(x)=integral_x^infinity A(t)d t$, proving the claim in these cases.

#sub[The scalar monopole]
Assume now a double horizon. In outward distance the two scalar monopole tails obey $B(s)=(2alpha)/s^3+o(s^(-3))$, with
$ alpha_-=1/(C h), quad alpha_+=M. $
Indeed $B=-y F_y P$, $y ∼ 1/s$ at the right end and $h-y ∼ 1/(C s)$ at the left. We need to distinguish even the case where the leading powers coincide.

*Lemma 4.* For either tail there is a fixed real projective coordinate of the decaying boundary column with
$ q=-kappa-4alpha kappa^2 log(1/kappa)+o(kappa^2 log(1/kappa)). $

_Proof._ Move the cuts sufficiently far out as allowed in Section 5. Let $f$ be the bounded zero-energy solution tending to one at infinity. The integral equation $f(s)=1+integral_s^infinity (t-s)B(t)f(t)d t$ is a contraction on a sufficiently remote tail, giving $f>0$ and $f=1+alpha/s+o(1/s)$. Write $p=f^2$ and the decaying solution as $f v$. Then $(p v')'=kappa^2 p v$. In the outward variable let $q(s)=p v'/v$. At the cut this is a fixed affine change of logarithmic derivative, since $q=f^2 ((f v)')/(f v)-f f'$.

To justify division, the decaying solution cannot vanish on the tail by the positive energy identity for $v$. Moreover $-q(s)$ equals the minimum of $integral_s^infinity p(t)(|w'|^2+kappa^2 |w|^2)d t$ with $w(s)=1$, by integration by parts. For $p=1$ the minimum is $kappa$. Bounding $p$ above and below on each remaining ray thus gives $q(s)=-kappa+O(kappa/(1+s))$ uniformly.

Set $r_0 (s)=q(s)+kappa$. The Riccati equation gives
$ r_0' -2kappa (r_0)/p=kappa^2 (p-1/p)-(r_0^2)/p. $
Integrate from the cut to infinity using the multiplier $K(s)=exp(-2kappa integral_0^s p^(-1) d t)$. The squared remainder contributes $O(kappa^2)$ by the preceding bound. Since $p-1/p=(4alpha)/s+o(1/s)$ and $K$ lies between two exponentials $exp(-c kappa s)$ with fixed positive rates, the integral of $K/s$ from 1 to infinity is $log(1/kappa)+O(1)$. Splitting off a fixed initial interval controls the little-oh term. This proves Lemma 4 at $s=0$. #h(1fr) $square$

#sub[Separating the logarithms]
Normalize the analytic coefficients of the matching identity as in Section 5.4. The constant, linear and $kappa^2 log(1/kappa)$ terms force, respectively,
$ a(0)=0, quad b(0)+c(0)=0, quad alpha_- b(0)+alpha_+ c(0)=0. $
If the two $alpha$ differ, then $b(0)=c(0)=0$. The order $kappa^2$ gives $a'(0)=d(0)$ since $E=-kappa^2$. The order $kappa^3 log(1/kappa)$ gives $4(alpha_-+alpha_+)d(0)=0$. Thus if the sum is nonzero, all four constants vanish, a contradiction. Equality of scalar transfer matrices then identifies $B$. The common initial values of $r,r'$ at the cut and $r''=B r$ recover the areal radius, hence $F$.

#sub[Energy condition and remaining exceptions]
For $C=1$ the preceding test applies whenever $M h != ±1$. Under the dominant energy condition define $G=(F-1)/y$. From Section 3,
$ D_-=-y^3 G''/2 >=0, quad G(h)=-1/h, quad G'(h)=1/h^2. $
Concavity gives $-2M=G(0)<=-2/h$. Equality fixes $G$ to its tangent line by the chord bound. Hence $M h=1$ forces $F=(1-y/h)^2$, and negative mass is excluded. Only $D_- >=0$ was needed in this step. This proves Theorem 1. #h(1fr) $square$

Without this inequality the residual cases are $C=1$, $M h=±1$ with multiple peaks. No claim of nonuniqueness is implied by a failed separation test. In particular a vanishing sum of logarithmic coefficients needs separate analysis.

= Numerical verification
The script #raw("verify.py") first checks the polynomial certificates, horizon data and five mixed-moment identities per profile exactly. It then integrates the real-frequency scattering equations independently for each sign. With $u=c e^(-i k x)+d e^(i k x)$ impose $c' e^(-i k x)+d' e^(i k x)=0$. Integrate from $y=1-epsilon$ to $epsilon$ with $(x,c,d)=(0,1,0)$ using $(d x)/(d y)=-1/P$ and
$ (d c)/(d y)= V/(2i k P)(c+d e^(2i k x)), quad (d d)/(d y)=-V/(2i k P)(c e^(-2i k x)+d). $
For this truncated potential $Gamma=|c|^(-2)$. At $epsilon=0.002$ Table 2 gives the results.

#block(breakable:false)[#cap(2)[Transmission probabilities at reciprocal-radius cutoff $epsilon=0.002$.]
#align(center)[#table(columns:(auto,auto,auto,auto,auto,auto),inset:5.5pt,align:center,stroke:none,table.hline(stroke:.7pt),
[Field],[$ell$],[$k$],[$Gamma_+$],[$Gamma_-$],[$abs(Delta Gamma)$],table.hline(stroke:.4pt),
[Maxwell],[1],[0.25],[0.067335],[0.067335],[$< 2 times 10^(-10)$],
[Maxwell],[1],[0.32],[0.749258],[0.749258],[$< 2 times 10^(-10)$],
[Maxwell],[2],[0.53],[0.548829],[0.548829],[$< 2 times 10^(-10)$],
[Scalar],[0],[0.12],[0.576259],[0.557123],[0.019136],
[Scalar],[1],[0.32],[0.416461],[0.405081],[0.011380],table.hline(stroke:.7pt))]]
The largest flux defect in all 30 integrations is below $1.2 times 10^(-9)$. This checks the solver, not the neglected tails. The scalar monopole gaps for cutoffs 0.01, 0.005 and 0.002 are 0.019134, 0.019136 and 0.019136 to six decimals. The all-frequency claim follows from reflection, independently of this table.

#sub[Checks specific to Theorem 1]
The script #raw("thresholds.py") joins $P=y^2 (1-y)$ outside $[1/3,5/6]$ to $P[1-(4/5)(4t(1-t))^3]$ inside, where $t=2(y-1/3)$. Exact root counting finds two maxima and one minimum inside, and the first jump is in the third derivative. It checks the low-level reconstruction at height 0.01. This example exercises the simple-horizon result without assuming an energy condition.

For $V=g/(1+s)^2$ the decaying solution is proportional to $sqrt(1+s) K_(rho/2) (kappa (1+s))$. The fitted powers at $g=0.08,0.3$ are 1.148913 and 1.483238, within $2 times 10^(-6)$ of Lemma 3. For $f=1+alpha/(1+s)$, $B=f''/f$, a backward integration of the rescaled Riccati equation gives logarithmic slopes 1.000007, −1.999962 and −3.999865 at $alpha=-0.25,0.5,1$. These test the asymptotic constants, not injectivity.

= Discussion
A multiple-barrier problem is not solved simply by increasing the number of moments of the two measures in Section 4. Even at one level, two total lengths do not generally locate four endpoints. The matching identity uses full transmission data again. Whether the exceptional cases in Section 5.7 admit distinct two-field partners without the energy inequality is open here. So is a complete Maxwell-only classification without analyticity. The theorem does not treat rotating geometries, an independent lapse function, finite bands or coupled gravitational perturbations.

#sub[Data availability and use of AI]
The public #link("https://github.com/catavecljr/greybody-rigidity")[ #text[companion repository]] contains source, test scripts and tabulated results. The versioned research archive is available at #link("https://doi.org/10.5281/zenodo.25465296")[doi:10.5281/zenodo.25465296]. The proofs are analytic and have not been machine-verified. All scattering data are simulated. AI assistance was used for derivations, drafting and computational checks. This preprint has not undergone peer review. No claim of priority rests on the literature search.

#heading(numbering:none)[Appendix A. Truncation error at finite frequency]
For the scalar monopole, #raw("scan.py") samples 101 equally spaced frequencies from 0.04 through 0.24, with $epsilon=1/200$. The largest probability gap on that grid occurs at $k=0.13$. The two truncated transmissions there are approximately 0.687686 and 0.667434. We bound the error due solely to removing the tails. This does not certify the floating-point solution of the truncated equations.

*Transfer matrices.*
For a real potential, the coefficient map in the plane-wave basis in Section 6 preserves $|c|^2-|d|^2$ and commutes with conjugation followed by exchange. Its matrix has diagonal entries $alpha, overline(alpha)$ and off-diagonal entries $beta,overline(beta)$, with $|alpha|^2-|beta|^2=1$. Set $z(M)="arcosh"|alpha|$. Then $|beta|=sinh z$ and $Gamma=1/(cosh(z)^2)$.

Multiplication of two such matrices gives $|alpha_(1 2)|<=cosh(z_1+z_2)$ by the triangle inequality. Thus $z(M N)<=z(M)+z(N)$, and $z(M^(-1))=z(M)$. Inserting or removing one external segment changes the total $z$ by at most the $z$ of that segment. Free propagation phases have zero cost.

From the same variation-of-constants system, with initial column $(1,0)$ and propagation in $x$, the diagonal term is imaginary and
$ abs((d |d|)/(d x)) <= (|V|)/(2k) |c|, quad |c|=sqrt(1+|d|^2). $
This holds almost everywhere. Integrating the derivative of $"arsinh"|d|$ bounds a segment's $z$ by its absolute potential integral divided by $2k$. One may pass to infinite segments by integrability at fixed $k>0$.

*Explicit bound.*
The derivative of $1/(cosh(z)^2)$ has magnitude at most $4/(3 sqrt(3))$. For $ell=0$ the discarded integral per sign is
$ J_sigma=integral_([0,epsilon] union [1-epsilon,1]) (-y F_(sigma,y)) d y, $
where monotonicity follows from Table 1. At $epsilon=1/200$ the respective integrals are below $0.000062002$ and $0.000061921$. Exact polynomial integration gives the bound
$ |Delta Gamma_"full"-Delta Gamma_"cut"| <= 4/(3 sqrt(3)) (J_+ + J_-)/(2k) < 0.000367 quad (k=0.13). $
The tail allowance is under 0.037 percentage points. The grid maximum is not claimed to be the optimal frequency in the continuum.


#heading(numbering:none)[References]
#set text(size:10pt)
#set par(hanging-indent:1.8em,spacing:.65em,justify:false)
[1] S. H. Völkel, R. Konoplya and K. D. Kokkotas, The inverse problem for Hawking radiation, _Phys. Rev. D_ *99*, 104025 (2019). #arxiv("1902.07611").

[2] M. Lenzi and C. F. Sopuerta, Black hole greybody factors from Korteweg–de Vries integrals: Theory, _Phys. Rev. D_ *107*, 044010 (2023). #arxiv("2212.03732").

[3] R. Hryniv and Y. Mykytyuk, #link("https://doi.org/10.4171/JST/348")[On the first trace formula for Schrödinger operators], _J. Spectr. Theory_ *11*, 489–507 (2021). #arxiv("2006.12206").

[4] Y. Colin de Verdière, A semi-classical inverse problem II: Reconstruction of the potential, #arxiv("0802.1643") (2008).

[5] T. Daudé and F. Nicoleau, #link("https://doi.org/10.1007/s00023-010-0069-9")[Inverse scattering at fixed energy in de Sitter–Reissner–Nordström black holes], _Ann. Henri Poincaré_ *12* (2011). #arxiv("1004.1466").

[6] P. Charalambous, L. Donnay and A. Lupsasca, Generalized Couch–Torrence inversions, #arxiv("2512.18664") (2025).

[7] R. Konoplya and A. Zhidenko, Grey-body factors of black holes, #arxiv("2610.24356") (2026).

[8] F. Gesztesy and B. Simon, #link("https://doi.org/10.1007/s002200050812")[On local Borg–Marchenko uniqueness results], _Commun. Math. Phys._ *211*, 273–287 (2000). #arxiv("math/9910089").

[9] T. Daudé, D. Gobin and F. Nicoleau, Local inverse scattering at fixed energy in spherically symmetric asymptotically hyperbolic manifolds, #arxiv("1310.0733") (2013).



