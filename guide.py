from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics as fm
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
import numpy as np
from pathlib import Path
from reportlab.lib.pagesizes import A4
base=Path(__file__).resolve().parent
for name,fn in [('y','msyh.ttc'),('b','msyhbd.ttc')]:
    fm.registerFont(TTFont(name,'C:/Windows/Fonts/'+fn,subfontIndex=0))
W,H=A4
c=Canvas(str(base/'guide.pdf'),pagesize=A4)
c.setTitle('黑洞逆散射 | 仅凭透射率能还原时空吗？')
navy='#12334C';green='#006E70';muted='#4B6374';light='#D5E2E4';orange='#B44324'
def tx(x,t,s,z=11,f='y',co=navy,al=0):
    c.setFillColor(HexColor(co)); c.setFont(f,z)
    w=fm.stringWidth(s,f,z)
    if x-al*w+w>W-20: print('check width',t,s)
    c.drawString(x-al*w,H-t,s)
def rule(x,t,u,v,col=light,lw=.65):
    c.setStrokeColor(HexColor(col));c.setLineWidth(lw);c.line(x,H-t,u,H-v)
def lines(t,ls,z=11.3,lh=20,x=47,col=navy):
    for i,s in enumerate(ls):tx(x,t+lh*i,s,z,'y',col)
def box(t,h):
    c.setFillColor(HexColor('#EDF6F5'));c.rect(45,H-t-h,505,h,stroke=0,fill=1)
    rule(45,t,45,t+h,green,2.8)
def page(i,title):
    tx(46,40,'数 学 物 理    /    黑 洞 逆 散 射',10,'b',green)
    tx(549,40,'预印本 v1.1  ·  张皓钦     2026.12.21',9,'y',muted,1)
    rule(46,53,549,53,green)
    tx(45,98,title,23,'b')
    rule(46,787,549,787)
    tx(46,807,'理论模型   /   未经同行评议                                      证明、数值方法和文献见英文稿',9,'y',muted)
    tx(548,807,'%02d   /   03'%i,9,'b',green,1)
def sub(t,s):tx(46,t,s,14,'b',green)
def plot(xx,yy,col,lw=2):
    c.setLineWidth(lw);c.setStrokeColor(HexColor(col))
    p=c.beginPath();p.moveTo(xx[0],H-yy[0])
    for x,y in zip(xx[1:],yy[1:]):p.lineTo(x,H-y)
    c.drawPath(p)
def dot(x,y,col=orange):
    c.setFillColor(HexColor(col));c.circle(x,H-y,3.5,stroke=0,fill=1)
page(1,'透射率完全相同，黑洞外的时空也相同吗？')
lines(134,['设想把不同频率、不同角动量的电磁波依次射向黑洞，逐一记录有多少能量穿过外部势垒。',
           '即使测得所有这些比例，在一类静态球对称模型里，仍有两种不同的几何能给出同一张表。'])
box(177,89)
tx(59,202,'一对可以精确写下的反例',12.5,'b',green)
lines(226,['以视界半径为 1，两个模型的质量都是 1.5，视界面积都是 4π。在面积半径为 4 的球面上，',
           '度规函数却相差 81/8192。两者均满足主导能量条件，视界均为零表面引力的极端视界。'],10.6,19,59)
sub(300,'为什么电磁波分不出来？')
lines(325,['对每个角动量，两个模型的电磁势垒恰好互为镜像。一维散射有个性质，从左向右和从右',
           '向左通过同一实势垒，透射率相同。把势垒翻转，透射率就保持不变。反射相位仍可能不同。'])
sub(391,'换用标量波，差距出现了')
tx(47,416,'纵轴为两个模型的标量单极波透射率之差，单位为百分点。横轴为无量纲频率。',10,'y',muted)
d=np.loadtxt(base/'scan.csv',skiprows=1,delimiter=',')
X=lambda k:80+(k-.04)*450/.20
Y=lambda z:603-72*z
for a in [0,.5,1,1.5,2]:
    rule(80,Y(a),530,Y(a));tx(70,Y(a)+3,'%g'%a,9,'y',muted,1)
for k in [.04,.08,.12,.16,.20,.24]:
    tx(X(k),620,f'{k:.2f}',9,'y',muted,.5)
plot(X(d[:,0]),Y(d[:,3]*100),green,2.1)
xx=X(.13);yy=Y(d[:,3].max()*100);dot(xx,yy);rule(xx+4,yy,xx+25,yy-11,orange,1)
tx(xx+31,yy-8,'0.130 处相差约 2.03 个百分点',10,'b',orange)
tx(47,649,'101 个频率点中差值最大的一点，两个透射率约为 68.77% 和 66.74%。',11.4,'b')
lines(674,['计算截取倒半径 0.005 至 0.995。该点由截断引入的差值误差小于 0.037 个百分点，未计浮点',
           '误差。图中是模型计算值。标量波在这里是数学探针，图中未使用天文观测数据。'],10.4,18,47,muted)
rule(46,715,549,715)
lines(739,['解析结果更强。对任一固定的标量角动量，把负对数透射率在全部正频率上积分，两个模型',
           '的积分之差精确等于 −π/840。这个结论不依赖扫频网格或模拟精度。'],10.9,19)
c.showPage()
page(2,'多一种探针，怎样把几何找回来？')
lines(135,['把面积半径 r 换成倒半径 y = 1/r，记度规函数为 F，光学势为 P = y²F。假设 P 只有一个峰。',
           '在任意低于峰顶的正高度 t 处横切，曲线高于水平线的部分对应一个区间，两个端点记为 a、b。'])
sub(196,'同一段区间有两种长度')
x=np.linspace(0,1,500); A=x*x*(1-x);ht=.085
X=lambda x:78+446*x
Y=lambda a:394-1070*a
a,b=[v.real for v in np.roots([1,-1,0,ht]) if v.real>0]
a,b=sorted([a,b])
for val in (a,b):
    rule(X(val),Y(ht),X(val),394,muted)
    dot(X(val),Y(ht))
rule(78,394,524,394,muted)
rule(78,Y(ht),524,Y(ht),orange,1)
plot(X(x),Y(A),green,2.2)
for val,label in [(0,'0'),(a,'a'),(b,'b'),(1,'1')]:tx(X(val),411,label,11,'b',muted,.5)
tx(62,Y(ht)+3,'t',11,'b',orange)
tx(78,234,'光学势 P',10,'b',green)
tx(522,433,'倒半径 y',9,'y',muted,1)
tx((X(a)+X(b))/2,330,'D = b − a',11,'b',navy,.5)
tx(46,455,'示意曲线取 P = y²(1 − y)，用于说明重建步骤，与前页反例分开。',9.6,'y',muted)
box(472,87)
lines(497,['电磁数据给出倒半径长度 D = b − a。加上标量数据，还能得到面积半径长度 E = 1/a − 1/b。',
           '因此两个端点的乘积为 D/E。已知差和积，就能唯一解出这两个正数。逐层重复，可以找回',
           '整条曲线。如何从透射率提取这两种长度，是英文稿第 4.3 节证明的核心。'],10.55,20,58)
sub(595,'结论在哪些条件下成立？')
lines(621,['研究限于四维、渐近平坦、静态球对称的单函数度规，要求时间与径向度规分量的乘积为 −1。',
           '反演使用全正频率和无穷多个角动量通道的理想数据。若函数在外部实解析，且视界为简单',
           '零点，仅用电磁透射率也能唯一确定它。但接近极端视界时，两组数据可以任意接近。'],10.7,19)
sub(701,'如果出现多个峰呢？')
lines(727,['高处的水平线可能截出多个区间，两个总长度无法直接给出所有端点。关键在于足够低的水平',
           '线仍只截出一个区间。由此可以先找回两端，再利用透射数据中尚未用完的信息找回中间。'],10.7,19)
c.showPage()
page(3,'多个峰，也能确定中间的几何吗？')
lines(134,['在本文的单函数度规下，只要视界为简单零点，答案就是肯定的。若为双重零点，在主导能量',
           '条件成立时也能得到同样结论。以下证明路线同时去掉了单峰和外部实解析两个限制。'])
x=np.linspace(0,1,1401)
t=2*(x-1/3)
z=x*x*(1-x)*(1-.8*np.maximum(4*t*(1-t),0)**3)
X=lambda u:70+454*u
Y=lambda a:344-1090*a
rule(70,344,524,344,muted)
rule(70,Y(.01),524,Y(.01),orange,1.15)
plot(X(x),Y(z),green,2.1)
rule(70,Y(.06),524,Y(.06),muted,.55)
tx(64,Y(.01)+3,'0.01',8,'y',orange,1)
tx(64,Y(.06)+3,'0.06',8,'y',muted,1)
tx(72,199,'双峰光学势',10,'b',green)
tx(521,365,'倒半径 y',9,'y',muted,1)
lines(387,['例子在两个拼接点二阶连续可微，三阶导数跳变。高度 0.06 处有四个交点，0.01 处只有两个。',
           '橙线以上整段的龟坐标长度也由数据确定，因此两端可以放到同一条坐标轴上。'],10.5,19,47,muted)
sub(446,'从两端到中间的三步证明')
lines(472,['第一步，把两组候选几何的共同尾部剥离。待确定的势只剩一个长度已知的有限区间。',
           '第二步，利用角动量取值满足的采样条件，证明两组电磁散射的匹配关系在连续参数下也成立。',
           '第三步，比较两端在低频下的幂次。若幂次相同，改用标量单极波的对数项。两端的差异迫使',
           '区间传递矩阵一致，随后用半轴逆谱唯一性定理确定中间的势。'],10.75,20)
box(559,104)
tx(60,582,'哪些情形还没有解决？',11.8,'b',green)
lines(605,['令 h 为视界半径的倒数，C = h² F″(h)/2，M 为质量。若不要求能量条件，双重视界且 C = 1、',
           'Mh = ±1 时，一般多峰问题仍未解决。主导能量条件排除负质量情形，并将正号情形唯一固定',
           '为 F = (1 − y/h)²。对仅有电磁数据的非解析模型，也未得到完整分类。'],10.25,18,60)
sub(698,'这些限制为什么重要？')
lines(725,['结论需要完整、无噪声、按角动量区分的两种测试场透射数据。它没有证明有限观测能稳定反演，',
           '也未涉及旋转黑洞或黑洞信息悖论。研究使用人工智能辅助，证明仍待独立审阅。'],10.6,19)
c.showPage();c.save()
