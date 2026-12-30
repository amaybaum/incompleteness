#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>
#include <cstdint>
using namespace std; typedef int32_t I;
static uint64_t s; static inline uint64_t rnd(){s+=0x9E3779B97F4A7C15ull;uint64_t z=s;z=(z^(z>>30))*0xBF58476D1CE4E5B9ull;z=(z^(z>>27))*0x94D049BB133111EBull;return z^(z>>31);}
static inline double U(){return (rnd()>>11)*0x1p-53;}
static inline I fl3(I m){return m>=0? m/3 : -((-m+2)/3);}
struct Run{int L,q,N;vector<I>a,b;long wraps=0;long h[3]={0,0,0};
 void init(int l,int Q){L=l;q=Q;N=L*L*L;a.assign(N,0);b.assign(N,0);wraps=0;}
 void step(){h[0]=h[1]=h[2]=0;
  for(int x=0;x<L;x++){int xp=(x+1)%L*L*L,xm=(x+L-1)%L*L*L,x0=x*L*L;
   for(int y=0;y<L;y++){int yp=(y+1)%L*L,ym=(y+L-1)%L*L,y0=y*L;
    for(int z=0;z<L;z++){int zp=z+1==L?0:z+1,zm=z?z-1:L-1;
     I S=b[xp+y0+z]+b[xm+y0+z]+b[x0+yp+z]+b[x0+ym+z]+b[x0+y0+zp]+b[x0+y0+zm];
     I r=fl3(S+1);h[(S%3+3)%3]++;int i=x0+y0+z;I v=r-a[i];
     if(q){I u=((v%q)+q)%q;if(u!=v)wraps++;v=u;}a[i]=v;}}}
  a.swap(b);}
 double var(){double M[2]={0,0},m2=0;for(int i=0;i<N;i++){double x=b[i];M[(i%L+i/L%L+i/L/L)&1]+=x;m2+=x*x;}M[0]/=N/2;M[1]/=N/2;return m2/N-(M[0]*M[0]+M[1]*M[1])/2;}
};
