// q=2, quiet surroundings: a box is closed (nothing leaves, outside stays 0). One half-world of the box: one bit per cell; the two sublattices are updated in turn.
// (a) reset inside the box: one slot unknown, all others known: is there a known preparation and a tick at which that same cell is known (same for both), how long at best?
// (b) usable relations: box wholly unknown except for ONE linear relation (parity of >=2 slots). Usable iff some cell at some tick equals that parity (or its complement).
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
#include <algorithm>
using namespace std;
int main(int c,char**v){int X=atoi(v[1]),Y=atoi(v[2]),Z=atoi(v[3]),T=atoi(v[4]);int n=X*Y*Z;long N=1L<<n;
 vector<int> nb(n),par(n);auto id=[&](int x,int y,int z){return x*Y*Z+y*Z+z;};
 for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int i=id(x,y,z);par[i]=(x+y+z)&1;int m=0;
  if(x)m|=1<<id(x-1,y,z);if(x<X-1)m|=1<<id(x+1,y,z);if(y)m|=1<<id(x,y-1,z);if(y<Y-1)m|=1<<id(x,y+1,z);if(z)m|=1<<id(x,y,z-1);if(z<Z-1)m|=1<<id(x,y,z+1);nb[i]=m;}
 for(int w=0;w<2;w++){vector<int> s(N);for(long i=0;i<N;i++)s[i]=i;
  int bestlen=0,bc=-1;long bs=-1; vector<vector<int>> run(n);long nres=0; if(n<=18)for(int i=0;i<n;i++)run[i].assign(N/2,0);
  vector<char> can(n,0); int lin=0;
  for(int t=1;t<=T;t++){
   for(long i=0;i<N;i++){int a=s[i],o=a;for(int k=0;k<n;k++)if(par[k]==((t+w)&1)){int m=__builtin_popcount(a&nb[k]);if(m>=2&&m<=4)o^=1<<k;}s[i]=o;}
   for(int k=0;k<n;k++){long j=0;for(long i=0;i<N;i++)if(!(i>>k&1)){int same=!(((s[i]^s[i|1L<<k])>>k)&1); int&r=run[k][j++]; if(same){r++;if(!can[k])can[k]=1;if(r>bestlen){bestlen=r;bc=k;bs=i;}}else r=0;}}
   if(n<=13)for(int k=0;k<n;k++){vector<int> f(N);for(long i=0;i<N;i++)f[i]=1-2*((s[i]>>k)&1);for(int b=0;b<n;b++)for(long i=0;i<N;i++)if(!(i>>b&1)){int p=f[i],q=f[i|1L<<b];f[i]=p+q;f[i|1L<<b]=p-q;}
     for(long i=0;i<N;i++)if(labs(f[i])==N&&__builtin_popcountl(i)>=2)lin++;}
  }
  int cc=0;for(char x:can)cc+=x;
  printf("box %dx%dx%d half-world %d, %d ticks: cells that can be made known at some tick by the right known others %d/%d; longest stretch %d ticks (cell %d); parities of >=2 slots that became a raw value: %s%d\n",X,Y,Z,w,T,cc,n,bestlen,bc,n<=13?"":"not tested ",lin);}
}
