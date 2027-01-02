#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double g0[4000];static double*g=g0+2000;int N;
static double q[4000],w[4000],w2[4000];
double eta(int samp,double*par){double num=0,den=0,odd=0,tot=0;
 #define H(P,A) (abs((A)+(P))/2>N||abs((A)-(P))/2>N?0:g[((A)+(P))/2]*g[((A)-(P))/2])
 long tr=samp?samp:(long)(2*N+1)*(2*N+1);
 for(long t=0;t<tr;t++){int P1,P2;double m;if(samp){P1=rand()%(2*N+1);P2=rand()%(2*N+1);}else{P1=t%(2*N+1);P2=t/(2*N+1);if(P2>P1)continue;}
  m=(P1?2:1)*(P2?2:1);if(!samp&&P1!=P2)m*=2;
  int L1=2*N-P1,L2=2*N-P2;
  for(int E=-L1-L2;E<=L1+L2;E+=2){int k=0;int lo=-L1>E-L2?-L1:E-L2,hi=L1<E+L2?L1:E+L2;double sw=0;
   for(int A=lo;A<=hi;A+=2){double x=H(P1,A);if(x==0)continue;x*=H(P2,E-A);if(x==0)continue;q[k]=2*A-E;w[k]=w2[k]=x;k++;}
   double c=0;for(int i=0;i<k;i++){c+=w[i]*q[i]*q[i];sw+=w[i];}den+=m*c;tot+=m*sw;if(E&1)odd+=m*sw;
   int i=0,j=k-1;while(i<k&&j>=0){double f=w[i]<w2[j]?w[i]:w2[j];num+=m*f*(q[i]+q[j])*(q[i]+q[j]);w[i]-=f;w2[j]-=f;if(w[i]<=1e-9*0+0)i++;if(j>=0&&w2[j]<=0)j--;}
  }}
 *par=2*odd/den;return num/(2*den);}
double sd(){double a=0,b=0;for(int n=-N;n<=N;n++){a+=g[n];b+=g[n]*n*n;}return sqrt(b/a);}
int cnt(){int c=0;for(int n=-N;n<=N;n++)c+=g[n];return c;}
void rep(const char*s,double S,int samp){double p,e=eta(samp,&p);double d=sd();printf("%-14s s=%5.1f sd=%6.2f letters=%6d eta=%.5f eta*sd^2=%.3f parity bound=%.5f\n",s,S,d,cnt(),e,e*d*d,p);fflush(stdout);}
/* hungarian */
double hung(int n,double*c,int*p){double*u=calloc(n+1,8),*v=calloc(n+1,8),*mn=malloc((n+1)*8);int*way=calloc(n+1,4);char*us=malloc(n+1);for(int i=0;i<=n;i++)p[i]=0;
 for(int i=1;i<=n;i++){p[0]=i;int j0=0;for(int j=0;j<=n;j++)mn[j]=1e18,us[j]=0;
  do{us[j0]=1;int i0=p[j0],j1=0;double d=1e18;double*r=c+(long)(i0-1)*n-1;for(int j=1;j<=n;j++)if(!us[j]){double cu=r[j]-u[i0]-v[j];if(cu<mn[j])mn[j]=cu,way[j]=j0;if(mn[j]<d)d=mn[j],j1=j;}
   for(int j=0;j<=n;j++)if(us[j])u[p[j]]+=d,v[j]-=d;else mn[j]-=d;j0=j1;}while(p[j0]);
  do{int j1=way[j0];p[j0]=p[j1];j0=j1;}while(j0);}
 double t=-v[0];free(u);free(v);free(mn);free(way);free(us);return t;}
double U(){return rand()/(RAND_MAX+1.);}
void rr(double K,int S,int samp){N=4.5*S;for(int n=0;n<=N;n++)g[n]=g[-n]=floor(K*exp(-n*n/2./S/S)+U());char nm[30];sprintf(nm,"rand.round K=%g",K);rep(nm,S,samp);}
int main(){srand(11);for(int r=0;r<2;r++){rr(5,8,0);rr(20,8,0);rr(5,32,1500);rr(20,32,1500);}
 for(int r=0;r<3;r++)rr(1,64,1500);for(int r=0;r<3;r++)rr(1,256,250);}
