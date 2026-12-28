// K1: rounded rule, own code. x' = nearest(S/3) - y ; energy E=sum x^2+y^2-x*S(y)/3
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <stdint.h>
typedef int32_t I; typedef long long LL;
static uint64_t s=88172645463325252ULL;static double U(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)*0x1p-53;}
static inline I r3(I S){I m=((S%3)+3)%3;return (S-m)/3+(m==2);}   // nearest
static int L,D,V;static I *a,*b,*c;static int *nb;
static void net(int l,int d){L=l;D=d;V=d==3?l*l*l:l;free(a);free(b);free(c);free(nb);a=calloc(V,4);b=calloc(V,4);c=calloc(V,4);nb=malloc(24L*V);
 for(int i=0;i<V;i++){ if(d==1){nb[6*i]=(i+1)%l;nb[6*i+1]=(i+l-1)%l;for(int j=2;j<6;j++)nb[6*i+j]=i;}
  else{int z=i%l,y=i/l%l,x=i/l/l;int q[6][3]={{x+1,y,z},{x-1,y,z},{x,y+1,z},{x,y-1,z},{x,y,z+1},{x,y,z-1}};for(int j=0;j<6;j++)nb[6*i+j]=((q[j][0]+l)%l*l+(q[j][1]+l)%l)*l+(q[j][2]+l)%l;}}}
static inline I SS(I*x,int i){int*n=nb+6*i;return x[n[0]]+x[n[1]]+x[n[2]]+x[n[3]]+x[n[4]]+x[n[5]];}
static LL R3,ID; static double r0,r1; static LL cnt[3];
static void step(int q){ID=0;for(int i=0;i<V;i++){I S=SS(a,i);I z=r3(S)-b[i];ID+=(LL)(3*(z+b[i])-S)*(z-b[i]);cnt[3*(z+b[i])-S+1]++;if(q){z=((z+q/2)%q+q)%q-q/2;}c[i]=z;}I*t=b;b=a;a=c;c=t;}
static LL E3(){LL e=0;for(int i=0;i<V;i++)e+=3LL*a[i]*a[i]+3LL*b[i]*b[i]-(LL)a[i]*SS(b,i);return e;}
static double k[3],w;static double ph(int i){return D==1?k[0]*i:k[0]*(i/L/L)+k[1]*(i/L%L)+k[2]*(i%L);}
static void amp(double t,double*re,double*im){double xr=0,xi=0,yr=0,yi=0;for(int i=0;i<V;i++){double p=ph(i),C=cos(p),Q=-sin(p);xr+=a[i]*C;xi+=a[i]*Q;yr+=b[i]*C;yi+=b[i]*Q;}
 xr*=2./V;xi*=2./V;yr*=2./V;yi*=2./V; // right mover a: x=Re a e^{i(p-wt)}, y = a e^{iw}
 double nr=yr-(xr*cos(w)+xi*sin(w)),ni=yi-(xi*cos(w)-xr*sin(w));double zr=ni/(2*sin(w)),zi=-nr/(2*sin(w));*re=zr*cos(w*t)-zi*sin(w*t);*im=zr*sin(w*t)+zi*cos(w*t);}
static void start(double A,int dither,double f){for(int i=0;i<V;i++){double p=ph(i)+f;double X=A*cos(p),Y=A*cos(p+w);a[i]=dither?floor(X+U()):(I)rint(X);b[i]=dither?floor(Y+U()):(I)rint(Y);}}

static I *ta,*tb;static int same(){ // equal up to c + c' chi
 if(D==1){int u=a[0]-ta[0];for(int i=0;i<V;i++)if(a[i]-ta[i]!=u||b[i]-tb[i]!=u)return 0;return 1;}
 int u[2],v[2];u[0]=a[0]-ta[0];u[1]=a[1]-ta[1];v[0]=b[0]-tb[0];v[1]=b[1]-tb[1];if(u[0]!=v[1]||u[1]!=v[0])return 0;
 for(int i=0;i<V;i++){int p=(i%L+i/L%L+i/L/L)&1;if(a[i]-ta[i]!=u[p]||b[i]-tb[i]!=v[p])return 0;}return 1;}
int main(){int c[][4]={{4,1,2,2000},{6,1,2,2000},{8,1,2,2000},{12,1,2,1000},{16,1,2,1000},{2,3,2,2000},{4,3,1,200},{4,3,3,200}};
 for(int j=0;j<8;j++){net(c[j][0],c[j][1]);ta=malloc(4*V);tb=malloc(4*V);int per=0,hot=0,und=0,still=0,mx=0;for(int n=0;n<c[j][3];n++){
  for(int i=0;i<V;i++){a[i]=(I)(U()*(c[j][2]+1));b[i]=(I)(U()*(c[j][2]+1));}
  LL T=1;LL l=0;int st=2;memcpy(ta,a,4*V);memcpy(tb,b,4*V);
  for(LL t=0;t<1<<16;t++){step(0);l++;if(same()){st=0;break;}if(l==T){T*=2;l=0;memcpy(ta,a,4*V);memcpy(tb,b,4*V);}if(t%256==0&&E3()/3>60LL*V){st=1;break;}}
  if(st==0){per++;if(l>mx)mx=l;if(l==1)still++;}else if(st==1)hot++;else und++;}
  printf("d%d side %d start 0..%d: periodic %d (longest %d), hot %d, undecided %d\n",D,L,c[j][2],per,mx,hot,und);}
 // wrap: side 64
 net(64,3);k[0]=k[1]=k[2]=2*M_PI*3/64;w=k[0];for(int q=24;q<=40;q+=16){start(q/8.,1,.1);double r,i;amp(0,&r,&i);double r00=r,i00=i;printf("wrap q %d:",q);
  for(int t=1;t<=q*q*.4;t++){step(q);if(t%(q*q/20)==0){amp(t,&r,&i);printf(" %.2f:%.2f",t/(double)q/q,(r*r00+i*i00)/(r00*r00+i00*i00));}}printf("\n");}
}