// K3's own program. d=3 gas, simple table; channels i=+axis i, i+3=-axis i
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef int64_t i64;
static uint64_t st[2]={0x1234567,0x9abcdef1};
static inline uint64_t rnd(void){uint64_t a=st[0],b=st[1];st[0]=b;a^=a<<23;st[1]=a^b^(a>>17)^(b>>26);return st[1]+b;}
static inline double ur(void){return (rnd()>>11)*0x1p-53;}
#define M 200
static i64 gt[2*M+1];static int NN,mode;
#define g(n) (((n)<-NN||(n)>NN)?0:gt[(n)+M])
typedef struct{int n[6];int l[6];}S;
static void setg(double s,double K){NN=0;for(int n=0;n<M;n++){i64 v=llround(K*exp(-n*n/(2*s*s)));gt[M+n]=gt[M-n]=v;if(v)NN=n;}}

static void coll(S*c,int h){ if(mode==2)return; int*n=c->n,*l=c->l;int E=0;for(int i=0;i<6;i++)E+=n[i];int r=((E%3)+3)%3;int b=(E-r)/3;
 int m[6];i64 w=1,w2=1,L=0;int ax[3]={h%3,(h%3+1+(h/3))%3,(h%3+2-(h/3))%3};
 for(int i=0;i<3;i++){int ci=b+(r==1&&i==ax[0])+(r==2&&i!=ax[0]);int d=ci-n[i]-n[i+3];m[i]=n[i]+d;m[i+3]=n[i+3]+d;}
 for(int q=0;q<6;q++){int a=ax[q%3]+3*(q/3);w*=g(n[a]);L=L*g(n[a])+l[a];w2*=g(m[a]);}
 if(L<w2){for(int q=5;q>=0;q--){int a=ax[q%3]+3*(q/3);n[a]=m[a];l[a]=L%g(n[a]);L/=g(n[a]);}}}

int main(int ac,char**av){double s=atof(av[1]),K=atof(av[2]);setg(s,K);int Lx=atoi(av[3]),Ly=atoi(av[4]),Lz=atoi(av[5]),T=atoi(av[6]);mode=atoi(av[7]);int k[3]={atoi(av[8]),atoi(av[9]),atoi(av[10])};double b=.5;for(int i=0;i<40;i++)rnd();
 int D[3]={Lx,Ly,Lz},V=Lx*Ly*Lz;S*c=malloc(V*sizeof(S)),*e=malloc(V*sizeof(S));int*h=malloc(4*V),*nb=malloc(24*V);double*co=malloc(8*V);double q[3],k2=0,cw=0;for(int a=0;a<3;a++){q[a]=2*M_PI*k[a]/D[a];k2+=q[a]*q[a];cw+=cos(q[a])/3;}double w=acos(cw);
 double cum[2*M+1];int bad=0;
 for(int i=0;i<V;i++){int x[3]={i%Lx,i/Lx%Ly,i/Lx/Ly};co[i]=cos(q[0]*x[0]+q[1]*x[1]+q[2]*x[2]);h[i]=rnd()%6;
  for(int a=0;a<6;a++){int y[3]={x[0],x[1],x[2]};y[a%3]=(y[a%3]+(a<3?1:D[a%3]-1))%D[a%3];nb[6*i+a]=y[0]+Lx*(y[1]+Ly*y[2]);}
  double z=0;for(int n=-NN;n<=NN;n++)cum[n+NN]=(z+=g(n)*exp(b/s*n*co[i]));for(int a=0;a<6;a++){double r=ur()*z;int u=0;while(cum[u]<r)u++;c[i].n[a]=u-NN;c[i].l[a]=ur()*g(u-NN);}
  S p=c[i];coll(&p,h[i]);int e1=0;for(int a=0;a<6;a++)e1+=p.n[a]-c[i].n[a];if(e1)bad++;for(int a=0;a<3;a++)if(p.n[a]-p.n[a+3]!=c[i].n[a]-c[i].n[a+3])bad++;coll(&p,h[i]);if(memcmp(&p,c+i,sizeof(S)))bad++;}
 int P=(int)ceil(2*M_PI/w);double cc=0,ss=0,cs=0,ec=0,es=0,sx=0,sy=0,sxx=0,sxy=0,sf=0,sxf=0,pf=0,A0=0,A=0;int m=0;
 for(int t=0;t<T;t++){double E=0;for(int i=0;i<V;i++){int z=0;for(int a=0;a<6;a++)z+=c[i].n[a];E+=co[i]*z;}E*=2./V;
   double C=cos(w*t),Sn=sin(w*t);cc+=C*C;ss+=Sn*Sn;cs+=C*Sn;ec+=E*C;es+=E*Sn;
   if(t%P==P-1){double dt=cc*ss-cs*cs,a=(ec*ss-es*cs)/dt,bb=(es*cc-ec*cs)/dt;A=hypot(a,bb);double ph=atan2(bb,a);while(ph-pf>M_PI)ph-=2*M_PI;while(ph-pf<-M_PI)ph+=2*M_PI;pf=ph;double tm=t-(P-1)/2.;if(!m)A0=A;
     m++;double la=log(A);sx+=tm;sy+=la;sxx+=tm*tm;sxy+=tm*la;sf+=ph;sxf+=tm*ph;cc=ss=cs=ec=es=0;if(A<0.35*A0)break;}
   for(int i=0;i<V;i++)coll(c+i,h[i]);
   for(int i=0;i<V;i++)for(int a=0;a<6;a++){e[nb[6*i+a]].n[a]=c[i].n[a];e[nb[6*i+a]].l[a]=c[i].l[a];}S*z=c;c=e;e=z;}
 double dd=m*sxx-sx*sx,G=-(m*sxy-sx*sy)/dd,dw=-(m*sxf-sx*sf)/dd;
 printf("d3 s=%g K=%g %dx%dx%d mode %d k=(%d,%d,%d) wl=%.1f bad=%d win=%d A %.3f->%.3f Gamma=%.4g nu=%.5f freq/pred=%.5f\n",s,K,Lx,Ly,Lz,mode,k[0],k[1],k[2],2*M_PI/sqrt(k2),bad,m,A0,A,G,2*G/k2,1+dw/w);}
