// K4: grid n x n, one displacement component, spring 1/4. units: 8*place. own heat h in units 1/128 of energy: (8y-C)^2+h exact
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define N 121
typedef long long L;L y[N*N],z[N*N],h[N*N],qy[N*N],qz[N*N],qh[N*N];int n=N;
static L isq(L v){L r=(L)sqrtl((long double)v);while(r*r>v)r--;while((r+1)*(r+1)<=v)r++;return r;}
static L fl(L a,L b){return a>=0?a/b:-((-a+b-1)/b);}
static L C(L*Z,int i,int j){int p=i*n+j;L s=0;if(i)s+=Z[p-n]-Z[p];if(i<n-1)s+=Z[p+n]-Z[p];if(j)s+=Z[p-1]-Z[p];if(j<n-1)s+=Z[p+1]-Z[p];return 8*Z[p]+s;} // 8c = 8z+4F, F=s/4
void refl(){for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i*n+j;L c=C(z,i,j),d=8*y[p]-c,E=d*d+h[p],r=isq(E);L hi=fl(c+r,8),lo=-fl(-(c-r),8);L q=lo+hi-y[p];d=8*q-c;h[p]=E-d*d;y[p]=q;}}
void sw(){for(int p=0;p<n*n;p++){L t=y[p];y[p]=z[p];z[p]=t;}}
L EE(){L e=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i*n+j;e+=64*(z[p]-y[p])*(z[p]-y[p])+h[p];if(i<n-1)e+=16*(z[p+n]-z[p])*(y[p+n]-y[p]);if(j<n-1)e+=16*(z[p+1]-z[p])*(y[p+1]-y[p]);}return e;}
L PP(){L s=0;for(int p=0;p<n*n;p++)s+=z[p]-y[p];return s;}
int main(){
 for(int q=0;q<4;q++){L A=(L[]){10,1000,100000,1000}[q];n=q==3?7:N;int T=q==3?20000:100;memset(y,0,sizeof y);memset(z,0,sizeof z);memset(h,0,sizeof h);int c=n/2;z[c*n+c]=A;memcpy(qy,y,sizeof y);memcpy(qz,z,sizeof z);memcpy(qh,h,sizeof h);L E=EE(),P=PP();int bad=0,neg=0;double sH1=0;
  for(int t=0;t<T;t++){refl();sw();if(t%50==0||t==T-1){bad+=EE()!=E;for(int p=0;p<n*n;p++)neg+=h[p]<0;}if(t==T/10){for(int p=0;p<n*n;p++)sH1+=h[p];}}
  double H=0;for(int p=0;p<n*n;p++)H+=h[p];L P1=PP();
  // roundness: radius of largest |w| along axis and diagonal
  double ra=0,rd=0,ma=0,md=0;L nz=0;for(int p=0;p<n*n;p++)nz+=z[p]!=y[p];for(int k=5;k<n/2;k++){double w=fabs((double)(z[c*n+c+k]-y[c*n+c+k]));if(w>ma){ma=w;ra=k;}w=fabs((double)(z[(c+k)*n+c+k]-y[(c+k)*n+c+k]));if(w>md){md=w;rd=k*sqrt(2);}}
  for(int t=0;t<T;t++){sw();refl();}int back=memcmp(y,qy,sizeof y)||memcmp(z,qz,sizeof z)||memcmp(h,qh,sizeof h);
  printf("own heat: size %d kick %lld steps %d: energy errors %d, negative heat %d, run back wrong %d, heat share %.4f (at T/10 %.4f), momentum %lld -> %lld, moving cells %lld, front radius axis %.0f diagonal %.1f\n",n,A,T,bad,neg,back,H/E,sH1/E,P,P1,nz,ra,rd);}
 // passive ledger: nearest rounding per bond, one ledger per bond summed; n=7
 for(int q=0;q<3;q++){n=7;L A=(L[]){10,100,1000}[q];memset(y,0,sizeof y);memset(z,0,sizeof z);z[3*n+3]=A;memset(h,0,sizeof h);L E=EE();L first=-1,P=PP();L led=0,mn=0;for(int t=0;t<100000;t++){static L f[N*N];memset(f,0,sizeof(L)*n*n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int d=0;d<2;d++){if(d?j==n-1:i==n-1)continue;int p=i*n+j,r=p+(d?1:n);L s=z[r]-z[p];L g=s>=0?(s+2)/4:-((-s+2)/4);if(s%4==2||s%4==-2)g=(s-2*(s>0?1:-1))/4+(((s/2)%4==1||(s/2)%4==-3)?0:(s>0?1:-1));f[p]+=g;f[r]-=g;}
   for(int p=0;p<n*n;p++){L w=2*z[p]-y[p]+f[p];y[p]=z[p];z[p]=w;}led=E-EE();if(led<mn)mn=led;if(led<0&&first<0)first=t;}
  printf("ledger: size 7 kick %lld: total ledger after 100000 steps %.3f of the kick energy, lowest %.3f, first below 0 at step %lld, momentum %lld -> %lld\n",A,(double)led/E,(double)mn/E,first,P,PP());}
}
