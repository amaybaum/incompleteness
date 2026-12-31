from fractions import Fraction as F
# symmetric failure world: orbit x(w)=w(2-w), w=(12/5)e^{-rt}; T: w=1; s: w->b w, b=23/40; body = hull of +-orbit
x=lambda w:w*(2-w); W=F(12,5); b=F(23,40); N=2400
pts=[W*k/N for k in range(N+1)]
print("range",min(map(x,pts)),max(map(x,pts)),"x at start",x(W))
wp=(1+b)/(1+b*b); sm=x(wp)+x(b*wp); wd=1/(1+b)
df=max(abs(x(W)-x(b*W)),abs(x(wd)-x(b*wd)))   # quadratic: end point or stationary point
print("max|x+x_s|",max(sm,abs(x(W)+x(b*W))),float(sm)," max|x-x_s|",df,float(df)," gap",float(2-max(sm,df)))
import math; print("s/T",math.log(40/23)/math.log(12/5))
