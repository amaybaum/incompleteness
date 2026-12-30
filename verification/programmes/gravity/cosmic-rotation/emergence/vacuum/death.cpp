// single noise run with wrap: first wrap time, time when wraps/step/site > 1e-3 , >1e-2 ; variance just before
#include "core.h"
int main(int c,char**v){int L=atoi(v[1]),w=atoi(v[2]);s=atoll(v[3]);
 for(int k=4;k<c;k++){int q=atoi(v[k]);Run P;P.init(L,q);for(int i=0;i<P.N;i++){P.a[i]=q/2+(I)(rnd()%w)-(w-1)/2;P.b[i]=q/2+(I)(rnd()%w)-(w-1)/2;}
  long t1=0,t2=0,t3=0;double vb=0;for(long t=1;t<20L*q*q;t++){long w0=P.wraps;if(!t1&&t%8==0)vb=P.var();P.step();double f=(P.wraps-w0)/(double)P.N;if(P.wraps&&!t1)t1=t;if(f>1e-3&&!t2)t2=t;if(f>1e-2){t3=t;break;}}
  printf("q=%d t_first=%ld t(1e-3)=%ld t(1e-2)=%ld  t(1e-2)/q^2=%.4f  var/t at first=%.4f\n",q,t1,t2,t3,t3/(double)(q*q),vb/t1);fflush(stdout);}
}
