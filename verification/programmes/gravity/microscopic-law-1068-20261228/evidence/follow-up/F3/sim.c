// reflection law on angles: e^{ix'} = (z/|z|)^2 e^{-iy},  z = sum of nearest neighbours e^{ix}
// usage: sim d L T warm steps every mode pc seed A n  outfile
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <stdint.h>
typedef double R;
static int d,L,LZ,N; static uint64_t s[4];
static inline uint64_t rl(uint64_t x,int k){return (x<<k)|(x>>(64-k));}
static double U(){uint64_t r=rl(s[1]*5,7)*9,t=s[1]<<17;s[2]^=s[0];s[3]^=s[1];s[1]^=s[2];s[0]^=s[3];s[2]^=t;s[3]=rl(s[3],45);return ((r>>11)+0.5)/9007199254740992.0;}
static double G(){return sqrt(-2*log(U()))*cos(2*M_PI*U());}
static double vm(double K){ // von Mises (Best-Fisher)
  if(K<1e-9)return 2*M_PI*(U()-0.5);
  if(K>1e6)return G()/sqrt(K);
  double t=1+sqrt(1+4*K*K),r=(t-sqrt(2*t))/(2*K),q=(1+r*r)/(2*r),f,c,u;
  do{f=cos(M_PI*U());f=(1+q*f)/(q+f);c=K*(q-f);u=U();}while(!(c*(2-c)-u>0||log(c/u)+1-c>=0));
  return (U()<.5?-1:1)*acos(f>1?1:f<-1?-1:f);}
static R *zr,*zi;
static void field(const R*a,R*z){
 for(int k=0;k<LZ;k++)for(int j=0;j<L;j++){int o=(k*L+j)*L;R*p=z+o;const R*c=a+o;
  const R*u=a+(k*L+(j+1)%L)*L,*v=a+(k*L+(j+L-1)%L)*L;
  if(d==3){const R*f=a+(((k+1)%L)*L+j)*L,*g=a+(((k+L-1)%L)*L+j)*L;for(int i=0;i<L;i++)p[i]=u[i]+v[i]+f[i]+g[i];}
  else for(int i=0;i<L;i++)p[i]=u[i]+v[i];
  p[0]+=c[L-1]+c[1];p[L-1]+=c[L-2]+c[0];for(int i=1;i<L-1;i++)p[i]+=c[i-1]+c[i+1];}}
static void EP(const R*yr,const R*yi,const R*xr,const R*xi,double*E,double*P){field(xr,zr);field(xi,zi);double e=0,p=0;
 for(int i=0;i<N;i++){e+=2*d-(zr[i]*yr[i]+zi[i]*yi[i]);p+=zi[i]*yr[i]-zr[i]*yi[i];}*E=e/N;*P=p/N;}
int main(int c,char**v){d=atoi(v[1]);L=atoi(v[2]);double T=atof(v[3]);int warm=atoi(v[4]),steps=atoi(v[5]),ev=atoi(v[6]),mode=atoi(v[7]);double pc=atof(v[8]);
 uint64_t sd=atoi(v[9]);double A=atof(v[10]);int nm=atoi(v[11]);FILE*o=fopen(v[12],"wb");
 for(int i=0;i<4;i++){sd+=0x9e3779b97f4a7c15ULL;uint64_t z=sd;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;s[i]=z^(z>>31);}
 LZ=d==3?L:1;N=L*L*LZ;R*b[4];for(int i=0;i<4;i++)b[i]=malloc(N*sizeof(R));zr=malloc(N*sizeof(R));zi=malloc(N*sizeof(R));
 R*yr=b[0],*yi=b[1],*xr=b[2],*xi=b[3];
 for(int i=0;i<N;i++){xr[i]=yr[i]=1;xi[i]=yi[i]=0;}
 // state (y,x) sampled from exp(-E/T): heat bath mixed with the law itself
 for(int w=0;w<warm;w++){field(xr,zr);field(xi,zi);int hb=(w%8<2)||w>=warm-2;
  for(int i=0;i<N;i++){double q=zr[i]*zr[i]+zi[i]*zi[i];
   if(hb){double m=sqrt(q),t=vm(m/T),C=cos(t),S=sin(t);yr[i]=(zr[i]*C-zi[i]*S)/m;yi[i]=(zr[i]*S+zi[i]*C)/m;}
   else{double a=(zr[i]*zr[i]-zi[i]*zi[i])/q,B=2*zr[i]*zi[i]/q,r=yr[i],h=yi[i];yr[i]=a*r+B*h;yi[i]=B*r-a*h;}}
  R*t=yr;yr=xr;xr=t;t=yi;yi=xi;xi=t;}
 int nd=d==3?7:3; int D3[7][3]={{1,0,0},{0,1,0},{0,0,1},{1,1,0},{1,0,1},{0,1,1},{1,1,1}},D2[3][3]={{1,0,0},{0,1,0},{1,1,0}};
 double kk=2*M_PI*nm/L;
 for(int m=0;m<nd&&A>0;m++){int*D=d==3?D3[m]:D2[m];double cw=0;for(int a=0;a<d;a++)cw+=cos(kk*D[a])/d;double ph=2*M_PI*U();
  for(int k=0;k<LZ;k++)for(int j=0;j<L;j++)for(int i=0;i<L;i++){int n=(k*L+j)*L+i;double g=A*cos(kk*(D[0]*i+D[1]*j+D[2]*k)+ph),C=cos(g),S=sin(g),r=xr[n],h=xi[n];
   xr[n]=r*C-h*S;xi[n]=r*S+h*C;g*=cw;C=cos(g);S=sin(g);r=yr[n];h=yi[n];yr[n]=r*C-h*S;yi[n]=r*S+h*C;}}
 double E0,P0,E1,P1;EP(yr,yi,xr,xi,&E0,&P0);double skip=0;
 double*pf=malloc(sizeof(double)*nd*L*4),*mk[2];for(int c2=0;c2<2;c2++){mk[c2]=malloc(L*sizeof(double));for(int i=0;i<L;i++)mk[c2][i]=(i%2==c2);} double*r=malloc(L*sizeof(double));
 for(int t=0;t<=steps;t++){
  if(t%ev==0){memset(pf,0,sizeof(double)*nd*L*4);
   for(int cp=0;cp<2;cp++)for(int q=0;q<2;q++){const R*a=q?xi:xr;double*f=pf+(2*cp+q)*nd*L;
    for(int k=0;k<LZ;k++)for(int j=0;j<L;j++){const R*r0=a+(k*L+j)*L;const double*M=mk[(j+k+t+cp)%2];double S=0;for(int i=0;i<L;i++){r[i]=r0[i]*M[i];S+=r[i];}
     for(int i=0;i<L;i++)f[i]+=r[i];f[L+j]+=S;
     int m3=d==3?3:2;double*g=f+m3*L;for(int i=0;i<L-j;i++)g[i+j]+=r[i];for(int i=L-j;i<L;i++)g[i+j-L]+=r[i];
     if(d==3){f[2*L+k]+=S;g=f+4*L;for(int i=0;i<L-k;i++)g[i+k]+=r[i];for(int i=L-k;i<L;i++)g[i+k-L]+=r[i];
      f[5*L+(j+k)%L]+=S;int h=(j+k)%L;g=f+6*L;for(int i=0;i<L-h;i++)g[i+h]+=r[i];for(int i=L-h;i<L;i++)g[i+h-L]+=r[i];}}}
   fwrite(pf,sizeof(double),nd*L*4,o);}
  field(xr,zr);field(xi,zi);
  if(mode==0){for(int i=0;i<N;i++){double q=1/(zr[i]*zr[i]+zi[i]*zi[i]),a=(zr[i]*zr[i]-zi[i]*zi[i])*q,B=2*zr[i]*zi[i]*q,r=yr[i],h=yi[i];yr[i]=a*r+B*h;yi[i]=B*r-a*h;}}
  else if(mode==1){for(int i=0;i<N;i++){double q=zr[i]*zr[i]+zi[i]*zi[i],w=q*1e4;if(w-floor(w)<pc){skip++;continue;}double a=(zr[i]*zr[i]-zi[i]*zi[i])/q,B=2*zr[i]*zi[i]/q,r=yr[i],h=yi[i];yr[i]=a*r+B*h;yi[i]=B*r-a*h;}}
  else for(int i=0;i<N;i++){double F=(zi[i]*xr[i]-zr[i]*xi[i])/d,C=cos(F),S=sin(F),a=xr[i]*xr[i]-xi[i]*xi[i],B=2*xr[i]*xi[i],ar=a*C-B*S,ai=a*S+B*C,r=yr[i],h=yi[i];yr[i]=ar*r+ai*h;yi[i]=ai*r-ar*h;}
  R*t2=yr;yr=xr;xr=t2;t2=yi;yi=xi;xi=t2;}
 EP(yr,yi,xr,xi,&E1,&P1);
 printf("d=%d L=%d T=%g mode=%d n=%d A=%g seed=%s: E %.10f -> %.10f  P %.3e -> %.3e  skip %.4f\n",d,L,T,mode,nm,A,v[9],E0,E1,P0,P1,skip/N/(steps+1));}
