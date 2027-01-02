// X2: sheet-pulse apparatus for a b^3 block, all contents (engine of row6.cpp). One staggered world at a time, ONE bit per cell (a cell of a world lives only on every second tick),
// half steps updated in place, neighbour lists, no padding. All 2^k states of the b^3 block; fixed apparatus in an N^3 box, exact zeros outside.
// A part's 64-bit key is a fixed linear function of the part's own slots at tick T. Different keys => the part itself differs (no hash assumption).
// usage: sheet3 b N T seed threads npulses kind sub ; kind 0: parts y<z / y>z, 1: even / odd cells ; sub: only the first 2^sub contents (0 = all)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <thread>
using namespace std; typedef uint64_t u; typedef u W __attribute__((vector_size(32)));
int main(int c,char**v){int b=atoi(v[1]),N=atoi(v[2]),T=atoi(v[3]),seed=atoi(v[4]),th=atoi(v[5]),np=atoi(v[6]),kind=atoi(v[7]),sub=atoi(v[8]);
 int o=(N-b)/2,n=N*N*N; auto id=[&](int x,int y,int z){return z+N*(y+N*x);}; vector<char> P(n),C(n); int ones=0;
 mt19937 R(seed); int s0=3*b-1; printf("pulses:"); for(int k=0;k<np;k++){int ax=R()%3;vector<char> f(64);string q;do{q="";for(int j=-2;j<=b+1;j++){f[j+2]=R()>>9&1;if(f[j+2])q+=to_string(j)+",";}}while(q.empty());printf(" %d:{%s}",ax,q.c_str());
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){int c3[3]={x-o,y-o,z-o},l=c3[0]+c3[1]+c3[2],g=c3[ax];if(g<-2||g>b+1||!f[g+2])continue;for(int p=0;p<2;p++){if(l==s0+4*k+p)C[id(x,y,z)]=1;if(l-1==s0+4*k+p)P[id(x,y,z)]=1;}}} puts("");
 auto in=[&](int x,int y,int z){auto f=[&](int a){return a>=o&&a<o+b;};return f(x)&&f(y)&&f(z);};
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++)if(!in(x,y,z))ones+=P[id(x,y,z)]+C[id(x,y,z)];
 printf("block %d^3, box %d^3, tick %d, apparatus slots equal to one: %d of %d\n",b,N,T,ones,2*(n-b*b*b));
 bool all=true; auto part=[&](int i,int s){int z=i%N,y=i/N%N,x=i/N/N;if(in(x,y,z))return false; if(kind==0)return s?y>z:y<z; return ((x+y+z)&1)==s;};
 for(int w=0;w<2;w++){ // world w: cell of parity p holds its slot of tick 0 if p==w, of tick -1 otherwise
  vector<vector<int>> nb(n); vector<int> cl[2],blk; vector<char> s0(n); vector<int> par(n),xs(n);
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){int i=id(x,y,z),p=(x+y+z)&1;par[i]=p;xs[i]=x;cl[p].push_back(i);s0[i]=p==w?C[i]:P[i];if(in(x,y,z))blk.push_back(i);
   if(x)nb[i].push_back(id(x-1,y,z));if(x<N-1)nb[i].push_back(id(x+1,y,z));if(y)nb[i].push_back(id(x,y-1,z));if(y<N-1)nb[i].push_back(id(x,y+1,z));if(z)nb[i].push_back(id(x,y,z-1));if(z<N-1)nb[i].push_back(id(x,y,z+1));}
  int k=blk.size(); u tot=1ull<<(sub?sub:k); mt19937 H(991+w); vector<int> hs[2][64]; int sz[2]={0,0};
  for(int s=0;s<2;s++)for(int i=0;i<n;i++)if(part(i,s)){sz[s]++;for(int j=0;j<64;j++)if(H()>>13&1)hs[s][j].push_back(i);}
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
  for(int s=0;s<2;s++){sort(K[s].begin(),K[s].end());u d=unique(K[s].begin(),K[s].end())-K[s].begin();all&=d==tot;printf("world %d part %s (%d slots): %llu states, %llu different keys\n",w,s?"1":"0",sz[s],(unsigned long long)tot,(unsigned long long)d);}
 }
 puts(all?"EXACT: both parts determine every state":"not separated by the keys");}
