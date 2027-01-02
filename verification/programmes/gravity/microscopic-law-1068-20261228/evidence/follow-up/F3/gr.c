#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
static uint64_t s=88172645463325252ULL;static inline double U(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)/9007199254740992.0;}
int main(int c,char**v){int d=atoi(v[1]);double lam=atof(v[2]);int dir=atoi(v[3]);long n=atol(v[4]);double rel=atof(v[5]);double k[3]={0,0,0};for(int i=0;i<dir;i++)k[i]=2*M_PI/lam;
 double C0=0;for(int i=0;i<d;i++)C0+=cos(k[i])/d;double wk=acos(C0),eta=rel*wk,A=0,B=0;
 for(long t=0;t<n;t++){double C1=0,C2=0,C3=0,C12=0,C13=0,C23=0;
  for(int i=0;i<d;i++){double a=2*M_PI*U(),b=2*M_PI*U(),ca=cos(a),sa=sin(a),cb=cos(b),sb=sin(b),ck=cos(k[i]),sk=sin(k[i]);
   double p=ca*cb-sa*sb,q=sa*cb+ca*sb;C1+=ca;C2+=cb;C12+=p;C3+=ck*p+sk*q;C23+=ck*ca+sk*sa;C13+=ck*cb+sk*sb;}
  C1/=d;C2/=d;C3/=d;C12/=d;C13/=d;C23/=d;
  double V=C0-C1*C23-C2*C13-C3*C12+2*C1*C2*C3,w1=acos(C1),w2=acos(C2),w3=acos(C3),S=0;
  for(int m=0;m<8;m++){double x=wk+(m&1?w1:-w1)+(m&2?w2:-w2)+(m&4?w3:-w3);x-=2*M_PI*rint(x/2/M_PI);if(fabs(x)<eta)S+=1;}
  if(S>0){double f=S/(2*eta)*V*V/((1-C1*C1)*(1-C2*C2)*(1-C3*C3)+1e-300);A+=f;B+=f*f;}}
 A/=n;B=sqrt((B/n-A*A)/n);double pre=M_PI/(96.*d*d),K=2*M_PI/lam*sqrt(dir);
 printf("d=%d wavelength/step %g dir %d eta/w %.2f: Gamma/T^2 = %.3e (%.1e)  -> nu/T^2 = %.5f ;  T=0.5: %.2e\n",d,lam,dir,rel,pre*A,pre*B,2*pre*A/K/K,pre*A/4);}
