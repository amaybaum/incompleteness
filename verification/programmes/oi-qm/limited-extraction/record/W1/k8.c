// K4: grid n x n, one displacement component, spring 1/4. units: 8*place. own heat h in units 1/128 of energy: (8y-C)^2+h exact
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define N 121
typedef long long L;L y[N*N],z[N*N],h[N*N],qy[N*N],qz[N*N],qh[N*N];int n=N;
static L isq(L v){L r=(L)sqrtl((long double)v);while(r*r>v)r--;while((r+1)*(r+1)<=v)r++;return r;}
static L fl(L a,L b){return a>=0?a/b:-((-a+b-1)/b);}
extern int rows;static L C(L*Z,int i,int j){int p=i*n+j;L s=0;if(i&&!rows)s+=Z[p-n]-Z[p];if(i<n-1&&!rows)s+=Z[p+n]-Z[p];if(j)s+=Z[p-1]-Z[p];if(j<n-1)s+=Z[p+1]-Z[p];return 8*Z[p]+s;} // 8c = 8z+4F, F=s/4
extern int rows;void refl(){for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i*n+j;L c=C(z,i,j),d=8*y[p]-c,E=d*d+h[p],r=isq(E);L hi=fl(c+r,8),lo=-fl(-(c-r),8);L q=lo+hi-y[p];d=8*q-c;h[p]=E-d*d;y[p]=q;}}
void sw(){for(int p=0;p<n*n;p++){L t=y[p];y[p]=z[p];z[p]=t;}}
L EE(){L e=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i*n+j;e+=64*(z[p]-y[p])*(z[p]-y[p])+h[p];if(i<n-1&&!rows)e+=16*(z[p+n]-z[p])*(y[p+n]-y[p]);if(j<n-1)e+=16*(z[p+1]-z[p])*(y[p+1]-y[p]);}return e;}
L PP(){L s=0;for(int p=0;p<n*n;p++)s+=z[p]-y[p];return s;}
int rows=0;
int main(){ for(int q=0;q<3;q++)for(int T=60;T<=100;T+=40){n=N;L h0=q==1?2000:0;rows=q==2;int c=n/2;L A=100000;for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i*n+j;y[p]=0;h[p]=h0;double r2=(i-c)*(i-c)+(j-c)*(j-c);z[p]=llrint(A*exp(-r2/50.));}
  L E=EE(),P=PP();for(int t=0;t<T;t++){refl();sw();}double ra=0,rd=0,ma=0,md=0;for(int k=0;k<n/2;k++){double r=k;if(r>25){double w=fabs((double)(z[c*n+c+k]-y[c*n+c+k]));if(w>ma){ma=w;ra=r;}}r=k*sqrt(2);if(r>25){double w=fabs((double)(z[(c+k)*n+c+k]-y[(c+k)*n+c+k]));if(w>md){md=w;rd=r;}}}
  double H=0;for(int p=0;p<n*n;p++)H+=h[p]-h0;printf("own heat, broad kick, %s start heat %lld steps %d: energy same %d, front axis %.0f (height %.0f) diagonal %.1f (height %.0f); momentum %lld -> %lld ; energy turned to heat %.2e of all\n",rows?"CONTROL rows only,":"",h0,T,EE()==E,ra,ma,rd,md,P,PP(),H/E);}}
