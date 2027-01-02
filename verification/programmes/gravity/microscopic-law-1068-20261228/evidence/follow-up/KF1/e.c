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
int main(int a,char**b){srand(3);
 if(b[1][0]=='2'){
  for(int S=4;S<=16;S*=2){N=S;for(int n=-N;n<=N;n++)g[n]=1;rep("consecutive",S,0);}
  for(int S=4;S<=32;S*=2){N=4.5*S;int samp=S==32?2500:0;double s=S;
   {double c=0.5*0;long k=0;g[0]=1;for(int n=1;n<=N;n++){c+=exp(-n*n/2./s/s);long m=floor(c+.5);g[n]=g[-n]=m-k;k=m;}rep("once,sigmadel",S,samp);}
   for(int r=0;r<(S<32?2:1);r++){for(int n=0;n<=N;n++)g[n]=g[-n]=(rand()/(RAND_MAX+1.)<exp(-n*n/2./s/s));rep("once,random",S,samp);}
   int Ks[]={2,5,20,1000};for(int i=0;i<4;i++){for(int n=-N;n<=N;n++)g[n]=floor(Ks[i]*exp(-n*n/2./s/s)+.5);char nm[20];sprintf(nm,"labels K=%d",Ks[i]);rep(nm,S,samp);}
  }}
 else for(int S=3;S<=6;S++){if(S==4)continue;double s=S;N=4*S;static int v[4000];int k=0;
   for(int n=0;n<=N;n++)g[n]=g[-n]=(rand()/(RAND_MAX+1.)<exp(-n*n/2./s/s))||n==0;for(int n=-N;n<=N;n++)if(g[n])v[k++]=n;
   double num=0,den=0,num2=0;int mx=0,tr=S==3?150:40;
   for(int t=0;t<tr;t++){int x[6];for(int i=0;i<6;i++)x[i]=v[rand()%k];int P[3],E=0;for(int i=0;i<3;i++)P[i]=x[2*i]-x[2*i+1];for(int i=0;i<6;i++)E+=x[i];
    static int Q[20000][3];int n=0;
    for(int A=-2*N+abs(P[0]);A<=2*N-abs(P[0]);A+=2)if(H(P[0],A)>0)for(int B=-2*N+abs(P[1]);B<=2*N-abs(P[1]);B+=2)if(H(P[1],B)>0){int C=E-A-B;if(abs(C)>2*N)continue;if(H(P[2],C)>0){Q[n][0]=3*A-E;Q[n][1]=3*B-E;Q[n][2]=3*C-E;n++;}}
    if(n>mx)mx=n;double*c=malloc(8L*n*n);int*p=malloc(4*(n+1));double qq=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++){double z=0;for(int l=0;l<3;l++){double y=Q[i][l]+Q[j][l];z+=y*y;if(i==j)qq+=Q[i][l]*(double)Q[i][l];}c[(long)i*n+j]=z;}
    double h=hung(n,c,p)/n;num+=h;num2+=h*h;den+=qq/n;free(c);free(p);}
   double d=sd(),e=num/(2*den);printf("d=3 once,random s=%d letters=%d sd=%.2f biggest sector %d: eta=%.4f +-%.4f eta*sd^2=%.3f\n",S,k,d,mx,e,sqrt(num2/tr-num*num/tr/tr)/sqrt(tr)*tr/(2*den),e*d*d);fflush(stdout);}
}
