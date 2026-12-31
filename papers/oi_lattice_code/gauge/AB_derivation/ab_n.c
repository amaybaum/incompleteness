/* ab_n.c -- the bubble-plus-ghost sums of reproduce_AB.py at large N (SM.md 6.2.1).
 * Same integrands as bubble_at_finite_p.py, ghost_self_energy.py and qcd_crosscheck.py with the
 * reflection symmetries k_i -> -k_i (i = 1,2,3) and the exchange k_2 <-> k_3 used. N must be even.
 * Build: gcc -O3 -march=native -ffast-math -o ab_n ab_n.c -lm      Run: ./ab_n N m [m ...]
 * Prints N, the p^2 -> 0 intercept of Pi_T*Pi_s^2 (massless propagators, zero modes dropped,
 * lambda = 1,2,3), and for each m the sum with gluon mass m at lambda = 1.
 * With capture = |second| / ((11/3)/(16 pi^2) ln(pi^2/m^2)): A.B(N) = 24 pi |first| / (Pi_s(N) capture).
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double h(double x){return 2*sin(x/2);}
static double c(double x){return cos(x/2);}
/* returns [S11-S00]/phat^2 for bubble+ghost with gluon mass^2 mr2 (0: zero modes dropped) */
static double PiT(int N,int lam,double mr2){
  double dk=2*M_PI/N,p0=lam*dk; int H=N/2; double S[2]={0,0};
  for(int a=0;a<N;a++){int ia=a>H?a-N:a; double k[4]; k[0]=ia*dk;
   for(int b=0;b<=H;b++){k[1]=b*dk; double wb=(b==0||b==H)?1:2;
    for(int d=0;d<=H;d++){k[2]=d*dk; double wd=(d==0||d==H)?1:2;
     for(int e=0;e<=d;e++){k[3]=e*dk; double we=((e==0||e==H)?1:2)*(e<d?2:1);
      double q[4]={k[0]+p0,k[1],k[2],k[3]},kh[4],qh[4],ck[4],cq[4],K=0,Q=0;
      double ph[4]={h(p0),0,0,0},cp[4]={c(p0),1,1,1};
      for(int i=0;i<4;i++){kh[i]=h(k[i]);qh[i]=h(q[i]);ck[i]=c(k[i]);cq[i]=c(q[i]);K+=kh[i]*kh[i];Q+=qh[i]*qh[i];}
      double D1,D2; if(mr2>0){D1=1/(K+mr2);D2=1/(Q+mr2);} else {D1=K>1e-12?1/K:0;D2=Q>1e-12?1/Q:0;}
      double w=wb*wd*we*D1*D2; if(w==0)continue;
      for(int mu=0;mu<2;mu++){ double s=0;
       for(int al=0;al<4;al++)for(int be=0;be<4;be++){ double v=0;
        if(mu==al)v+=cq[mu]*(ph[be]-kh[be]);
        if(al==be)v+=cp[al]*(kh[mu]+qh[mu]);
        if(be==mu)v+=ck[be]*(-qh[al]-ph[al]);
        s+=-v*v; } /* second vertex = -first (all momenta reversed) */
       S[mu]+=w*(0.5*s+kh[mu]*qh[mu]); }
     }}}}
  double V=pow(N,4); return (S[1]-S[0])/V/(h(p0)*h(p0));}
int main(int c_,char**v){int N=c_>1?atoi(v[1]):0;double x[3],y[3];
 if(N<4||N%2){fprintf(stderr,"N must be even and at least 4\n");return 1;}
 for(int l=1;l<=3;l++){x[l-1]=pow(h(l*2*M_PI/N),2);y[l-1]=PiT(N,l,0);}
 double mx=(x[0]+x[1]+x[2])/3,my=(y[0]+y[1]+y[2])/3,a=0,b=0;for(int i=0;i<3;i++){a+=(x[i]-mx)*(y[i]-my);b+=(x[i]-mx)*(x[i]-mx);}
 printf("%d %.8f",N,my-a/b*mx); for(int i=2;i<c_;i++)printf(" %.8f",PiT(N,1,pow(atof(v[i]),2)));printf("\n");}
