// bit-parallel simulation of the rounded two-valued rule on a cube (-R..R-1)^3, R multiple of 32; outside values supplied by an analytic drive
#include <cstdint>
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <cstring>
#include <array>
typedef uint64_t W;
struct Sim{int N,w;std::vector<W>a,b; // a = now, b = before
 Sim(int N_):N(N_),w(N_/64),a((size_t)N_*N_*w),b(a.size()){}
 inline size_t id(int y,int z){return((size_t)z*N+y)*w;}
 int get(const std::vector<W>&v,int x,int y,int z)const{return v[((size_t)z*N+y)*w+x/64]>>(x%64)&1;}
 void flip(std::vector<W>&v,int x,int y,int z){v[((size_t)z*N+y)*w+x/64]^=W(1)<<(x%64);}
 void step(){ // interior only; border left to caller
  for(int z=1;z<N-1;z++)for(int y=1;y<N-1;y++){W*o=&b[id(y,z)];const W*c=&a[id(y,z)],*u=&a[id(y+1,z)],*d=&a[id(y-1,z)],*f=&a[id(y,z+1)],*g=&a[id(y,z-1)];
   for(int i=0;i<w;i++){W l=c[i]<<1|(i?c[i-1]>>63:0),r=c[i]>>1|(i<w-1?c[i+1]<<63:0);
    W s1=l^r^u[i],c1=(l&r)|(u[i]&(l^r)),s2=d[i]^f[i]^g[i],c2=(d[i]&f[i])|(g[i]&(d[i]^f[i]));
    W n0=s1^s2,k=s1&s2,n1=c1^c2^k,n2=(c1&c2)|(k&(c1^c2)); // n = n0+2n1+4n2
    o[i]^=(n1&~n2)|(n2&~n1&~n0);}}
  a.swap(b);}
};
