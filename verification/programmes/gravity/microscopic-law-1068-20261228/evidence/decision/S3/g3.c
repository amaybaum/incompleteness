#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef long long I; typedef unsigned long long U;
static U s0=88172645463325252ULL; static U rn(){s0^=s0<<13;s0^=s0>>7;s0^=s0<<17;return s0;} static double ru(){return (rn()>>11)*(1.0/9007199254740992.0);}
#define OFF 60
I g[2*OFF+1];int N,mode;
static inline I G(int n){return (n<-N||n>N)?0:g[n+OFF];}
static void coll(int*n,I*l,int j){ if(mode==2)return;
  int E=0;for(int a=0;a<6;a++)E+=n[a]; int r=((E%3)+3)%3,s=r==0?0:(r==1?1:-1),b=(E-s)/3,m[6]; I w=1,L=0,w2=1;
  for(int i=0;i<3;i++){int c=b+(i==j?s:0),d=c-(n[2*i]+n[2*i+1])/1; /* A'-A=2(c-A); each channel shifts by c-A */ m[2*i]=n[2*i]+d;m[2*i+1]=n[2*i+1]+d;}
  for(int a=0;a<6;a++){I q=G(n[a]);w*=q;L=L*q+l[a];w2*=G(m[a]);}
  if(L<w&&L<w2){for(int a=5;a>=0;a--){I q=G(m[a]);n[a]=m[a];l[a]=L%q;L/=q;}}
}
int main(int c,char**v){double sg=atof(v[1]);int L=atoi(v[2]),M=atoi(v[3]),T=atoi(v[4]);mode=atoi(v[5]);double bs=atof(v[6]);
  for(int i=0;i<30;i++)rn();double K=200;for(int n=0;n<=OFF;n++){g[OFF+n]=g[OFF-n]=llround(K*exp(-n*n/(2*sg*sg)));if(g[OFF+n]>0)N=n;}
  int V=L*M*M;int*n=malloc(24*V),*n2=malloc(24*V),*J=malloc(4*V);I*l=malloc(48*V),*l2=malloc(48*V);double k=2*M_PI/L;double*co=malloc(8*V);
  for(int i=0;i<V;i++){int x=i%L;co[i]=cos(k*x);J[i]=rn()%3;double cum[2*OFF+1],z=0;for(int a=-N;a<=N;a++){z+=G(a)*exp(bs/sg*a*co[i]);cum[a+N]=z;}
    for(int a=0;a<6;a++){double r=ru()*z;int b=0;while(cum[b]<r)b++;n[6*i+a]=b-N;l[6*i+a]=(I)(ru()*G(b-N));}}
  int bad=0;for(int i=0;i<V;i++){int a[6];I b[6];memcpy(a,n+6*i,24);memcpy(b,l+6*i,48);coll(a,b,J[i]);int e=0;for(int q=0;q<6;q++)e+=a[q]-n[6*i+q];for(int q=0;q<3;q++)if(a[2*q]-a[2*q+1]!=n[6*i+2*q]-n[6*i+2*q+1])e=1;if(e)bad++;coll(a,b,J[i]);if(memcmp(a,n+6*i,24)||memcmp(b,l+6*i,48))bad++;}
  if(getenv("ETA")){double a=0,b=0;for(int i=0;i<V;i++){int*p=n+6*i;double E=0;for(int q=0;q<6;q++)E+=p[q];double q=p[0]+p[1]-E/3;coll(p,l+6*i,J[i]);double r=p[0]+p[1]-E/3;a+=q*r;b+=q*q;}double e=1+a/b;printf("sig=%g eta=%.5f predicted nu=%.5f bad=%d\n",sg,e,e/(3*(2-e)),bad);return 0;}
  double w=acos((2+cos(k))/3),p=0,a0=0,sx=0,sy=0,sxx=0,sxy=0,prevph=0,ph=0;int cnt=0,st=0;I E0=0;for(int i=0;i<6*V;i++)E0+=n[i];
  for(int t=0;t<=T;t++){double e=0;for(int i=0;i<V;i++){int*q=n+6*i;e+=co[i]*(q[0]+q[1]+q[2]+q[3]+q[4]+q[5]);}e*=2.0/V;
    if(t>0){double S=(p-e*cos(w))/sin(w),a=sqrt(e*e+S*S),f=atan2(S,e);if(t==1){a0=a;prevph=f;}double d=f-prevph;while(d<-M_PI)d+=2*M_PI;while(d>M_PI)d-=2*M_PI;ph+=d;prevph=f;
      sx+=t;sy+=log(a);sxx+=(double)t*t;sxy+=t*log(a);cnt++;if(a<a0*exp(-1)){st=t;break;}}
    p=e;for(int i=0;i<V;i++)coll(n+6*i,l+6*i,J[i]);
    for(int zc=0;zc<M;zc++)for(int y=0;y<M;y++)for(int x=0;x<L;x++){int i=(zc*M+y)*L+x;int d[6]={i-x+(x+1)%L,i-x+(x+L-1)%L,(zc*M+(y+1)%M)*L+x,(zc*M+(y+M-1)%M)*L+x,(((zc+1)%M)*M+y)*L+x,(((zc+M-1)%M)*M+y)*L+x};
      for(int a=0;a<6;a++){n2[6*d[a]+a]=n[6*i+a];l2[6*d[a]+a]=l[6*i+a];}}
    int*q=n;n=n2;n2=q;I*r=l;l=l2;l2=r;}
  I E1=0;double var=0;for(int i=0;i<6*V;i++){E1+=n[i];var+=(double)n[i]*n[i];}
  int te=st?st:T;double Ga=-(cnt*sxy-sx*sy)/(cnt*sxx-sx*sx);
  printf("d=3 sig=%g L=%d M=%d mode=%d bad=%d dE=%lld 1/e at %d%s Gamma=%.3e nu=%.5f speed/pred=%.4f var=%.3f\n",sg,L,M,mode,bad,E1-E0,te,st?"":"(not reached)",Ga,2*Ga/(k*k),ph/(te-1)/w,var/(6*V));}
