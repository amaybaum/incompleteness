#include "sim.h"
#include <algorithm>
#include <map>
#include <string>
// periodic supply: families of line pulses s*(x+y) = t-u0 (mod P) on planes z = c0 (mod m)
struct Fam{int c0,m,s,u0;};
inline int md(int a,int m){a%=m;return a<0?a+m:a;}
struct Bench{int N,H,P,w;std::vector<Fam>F;std::vector<std::vector<W>>D;bool exact;std::vector<W>M; // D[t] pure supply
 int occ(int x,int y,int z,int t){for(auto&f:F)if(md(z-f.c0,f.m)==0&&md(t-f.u0-f.s*(x+y),P)==0)return 1;return 0;}
 Bench(int N_,int P_,std::vector<Fam>f):N(N_),H(N_/2),P(P_),w(N_/64),F(f),D(P_){
  for(int t=0;t<P;t++){D[t].assign((size_t)N*N*w,0);for(int z=0;z<N;z++)for(auto&q:F)if(md(z-H-q.c0,q.m)==0)for(int y=0;y<N;y++)for(int x=md(q.s*(t-q.u0)-(y-H)+H,P);x<N;x+=P)D[t][((size_t)z*N+y)*w+x/64]|=W(1)<<(x%64);}
  exact=true;Sim s(N);s.a=D[0];s.b=D[P-1];for(int t=1;t<=P;t++){step(s,t);if(s.a!=D[t%P])exact=false;}}
 void step(Sim&s,int t){s.step();const auto&d=D[md(t,P)];int n=N;for(int q=0;q<n;q++){memcpy(&s.a[s.id(q,0)],&d[s.id(q,0)],8*w);memcpy(&s.a[s.id(q,n-1)],&d[s.id(q,n-1)],8*w);memcpy(&s.a[s.id(0,q)],&d[s.id(0,q)],8*w);memcpy(&s.a[s.id(n-1,q)],&d[s.id(n-1,q)],8*w);}
  for(int z=0;z<n;z++)for(int y=0;y<n;y++){size_t i=s.id(y,z);s.a[i]^=(s.a[i]^d[i])&1;W h=W(1)<<63;s.a[i+w-1]^=(s.a[i+w-1]^d[i+w-1])&h;}}
 Sim start(){Sim s(N);s.a=D[0];s.b=D[P-1];return s;}
 // cells inside |.|<=r that differ from the supply at time t (k=0 now, 1 before)
 std::string sig(const Sim&s,int t,int r){std::string o;for(int k=0;k<2;k++){const auto&v=k?s.b:s.a;const auto&d=D[md(t-k,P)];for(int z=H-r;z<=H+r;z++)for(int y=H-r;y<=H+r;y++)for(int x=H-r;x<=H+r;x++){size_t i=((size_t)z*N+y)*w+x/64;if((v[i]^d[i])>>(x%64)&1){char b[40];sprintf(b,"%d,%d,%d%c ",x-H,y-H,z-H,k?'b':'n');o+=b;}}}return o;}
};
inline uint64_t rnd(){static uint64_t s=88172645463325252ull;s^=s<<13;s^=s>>7;s^=s<<17;return s;}
