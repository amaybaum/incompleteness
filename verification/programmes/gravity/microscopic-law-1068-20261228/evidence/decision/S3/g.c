#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef long long I; typedef unsigned long long U;
static U s0=88172645463325252ULL; static U rn(){s0^=s0<<13;s0^=s0>>7;s0^=s0<<17;return s0;} static double ru(){return (rn()>>11)*(1.0/9007199254740992.0);}
#define OFF 60
I g[2*OFF+1]; int N; int mode;
static inline I G(int n){return (n<-N||n>N)?0:g[n+OFF];}
/* cell: n[4],l[4]; order +x,-x,+y,-y */
static void coll(int*n,I*l){
  int E=n[0]+n[1]+n[2]+n[3],px=n[0]-n[1],py=n[2]-n[3],A=n[0]+n[1],Q=2*A-E;
  I gs[4];for(int i=0;i<4;i++)gs[i]=G(n[i]);
  I L=((l[0]*gs[1]+l[1])*gs[2]+l[2])*gs[3]+l[3];
  #define W(q) ({int a_=(E+(q))/2,b_=E-a_; G((a_+px)/2)*G((a_-px)/2)*G((b_+py)/2)*G((b_-py)/2);})
  int Qn=Q;I Ln=L;
  if(mode==2)return;
  if(mode==1){ /* cyclic permutation of the class */
    I tot=0,rank=0;int q0=((Q%4)+4)%4-4*(2*N+2);
    for(int q=q0;q<=8*N+8;q+=4){I w=W(q);if(q==Q)rank=tot+L;tot+=w;}
    I r=(rank+(I)(tot*0.6180339887))%tot;
    for(int q=q0;;q+=4){I w=W(q);if(r<w){Qn=q;Ln=r;break;}r-=w;}
  } else if((E&1)==0){ I w=W(-Q); if(L<w)Qn=-Q; }
  else { /* chain ordered by |Q| */
    static int ch[400]; static I w[400],m[400]; int c=((Q%4)+4)%4; int k=0,pos=0;
    for(int a=1;a<=8*N+8;a+=2){int q=(((a%4)+4)%4==c)?a:-a; ch[k]=q;w[k]=W(q); if(q==Q)pos=k; k++;}
    I r=0; m[k-1]=0;
    for(int i=k-1;i>0;i--){ r=w[i]-m[i]; if(r>w[i-1])r=w[i-1]; if(r<0)r=0; m[i-1]=r; }
    /* m[i]= edge i--i+1. state i: labels [0,m[i-1]) inner, then m[i] outer */
    I in=pos?m[pos-1]:0;
    if(pos&&L<in){Qn=ch[pos-1];Ln=(pos>1?m[pos-2]:0)+L;}
    else if(L<in+m[pos]){Qn=ch[pos+1];Ln=L-in;}
  }
  A=(E+Qn)/2;int B=E-A;n[0]=(A+px)/2;n[1]=(A-px)/2;n[2]=(B+py)/2;n[3]=(B-py)/2;
  for(int i=3;i>=0;i--){I q=G(n[i]);l[i]=Ln%q;Ln/=q;}
}
int main(int c,char**v){double sg=atof(v[1]);int L=atoi(v[2]),M=atoi(v[3]),T=atoi(v[4]);mode=atoi(v[5]);double bs=atof(v[6]);int diag=c>7?atoi(v[7]):0; if(c>8)s0^=(U)atoi(v[8])*0x9E3779B97F4A7C15ULL;
  for(int i=0;i<30;i++)rn();
  double K=getenv("KK")?atof(getenv("KK")):1000;N=0;for(int n=0;n<=OFF;n++){g[OFF+n]=g[OFF-n]=llround(K*exp(-n*n/(2*sg*sg)));if(g[OFF+n]>0)N=n;}
  int V=L*M;int*n=malloc(16*V),*n2=malloc(16*V);I*l=malloc(32*V),*l2=malloc(32*V);
  I tot=0;for(int i=-N;i<=N;i++)tot+=G(i);
  double k=2*M_PI/L;double*co=malloc(8*V);
  for(int y=0;y<M;y++)for(int x=0;x<L;x++){int i=y*L+x;co[i]=cos(k*(x+diag*y));
    double cum[2*OFF+1],z=0;for(int a=-N;a<=N;a++){z+=G(a)*exp(bs/sg*a*co[i]);cum[a+N]=z;}
    for(int a=0;a<4;a++){double r=ru()*z;int b=0;while(cum[b]<r)b++;n[4*i+a]=b-N;l[4*i+a]=(I)(ru()*G(b-N));}}
  int bad=0;I E0=0,P0=0;for(int i=0;i<V;i++){int a[4];I b[4];memcpy(a,n+4*i,16);memcpy(b,l+4*i,32);coll(a,b);
     if(a[0]+a[1]+a[2]+a[3]!=n[4*i]+n[4*i+1]+n[4*i+2]+n[4*i+3]||a[0]-a[1]!=n[4*i]-n[4*i+1]||a[2]-a[3]!=n[4*i+2]-n[4*i+3])bad++;
     coll(a,b); if(mode==0&&(memcmp(a,n+4*i,16)||memcmp(b,l+4*i,32)))bad++;}
  for(int i=0;i<4*V;i++)E0+=n[i];for(int i=0;i<V;i++)P0+=n[4*i]-n[4*i+1];
  if(getenv("ETA")){double a=0,b=0,st=0;for(int i=0;i<V;i++){int q=n[4*i]+n[4*i+1]-n[4*i+2]-n[4*i+3];coll(n+4*i,l+4*i);int r=n[4*i]+n[4*i+1]-n[4*i+2]-n[4*i+3];a+=q*r;b+=q*q;st+=(r!=-q&&abs(r+q)!=2);}
    double e=1+a/b;printf("sig=%g K=%g eta=%.5f (1/4s^2=%.5f) predicted nu=%.6f other=%.4f\n",sg,K,e,1/(4*sg*sg),e/(4*(2-e)),st/V);return 0;}
  double w=diag?acos(cos(k)):acos((1+cos(k))/2);double p=0,a0=0;double st=0,sx=0,sy=0,sxx=0,sxy=0;int cnt=0;int tend=T;double prevph=0,ph=0,ph0=0;
  for(int t=0;t<=T;t++){double e=0;for(int i=0;i<V;i++)e+=co[i]*(n[4*i]+n[4*i+1]+n[4*i+2]+n[4*i+3]);e*=2.0/V;
    if(t>0){double s=(e*cos(w)-p)/sin(w)*-1; /* e_t=A cos(wt+f): p=A cos(wt-w+f)= e cos w + A sin sin w */
      double S=(p-e*cos(w))/sin(w);double a=sqrt(e*e+S*S);double f=atan2(S,e);if(t==1){a0=a;ph0=f;prevph=f;}
      double d=f-prevph;while(d<-M_PI)d+=2*M_PI;while(d>M_PI)d-=2*M_PI;ph+=d;prevph=f;
      if(a<a0*exp(-1)){tend=t;} sx+=t;sy+=log(a);sxx+=(double)t*t;sxy+=t*log(a);cnt++; if(tend==t&&a<a0*exp(-1)){st=t;break;}}
    p=e;
    for(int i=0;i<V;i++)coll(n+4*i,l+4*i);
    for(int y=0;y<M;y++)for(int x=0;x<L;x++){int i=y*L+x;int d[4]={y*L+(x+1)%L,y*L+(x+L-1)%L,((y+1)%M)*L+x,((y+M-1)%M)*L+x};
      for(int a=0;a<4;a++){n2[4*d[a]+a]=n[4*i+a];l2[4*d[a]+a]=l[4*i+a];}}
    int*q=n;n=n2;n2=q;I*r=l;l=l2;l2=r;}
  I E1=0,P1=0;for(int i=0;i<4*V;i++)E1+=n[i];for(int i=0;i<V;i++)P1+=n[4*i]-n[4*i+1];
  double var=0;for(int i=0;i<4*V;i++)var+=(double)n[i]*n[i];var/=4*V;
  double G_=-(cnt*sxy-sx*sy)/(cnt*sxx-sx*sx);int te=st?(int)st:T;
  printf("sig=%g L=%d M=%d mode=%d diag=%d labels/chan=%lld bad=%d dE=%lld dP=%lld 1/e at %d%s Gamma=%.3e nu=2G/k2=%.5f speed/pred=%.4f a0=%.2f var=%.3f\n",sg,L,M,mode,diag,tot,bad,E1-E0,P1-P0,te,st?"":"(not reached)",G_,2*G_/(k*k*(1+diag)),ph/(te-1)/w,a0,var);
}
