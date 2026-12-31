// U5 R3: raw rounded rule (toggle iff 2..4 of six neighbours are 1), 64 samples per word, 3-D torus LxLxZ. Runs with and without one extra mark, same random outside.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
typedef uint64_t W; int L,Z; 
inline size_t id(int x,int y,int z){return ((size_t)((x+L)%L)*L+(y+L)%L)*Z+(z+Z)%Z;}
struct R{std::vector<W> o,n; };
static void step(R&r){ // writes new slice into o, then swaps
  const W*n=r.n.data(); W*o=r.o.data();
  #pragma omp simd
  for(int d=0;d<1;d++);
  for(int x=0;x<L;x++)for(int y=0;y<L;y++){ size_t b=id(x,y,0),e=id(x+1,y,0),w=id(x-1,y,0),u=id(x,y+1,0),v=id(x,y-1,0);
    for(int z=0;z<Z;z++){ int zp=z+1==Z?0:z+1, zm=z?z-1:Z-1;
      W a=n[e+z],c=n[w+z],d=n[u+z],f=n[v+z],g=n[b+zp],h=n[b+zm];
      W s1=a^c^d,c1=(a&c)|(d&(a^c)), s2=f^g^h,c2=(f&g)|(h&(f^g));
      W b0=s1^s2,k=s1&s2; W b1=c1^c2^k, b2=(c1&c2)|(k&(c1^c2)); // sum=b0+2b1+4b2
      W fire=(b1&~b2)|(b2&~b1&~b0); o[b+z]^=fire; } }
  std::swap(r.o,r.n);}
int main(int c,char**v){ double rho=atof(v[1]); int T=atoi(v[2]); L=atoi(v[3]); int batches=atoi(v[4]); int seed=atoi(v[5]); Z=2*T+20; if(Z%2)Z++; int R0=3,cl=4;
  std::mt19937_64 g(seed); std::uniform_real_distribution<double> U(0,1);
  std::vector<int> Ts; for(int t=T;t>=25;t/=2)Ts.push_back(t);
  std::vector<long> ret(Ts.size(),0),late(Ts.size(),0); long N=0, wrong=0; long gone=0;
  for(int b=0;b<batches;b++){ N+=64; R A,B; A.o.assign((size_t)L*L*Z,0); A.n=A.o; int m=L/2,q=Z/2; if((m+m+q)%2) q++; 
    auto bg=[&](int t,int x,int y){return ((t/2+x+y)&1)?~W(0):W(0);};
    for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<Z;z++){ A.o[id(x,y,z)]=bg(0,x,y);A.n[id(x,y,z)]=bg(1,x,y);}
    // wrong cells
    std::geometric_distribution<long> ge(rho>0?rho:0.5); size_t tot=(size_t)L*L*Z*64; if(rho>0) for(int s=0;s<2;s++){ for(size_t p=ge(g);p<tot;p+=1+ge(g)){ size_t cell=p/64; int z=cell%Z; if(abs(z-q)<=cl) continue; (s?A.n:A.o)[cell]^=W(1)<<(p%64);} }
    B=A; A.n[id(m,m,q)]=~A.n[id(m,m,q)];
    W any=0; std::vector<W> upto(Ts.size(),0),lt(Ts.size(),0);
    for(int t=2;t<=T;t++){ step(A);step(B); W d=0; if(t>=12) for(int x=m-R0;x<=m+R0;x++)for(int y=m-R0;y<=m+R0;y++)for(int z=q-R0;z<=q+R0;z++) d|=A.n[id(x,y,z)]^B.n[id(x,y,z)];
      for(size_t i=0;i<Ts.size();i++){ if(t<=Ts[i])upto[i]|=d; if(t<=Ts[i]&&t>Ts[i]-12)lt[i]|=d; } }
    for(size_t i=0;i<Ts.size();i++){ret[i]+=__builtin_popcountll(upto[i]);late[i]+=__builtin_popcountll(lt[i]);}
    for(int x=0;x<L;x++)for(int y=0;y<L;y++)wrong+=__builtin_popcountll(B.n[id(x,y,q)]^bg(T,x,y)); }
  printf("rho %g L %d samples %ld wrong at T %.4f |",rho,L,N,(double)wrong/N/L/L); for(int i=(int)Ts.size()-1;i>=0;i--)printf(" T=%d: returned %.3f, in window at the end %.3f |",Ts[i],(double)ret[i]/N,(double)late[i]/N); puts(""); }
