// k3 L T warm steps ev A seed out modefile ; A>0: twin runs (difference), A=0: equilibrium series
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <stdint.h>
typedef float f;static int L,N;static uint64_t S=1;
static double U(){S+=0x9e3779b97f4a7c15ULL;uint64_t z=S;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;z^=z>>31;return((z>>11)+.5)/9007199254740992.;}
typedef double D;typedef struct{D*r,*i;}C;
static C nw(){C c;c.r=aligned_alloc(64,N*8+64);c.i=aligned_alloc(64,N*8+64);return c;}
static D*z1,*z2;
static void sum(const D*a,D*z){int Q=L*L;for(int k=0;k<L;k++)for(int j=0;j<L;j++){int o=k*Q+j*L;const D*c=a+o,*p=a+k*Q+(j+1)%L*L,*q=a+k*Q+(j+L-1)%L*L,*r=a+(k+1)%L*Q+j*L,*s=a+(k+L-1)%L*Q+j*L;D*w=z+o;
 for(int i=1;i<L-1;i++)w[i]=c[i-1]+c[i+1]+p[i]+q[i]+r[i]+s[i];w[0]=c[L-1]+c[1]+p[0]+q[0]+r[0]+s[0];w[L-1]=c[L-2]+c[0]+p[L-1]+q[L-1]+r[L-1]+s[L-1];}}
static double pc=0;static unsigned char*sk;
static void step(C*y,C*x){sum(x->r,z1);sum(x->i,z2);D*a=y->r,*b=y->i;
 for(int n=0;n<N;n++){D A=z1[n]*a[n]+z2[n]*b[n],B=z2[n]*a[n]-z1[n]*b[n],q=1/(z1[n]*z1[n]+z2[n]*z2[n]);/*z ybar=(A,B); x'=z*(z ybar)/|z|^2*/
  D R=(z1[n]*A-z2[n]*B)*q,I=(z1[n]*B+z2[n]*A)*q;if(sk&&sk[n])continue;a[n]=R;b[n]=I;}
 C t=*y;*y=*x;*x=t;}
static void heat(C*y,C*x,double T){sum(x->r,z1);sum(x->i,z2);for(int n=0;n<N;n++){double m=hypot(z1[n],z2[n]),K=m/T,t;
  // rejection: gaussian-type envelope 1-cos t >= 2t^2/pi^2 replaced by Cauchy-free method: propose sin(t/2)=s, density exp(-2K s^2)
  for(;;){double g=sqrt(-2*log(U()))*cos(2*M_PI*U())/(2*sqrt(K));if(fabs(g)>=1)continue;/* dt=2ds/sqrt(1-s^2): accept with weight c/sqrt(1-s^2)*/ double w=1/sqrt(1-g*g);if(w>4)w=4;if(U()*4<w){t=2*asin(g);break;}}
  double c=cos(t)/m,s=sin(t)/m;y->r[n]=z1[n]*c-z2[n]*s;y->i[n]=z1[n]*s+z2[n]*c;}C t=*y;*y=*x;*x=t;}
int main(int ac,char**v){L=atoi(v[1]);double T=atof(v[2]);int warm=atoi(v[3]),st=atoi(v[4]),ev=atoi(v[5]);double A=atof(v[6]);S=atoi(v[7])*1000003ULL;FILE*o=fopen(v[8],"wb");
 int M=0,md[64][3];{FILE*g=fopen(v[9],"r");while(fscanf(g,"%d %d %d",md[M],md[M]+1,md[M]+2)==3)M++;}
 N=L*L*L;z1=aligned_alloc(64,N*8+64);z2=aligned_alloc(64,N*8+64);C x=nw(),y=nw();for(int n=0;n<N;n++)x.r[n]=y.r[n]=1,x.i[n]=y.i[n]=0;
 if(T>0)for(int w=0;w<warm;w++){heat(&y,&x,T);heat(&y,&x,T);if(w<warm-1)for(int j=0;j<L/2+w%7;j++)step(&y,&x);}
 double e=0,P=0;sum(x.r,z1);sum(x.i,z2);for(int n=0;n<N;n++)e+=6-z1[n]*y.r[n]-z2[n]*y.i[n],P+=z2[n]*y.r[n]-z1[n]*y.i[n];
 C X=nw(),Y=nw();double k0=2*M_PI/L;D*c=malloc(N*8*M),*s=malloc(N*8*M);
 for(int m=0;m<M;m++)for(int n=0;n<N;n++){double a=k0*(md[m][0]*(n%L)+md[m][1]*(n/L%L)+md[m][2]*(n/L/L));c[m*N+n]=cos(a);s[m*N+n]=sin(a);}
 if(A>0)for(int n=0;n<N;n++){double p=0,q=0;for(int m=0;m<M;m++){double w=acos((cos(k0*md[m][0])+cos(k0*md[m][1])+cos(k0*md[m][2]))/3),ph=1.7*m*m+.3;p+=A*cos(ph)*c[m*N+n]-A*sin(ph)*s[m*N+n];q+=A*cos(ph+w)*c[m*N+n]-A*sin(ph+w)*s[m*N+n];}
  /* x ~ cos(kn+ph), before ~ cos(kn+ph+w): moves with D~e^{-iwt} */
  X.r[n]=x.r[n]*cos(p)-x.i[n]*sin(p);X.i[n]=x.r[n]*sin(p)+x.i[n]*cos(p);Y.r[n]=y.r[n]*cos(q)-y.i[n]*sin(q);Y.i[n]=y.r[n]*sin(q)+y.i[n]*cos(q);}
 D*F=malloc(N*8);double nn=0;
 for(int t=0;t<=st;t++){if(t%ev==0){int cps=A>0?1:2;for(int cp=0;cp<cps;cp++){
   if(A>0){for(int n=0;n<N;n++)F[n]=X.i[n]*x.r[n]-X.r[n]*x.i[n];}
   else{double a=0,b=0;for(int k=0,n=0;k<L;k++)for(int j=0;j<L;j++)for(int i=0;i<L;i++,n++)if((i+j+k+t+cp)%2==0)a+=x.r[n],b+=x.i[n];double h=hypot(a,b);a/=h;b/=h;for(int k=0,n=0;k<L;k++)for(int j=0;j<L;j++)for(int i=0;i<L;i++,n++)F[n]=(i+j+k+t+cp)%2?0:x.i[n]*a-x.r[n]*b;}
   for(int m=0;m<M;m++){double a=0,b=0;D*p=c+m*N,*q=s+m*N;
#pragma omp simd reduction(+:a,b)
    for(int n=0;n<N;n++){a+=F[n]*p[n];b-=F[n]*q[n];}double w[2]={a,b};fwrite(w,8,2,o);}}}
  if(ac>10){if(!sk)sk=malloc(N);for(int n=0;n<N;n++)sk[n]=U()<atof(v[10]);}step(&y,&x);if(A>0)step(&Y,&X);}
 double e1=0,P1=0;sum(x.r,z1);sum(x.i,z2);for(int n=0;n<N;n++)e1+=6-z1[n]*y.r[n]-z2[n]*y.i[n],P1+=z2[n]*y.r[n]-z1[n]*y.i[n];
 if(A>0)for(int n=0;n<N;n++)nn+=pow(X.r[n]-x.r[n],2)+pow(X.i[n]-x.i[n],2);
 printf("L%d T%g A%g: E/N %.9f %.9f P/N %.3e %.3e rms diff/A %.3g\n",L,T,A,e/N,e1/N,P/N,P1/N,A>0?sqrt(nn/N)/A:0);}
