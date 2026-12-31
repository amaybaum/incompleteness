// q=2 second-order rule x' = p xor [n in T], T a bit mask over 0..6.  modes: mem, freq
#include <bits/stdc++.h>
using namespace std; typedef unsigned char u8;
int L; vector<u8> X,P,Y; 
static void step(int T){ int L2=L*L; u8 tab[8]; for(int i=0;i<8;i++)tab[i]=(T>>i)&1;
 #pragma GCC ivdep
 for(int x=0;x<L;x++){int xp=(x+1)%L,xm=(x+L-1)%L; for(int y=0;y<L;y++){int yp=(y+1)%L,ym=(y+L-1)%L;
  u8*o=&Y[x*L2+y*L],*a=&X[xp*L2+y*L],*b=&X[xm*L2+y*L],*c=&X[x*L2+yp*L],*d=&X[x*L2+ym*L],*m=&X[x*L2+y*L],*p=&P[x*L2+y*L];
  u8 n[512]; for(int z=0;z<L;z++)n[z]=a[z]+b[z]+c[z]+d[z]; for(int z=1;z<L;z++)n[z]+=m[z-1]; n[0]+=m[L-1]; for(int z=0;z+1<L;z++)n[z]+=m[z+1]; n[L-1]+=m[0];
  for(int z=0;z<L;z++){o[z]=p[z]^((T>>n[z])&1);} }}
 swap(P,X); swap(X,Y);} 
int main(int c,char**v){ L=atoi(v[1]); int T=atoi(v[2]); double r=atof(v[3]); int N=atoi(v[4]); mt19937_64 g(atoi(v[5])); int n=L*L*L; X.assign(n,0);P=Y=X; uniform_real_distribution<double>U;
 int R=atoi(v[6]); auto in=[&](int i){int a=i/(L*L),b=(i/L)%L,e=i%L; return a>=L/2-R/2&&a<L/2-R/2+R&&b>=L/2-R/2&&b<L/2-R/2+R&&e>=L/2-R/2&&e<L/2-R/2+R;}; for(int i=0;i<n;i++){X[i]=in(i)^(U(g)<r); P[i]=in(i)^(U(g)<r);}
 auto rep=[&](int t){ double m=0,e=0; int L2=L*L; double cube=0,iso=0; for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){ int i=x*L2+y*L+z; m+=X[i]+P[i]; int k=X[((x+1)%L)*L2+y*L+z]+X[((x+L-1)%L)*L2+y*L+z]+X[x*L2+((y+1)%L)*L+z]+X[x*L2+((y+L-1)%L)*L+z]+X[x*L2+y*L+(z+1)%L]+X[x*L2+y*L+(z+L-1)%L]; e+= P[i]?2*k-6:6-2*k; }
  {double s=0;int k=0;for(int i=0;i<n;i++)if(in(i)){s+=X[i]+P[i];k+=2;} printf("%d:%.2f ",t,s/k);} };
 int nx=1; for(int t=0;t<=N;t++){ if(t==0||t==nx||t==N){rep(t); if(t)nx*=2;} step(T);} }
