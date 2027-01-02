// own program: L T kap f mode(0 plain ties-even,1 same-rank-in-D,2 counting,3 ideal wide list) steps seedamp seed back out
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#undef I
typedef long long L8;typedef __int128 X;typedef double complex cd;
static unsigned long long s_;static double U(){s_^=s_<<13;s_^=s_>>7;s_^=s_<<17;return ((s_>>12)+.5)/4503599627370496.;}
static double Ga(){return sqrt(-2*log(U()))*cos(6.283185307179586*U());}
static int L,N,f,mode;static L8 kap;static double T;static L8*x,*y,*D,*E;static X*lab;static double*eta,*ee;static long rej;
static X pw(L8 e){X r=1;for(int i=1;i<f;i++)r*=e;return r;}
static L8 md(L8 a,L8 b){a%=b;return a<0?a+b:a;}
static void tick(){double b=4.*kap/(1+4.*kap);for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=j*L+i;
 L8 S=x[j*L+(i+1)%L]+x[j*L+(i+L-1)%L]+x[((j+1)%L)*L+i]+x[((j+L-1)%L)*L+i],p=S-4*y[n],P=p+D[n],q;
 if(mode==0){L8 r=llrint(S/2.);y[n]=r-y[n];continue;}
 double c=b*P;
 if(mode==3){double u=p-2*c+4*ee[n];L8 m=llrint((u-S)/4.);q=S+4*m;double en=(u-q)/4;ee[n]=en;eta[n]=q-(p-2*c);y[n]=(S-q)/4;D[n]=P+q;continue;}
 // counting rule: H4 = 4*(energy)
 L8 H4=p*p+4*kap*D[n]*D[n]+4*E[n];
 // sources: p'' = S mod 4, D=P-p''. targets: p' = S mod 4, D' = P+p' i.e. in F(E,-P): Theta D' = -P-p'
 double A=H4-4.*kap*P*(double)P+c*c*(1+4.*kap),w=A>0?sqrt(A/(1+4.*kap)):0;
 L8 lo=(L8)floor(c-w)-1,hi=(L8)ceil(c+w)+1;static X gb[200000];static L8 qb[200000];X a=0,bb=0,rk=-1;int nb=0;
 for(L8 v=lo+md(S-lo,4);v<=hi;v+=4){L8 e4=H4-v*v-4*kap*(P-v)*(P-v);if(v==p)rk=a+lab[n];if(e4>=4)a+=pw(e4/4);}
 L8 lo2=-hi;for(L8 v=lo2+md(S-lo2,4);v<=-lo;v+=4){L8 e4=H4-v*v-4*kap*(P+v)*(P+v);if(e4>=4){X g=pw(e4/4);gb[nb]=g;qb[nb++]=v;bb+=g;}}
 if(rk<0){printf("ERR\n");exit(1);}
 // F(E,-P) ordered by p' ascending; same rank by p = reflection; mode 1: opposite order
 X t=a>=bb?rk-(a-bb+1)/2:rk+(bb-a+1)/2;if(mode==1)t=bb-1-(a>=bb?rk-(a-bb)/2:rk+(bb-a)/2);
 if(t<0||t>=bb){rej++;D[n]=-D[n];eta[n]=0;continue;}
 int k=0;while(t>=gb[k])t-=gb[k++];q=qb[k];
 eta[n]=q-(mode==1?-p:2*c-p)*1. ; if(mode==2)eta[n]=q-(p-2*c)*1.;
 lab[n]=t;D[n]=P+q;E[n]=(H4-q*q-4*kap*D[n]*D[n])/4;y[n]=(S-q)/4;}
 L8*z=x;x=y;y=z;}
static void tot(L8*e,L8*w,L8*m){*e=*w=*m=0;for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=j*L+i;L8 v[4]={x[j*L+(i+1)%L],x[j*L+(i+L-1)%L],x[((j+1)%L)*L+i],x[((j+L-1)%L)*L+i]};for(int a=0;a<4;a++){L8 u=v[a]-y[n];*w+=u*u;*m+=u;}*e+=E[n]+kap*D[n]*D[n];*m+=D[n];}*e+=*w;}
int main(int c,char**v){L=atoi(v[1]);T=atof(v[2]);kap=atoi(v[3]);f=atoi(v[4]);mode=atoi(v[5]);int st=atoi(v[6]);double am=atof(v[7])*sqrt(T);s_=88172645463325252ULL+7919*atoi(v[8]);int back=atoi(v[9]);N=L*L;
 for(int i=0;i<50;i++)U();
 double*a=calloc(N,8),*b=calloc(N,8);for(int w=0;w<160;w++){for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=j*L+i;double S=(a[j*L+(i+1)%L]+a[j*L+(i+L-1)%L]+a[((j+1)%L)*L+i]+a[((j+L-1)%L)*L+i])/4;b[n]=(w%5==0||w>157)?S+sqrt(T/8)*Ga():2*S-b[n];}double*t=a;a=b;b=t;}
 x=malloc(N*8);y=malloc(N*8);D=calloc(N,8);E=calloc(N,8);lab=calloc(N,16);eta=calloc(N,8);ee=calloc(N,8);
 int ms[2]={L/16,L/8};double sf=sqrt(4.*kap/(1+4.*kap));for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=j*L+i;double u=a[n],w=b[n];
  if(am>0)for(int m=0;m<2;m++){double k=2*M_PI*ms[m]/L,om=sf*acos((cos(k)+1)/2);u+=am*(cos(k*i)+cos(k*j+1));w+=am*(cos(k*i+om)+cos(k*j+1+om));}
  x[n]=llrint(u);y[n]=llrint(w);if(mode){D[n]=llrint(sqrt(T/2/kap)*Ga());ee[n]=U()-.5;}
  if(mode==1||mode==2){double q=0;for(int i=0;i<f;i++)q-=T*log(U());E[n]=ceil(q);X g=pw(E[n]);lab[n]=(X)(U()*(double)g);if(lab[n]>=g)lab[n]=g-1;}}
 L8 e0,w0,m0,e1,w1,m1;tot(&e0,&w0,&m0);size_t B=N*8;L8*cx=malloc(B),*cy=malloc(B),*cD=malloc(B),*cE=malloc(B);X*cl=malloc(2*B);for(int n=0;n<N;n++)cx[n]=x[n],cy[n]=y[n],cD[n]=D[n],cE[n]=E[n],cl[n]=lab[n];
 // record Fourier of eta (axis both ways, m=1..L/4) and of x,D at the two seeded modes
 FILE*o=c>10?fopen(v[10],"wb"):0;int K=L/4;double*ca=malloc(L*8),*sa=malloc(L*8);for(int i=0;i<L;i++)ca[i]=cos(2*M_PI*i/L),sa[i]=sin(2*M_PI*i/L);
 double*r1=malloc(L*8),*r2=malloc(L*8);cd*buf=malloc(sizeof(cd)*(2*K+12));
 for(int t=0;t<=st;t++){if(o){if(t<st||1){}
   int nq=0;for(int wh=0;wh<4;wh++){ // 0 eta(prev tick),1 y,2 x,3 D
    for(int i=0;i<L;i++)r1[i]=r2[i]=0;for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=j*L+i;double q=wh==0?eta[n]:wh==1?(double)y[n]:wh==2?(double)x[n]:(double)D[n];r1[i]+=q;r2[j]+=q;}
    int kn=wh==0?K:2;for(int m0=0;m0<kn;m0++){int m=wh==0?m0+1:ms[m0];cd s1=0,s2=0;for(int i=0;i<L;i++){cd h=ca[i*m%L]-_Complex_I*sa[i*m%L];s1+=r1[i]*h;s2+=r2[i]*h;}buf[nq++]=s1/L;buf[nq++]=s2/L;}}
   fwrite(buf,sizeof(cd),nq,o);}
  if(t<st)tick();}
 tot(&e1,&w1,&m1);printf("L%d T%g kap%lld f%d mode%d st%d E %lld->%lld wave %lld->%lld P %lld->%lld rej %ld\n",L,T,kap,f,mode,st,e0,e1,w0,w1,m0,m1,rej);
 if(back){L8*t=x;x=y;y=t;for(int n=0;n<N;n++)D[n]=-D[n];for(int s=0;s<st;s++)tick();t=x;x=y;y=t;long bad=0;for(int n=0;n<N;n++)bad+=(x[n]!=cx[n])+(y[n]!=cy[n])+(D[n]!=-cD[n])+(E[n]!=cE[n])+(lab[n]!=cl[n]);printf(" back differences %ld\n",bad);}
 if(o)fclose(o);}
