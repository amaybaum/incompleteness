// real.c: linear rule in single/double reals; noise 0 none, 1 independent r in {-1/3,0,1/3}. Same start as b1 (rounded slices).
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
typedef double complex cd;
#ifndef F
#define F double
#endif
static uint64_t rs;static inline uint64_t rnd(){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs*0x2545F4914F6CDD1DULL;}
static int L;static cd ft(F*u,int dir){cd s=0;long i=0;static double pz[4096];for(int z=0;z<L;z++)pz[z]=0;for(int z=0;z<L;z++)for(int y=0;y<L;y++){double r=0;for(int x=0;x<L;x++,i++){if(dir==2)pz[x]+=u[i];else r+=u[i];}if(dir!=2)pz[dir?y:z]+=r;}for(int z=0;z<L;z++)s+=pz[z]*cexp(-2*M_PI*I*z/L);return s;}
static cd amp(cd u,cd v,double w){return (v-u*cexp(-I*w))/(2*I*sin(w));}
int main(int ac,char**av){int noise=atoi(av[1]);L=atoi(av[2]);double B=atof(av[3]);int wd=atoi(av[4]);int seed=atoi(av[5]);double np=atof(av[6]);
 long N=(long)L*L*L;rs=0x9E3779B97F4A7C15ULL*(seed+1);for(int i=0;i<20;i++)rnd();double k=2*M_PI/L,w=acos((2+cos(k))/3),P=2*M_PI/w,ph=2*M_PI*((rnd()>>11)*0x1p-53);
 F*A=malloc(sizeof(F)*N),*O=malloc(sizeof(F)*N);for(long i=0;i<N;i++){int z=i/((long)L*L);int a=lrint(B*cos(k*z+ph)),o=lrint(B*cos(k*z+ph+w));if(wd){a+=(int)((rnd()>>33)%(2*wd+1))-wd;o+=(int)((rnd()>>33)%(2*wd+1))-wd;}A[i]=a;O[i]=o;}
 static uint32_t st[4096];for(int i=0;i<L;i++)st[i]=rnd()|1;const F th=(F)1/3;
 #define EN ({double e=0;for(int z=0;z<L;z++)for(int y=0;y<L;y++)for(int x=0;x<L;x++){long b=((long)z*L+y)*L;double u=A[b+x],v=O[b+x];double S=O[b+(x+1)%L]+O[b+(x+L-1)%L]+O[((long)z*L+(y+1)%L)*L+x]+O[((long)z*L+(y+L-1)%L)*L+x]+O[((long)((z+1)%L)*L+y)*L+x]+O[((long)((z+L-1)%L)*L+y)*L+x];e+=u*u+v*v-u*S/3;}e/N;})
 cd a0[6];for(int d=0;d<3;d++){cd u=ft(A,d),v=ft(O,d);a0[2*d]=amp(u,v,w);a0[2*d+1]=amp(conj(u),conj(v),w);}double E0=EN;long T=ceil(np*P);double n1=-1,h=N*B/2,nxt=1,dmax=0;int ev=P/16<1?1:P/16;
 printf("# rule%d q9%d box %dx%dx%d B%g w%d\n",3+noise,noise,L,L,L,B,wd);long t=0;
 while(t<T){for(int z=0;z<L;z++)for(int y=0;y<L;y++){F*a=A+((long)z*L+y)*L,*o=O+((long)z*L+y)*L,*p=A+((long)z*L+(y+1)%L)*L,*q=A+((long)z*L+(y+L-1)%L)*L,*f=A+((long)((z+1)%L)*L+y)*L,*g=A+((long)((z+L-1)%L)*L+y)*L;
   F l=a[L-1],r=a[0];
   #pragma GCC ivdep
   for(int x=0;x<L;x++){F S=p[x]+q[x]+f[x]+g[x];o[x]=S*th-o[x];}
   #pragma GCC ivdep
   for(int x=1;x<L-1;x++)o[x]+=(a[x-1]+a[x+1])*th;
   o[0]+=(l+a[1])*th;o[L-1]+=(a[L-2]+r)*th;
   if(noise){
   #pragma GCC ivdep
   for(int x=0;x<L;x++){uint32_t s=st[x];s^=s<<13;s^=s>>17;s^=s<<5;st[x]=s;int j=(int)(((s>>16)*3)>>16)-1;o[x]+=j*th;}}
  }F*q=A;A=O;O=q;t++;
  if(t%ev==0||t==T){cd a=amp(ft(A,0),ft(O,0),w);double d=cabs(a/(a0[0]*cexp(-I*w*t))-1);if(d>dmax)dmax=d;if(d>.5&&n1<0){n1=t/P;T=t;}}
  if(t>=nxt*P||t==T){double E=EN;printf("n=%.3f E=%.5f heat/tick=%.6f Elow/L0=1 k0share=0 d:",t/P,E,(E-E0)/t);for(int d=0;d<3;d++){cd u=ft(A,d),v=ft(O,d);cd e=cexp(I*w*t);printf(" %.4g %.4g",cabs(amp(u,v,w)*e-a0[2*d])/h,cabs(amp(conj(u),conj(v),w)*e-a0[2*d+1])/h);}printf(" |a|\n");while(nxt*P<=t)nxt*=2;}
 }
 printf("LIFE rule%d L%d B%g w%d s%d N= %.4f %s maxdelta=%.3g RETURN exact(not applicable)\n",3+noise,L,B,wd,seed,n1<0?t/P:n1,n1<0?"LOWER":"reached",dmax);}
