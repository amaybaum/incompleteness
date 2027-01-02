// X2: independent check of A row 6. One staggered world at a time, ONE bit per cell (a cell of a world lives only on every second tick),
// half steps updated in place, neighbour lists, no padding. All 2^k states of the b^3 block; fixed apparatus in an N^3 box, exact zeros outside.
// A part's 64-bit key is a fixed linear function of the part's own slots at tick T. Different keys => the part itself differs (no hash assumption).
// usage: row6 b N T seed threads mode   mode 0: A's own apparatus (same generator), 1: fresh apparatus
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <thread>
using namespace std; typedef uint64_t u; typedef u W __attribute__((vector_size(32)));
int main(int c,char**v){int b=atoi(v[1]),N=atoi(v[2]),T=atoi(v[3]),seed=atoi(v[4]),th=atoi(v[5]),mode=atoi(v[6]);
 int o=(N-b)/2,n=N*N*N; auto id=[&](int x,int y,int z){return z+N*(y+N*x);}; vector<char> P(n),C(n); int ones=0;
 if(mode==0){mt19937_64 R(seed);for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++){P[id(x,y,z)]=R()&1;C[id(x,y,z)]=R()&1;}}
 else {ranlux24 R(seed);for(int i=0;i<n;i++){P[i]=R()>>7&1;C[i]=R()>>9&1;}}
 auto in=[&](int x,int y,int z){auto f=[&](int a){return a>=o&&a<o+b;};return f(x)&&f(y)&&f(z);};
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++)if(!in(x,y,z))ones+=P[id(x,y,z)]+C[id(x,y,z)];
 printf("block %d^3, box %d^3, tick %d, apparatus slots equal to one: %d of %d\n",b,N,T,ones,2*(n-b*b*b));
 bool all=true;
 for(int w=0;w<2;w++){ // world w: cell of parity p holds its slot of tick 0 if p==w, of tick -1 otherwise
  vector<vector<int>> nb(n); vector<int> cl[2],blk; vector<char> s0(n); vector<int> par(n),xs(n);
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){int i=id(x,y,z),p=(x+y+z)&1;par[i]=p;xs[i]=x;cl[p].push_back(i);s0[i]=p==w?C[i]:P[i];if(in(x,y,z))blk.push_back(i);
   if(x)nb[i].push_back(id(x-1,y,z));if(x<N-1)nb[i].push_back(id(x+1,y,z));if(y)nb[i].push_back(id(x,y-1,z));if(y<N-1)nb[i].push_back(id(x,y+1,z));if(z)nb[i].push_back(id(x,y,z-1));if(z<N-1)nb[i].push_back(id(x,y,z+1));}
  int k=blk.size(); u tot=1ull<<k; mt19937 H(991+w); vector<int> hs[2][64]; int sz[2]={0,0};
  for(int s=0;s<2;s++)for(int i=0;i<n;i++)if(s?xs[i]>=o+b:xs[i]<o){sz[s]++;for(int j=0;j<64;j++)if(H()>>13&1)hs[s][j].push_back(i);}
  vector<u> K[2]; K[0].resize(tot);K[1].resize(tot);
  auto job=[&](int t0){ vector<W> A(n); const W O={~0ull,~0ull,~0ull,~0ull},Z={0,0,0,0};
   for(u bl=t0;bl<tot>>8;bl+=th){ for(int i=0;i<n;i++)A[i]=s0[i]?O:Z;
    for(int j=0;j<k;j++){ W x; if(j<8){for(int l=0;l<4;l++){u r=0;for(int q=0;q<64;q++)r|=(u)((l*64+q)>>j&1)<<q;x[l]=r;}} else x=(bl>>(j-8)&1)?O:Z; A[blk[j]]=x;}
    for(int t=0;t<T;t++) for(int i:cl[(w+t+1)&1]){ // the slots of tick t are on parity w+t; tick t+1 is written over tick t-1
      W a=Z,bb=Z,d=Z; for(int m:nb[i]){W q=A[m],r=a&q;a^=q;W e=bb&r;bb^=r;d|=e;} // count = a+2b+4d, at most 6
      A[i]^=(bb&~d)|(d&~a&~bb);}
    for(int s=0;s<2;s++){ W y[64]; for(int j=0;j<64;j++){W q=Z;for(int i:hs[s][j])q^=A[i];y[j]=q;}
      for(int l=0;l<4;l++){u key[64]={0}; for(int j=0;j<64;j++){u r=y[j][l]; key[j]=r;}
        for(int sh=32;sh;sh>>=1){u m=0;for(int q=0;q<64;q++)if(!(q&sh))m|=1ull<<q; for(int q=0;q<64;q++)if(!(q&sh)){u t=((key[q]>>sh)^key[q+sh])&m;key[q]^=t<<sh;key[q+sh]^=t;}}
        for(int q=0;q<64;q++)K[s][bl*256+l*64+q]=key[q];}}}};
  vector<thread> q;for(int t=0;t<th;t++)q.emplace_back(job,t);for(auto&t:q)t.join();
  for(int s=0;s<2;s++){sort(K[s].begin(),K[s].end());u d=unique(K[s].begin(),K[s].end())-K[s].begin();all&=d==tot;printf("world %d part %s (%d slots): %llu states, %llu different keys\n",w,s?"x>=":"x< ",sz[s],(unsigned long long)tot,(unsigned long long)d);}
 }
 puts(all?"EXACT: both parts determine every state":"not separated by the keys");}
