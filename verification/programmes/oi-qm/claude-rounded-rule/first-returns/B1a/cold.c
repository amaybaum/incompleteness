// cold.c: axis wave on a cold background = exact planar reduction u(t+1)=R(4u+u_left+u_right)-u(t-1). 64-bit integers, many phases.
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>
typedef double complex cd;
static int L;static long R(long S){long n=S+1;return n>=0?n/3:-((-n+2)/3);}
static cd ft(long*p,int m){cd s=0;for(int z=0;z<L;z++)s+=p[z]*cexp(-2*M_PI*I*((long)m*z%L)/L);return s;}
static cd amp(cd u,cd v,double w){return (v-u*cexp(-I*w))/(2*I*sin(w));}
int cmp(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return (x>y)-(x<y);}
int main(int ac,char**av){L=atoi(av[1]);double B=atof(av[2]),np=atof(av[3]);int nph=atoi(av[4]);int verb=ac>5;
 double k=2*M_PI/L,w=acos((2+cos(k))/3),P=2*M_PI/w;long*u=malloc(8*L),*v=malloc(8*L),*n=malloc(8*L),*u0=malloc(8*L),*v0=malloc(8*L);double Ns[1000];int low=0,ret=0;double e1=0,amp1=0,p1=0,pr=0;double r2=0;long rc=0;double ew=B*B*sin(w)*sin(w);double eh=0,El1=0;long mxall=0;
 for(int p=0;p<nph;p++){double ph=2*M_PI*fmod((p+1)*0.6180339887498949,1.0);for(int z=0;z<L;z++){u0[z]=u[z]=lrint(B*cos(k*z+ph));v0[z]=v[z]=lrint(B*cos(k*z+ph+w));}
  cd a0=amp(ft(u,1),ft(v,1),w);long T=ceil(np*P),T1=lrint(P);double N=-1;double E0=0;for(int z=0;z<L;z++)E0+=u[z]*u[z]+v[z]*v[z]-u[z]*(4*v[z]+v[(z+1)%L]+v[(z+L-1)%L])/3.;
  cd zr=0;int mw=0;long t;
  for(t=1;t<=T;t++){cd rk=0;for(int z=0;z<L;z++){long S=4*u[z]+u[(z+1)%L]+u[(z+L-1)%L];long r=R(S);n[z]=r-v[z];if(t<=T1){double rr=r-S/3.;r2+=rr*rr;rc++;rk+=rr*cexp(-I*k*z);}}
    if(t<=T1)zr+=rk*cexp(I*w*t);
    long*x=v;v=u;u=n;n=x;cd a=amp(ft(u,1),ft(v,1),w);double d=cabs(a/(a0*cexp(-I*w*t))-1);
    if(t==T1){amp1+=cabs(a)/cabs(a0);p1+=d;double E=0;for(int z=0;z<L;z++)E+=u[z]*u[z]+v[z]*v[z]-u[z]*(4*v[z]+v[(z+1)%L]+v[(z+L-1)%L])/3.;eh+=(E-E0)/L/ew;cd U=ft(u,1),V=ft(v,1);cd U0=ft(u0,1),V0=ft(v0,1);
      double E1=cabs(U)*cabs(U)+cabs(V)*cabs(V)-2*cos(w)*creal(U*conj(V)),E10=cabs(U0)*cabs(U0)+cabs(V0)*cabs(V0)-2*cos(w)*creal(U0*conj(V0));cd s=0,s0=0;for(int z=0;z<L;z++){s+=u[z]-v[z];s0+=u0[z]-v0[z];}El1+=(2*E1+cabs(s)*cabs(s))/(2*E10+cabs(s0)*cabs(s0))-1;}
    if(d>0.5&&N<0){N=t/P;if(t>=T1)break;} if(N>0&&t>=T1)break;}
  if(t>T)t=T;long mx=0;for(int z=0;z<L;z++)if(labs(u[z])>mx)mx=labs(u[z]);if(mx>mxall)mxall=mx;
  if(N<0){N=T/P;low++;}Ns[p]=N;
  long*x=u;u=v;v=x;for(long i=0;i<t;i++){for(int z=0;z<L;z++)n[z]=R(4*u[z]+u[(z+1)%L]+u[(z+L-1)%L])-v[z];x=v;v=u;u=n;n=x;}
  ret+=!memcmp(u,v0,8*L)&&!memcmp(v,u0,8*L);
  pr+=creal(zr*conj(zr))/T1/L;
 }
 double ml=0,m2=0;for(int p=0;p<nph;p++){ml+=log(Ns[p]);m2+=log(Ns[p])*log(Ns[p]);}ml/=nph;m2=sqrt(fabs(m2/nph-ml*ml)/(nph>1?nph-1:1));qsort(Ns,nph,8,cmp);
 printf("COLD L%d B%g slope=%.3f N: geo=%.4f se_ln=%.3f med=%.4f min=%.3f max=%.3f lower=%d/%d cross=%.4f | after1period: |a|/a0=%.3f delta=%.3f dE/Ewave=%.3f dElow=%.3f | r2/s2=%.4f res/s2=%.3f | maxu=%ld return %d/%d\n",L,B,B*k,exp(ml),m2,Ns[nph/2],Ns[0],Ns[nph-1],low,nph,exp(ml)*P/L/sqrt(3),amp1/nph,p1/nph,eh/nph,El1/nph,r2/rc*13.5,pr/nph*13.5,mxall,ret,nph);}
