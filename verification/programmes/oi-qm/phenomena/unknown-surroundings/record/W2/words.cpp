// Half-world of the two columns A,B on stripes = one line: u(t+2,z) = u(t,z) xor [u(t+1,z-1)+u(t+1,z+1) > u(t+1,z)].
// Source E: slice 0 {0}, slice 1 {0,1}.  Up signals start at -(5+Q j) , down signals at 4+Q j (+shift).  All words of N bits on each side.
// Test: at the end the core |z-p|<=2 is a core of E exactly for p = #down - #up (and for no other |p|<=N+2).
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
#include <set>
using namespace std;typedef uint64_t u;
int main(int c,char**v){int N=atoi(v[1]),Q=atoi(v[2]),sh=atoi(v[3]),ctl=c>4?atoi(v[4]):0; int T=5+Q*N+3*N+sh+60; int L=2*T+80,cz=L/2;
 set<int> ref; {vector<int>o(L),n(L),m(L);o[cz]=1;n[cz]=n[cz+1]=1;for(int t=0;t<96;t++){for(int z=1;z<L-1;z++)m[z]=o[z]^((n[z-1]+n[z+1])>n[z]);o=n;n=m;if(t>80&&t<=86){int k=0;for(int z=-2;z<=2;z++)k=k*4+o[cz+z]*2+n[cz+z];ref.insert(k);}}}
 long bad=0,tot=0;vector<u>o(L),n(L);u lo[6]={0xaaaaaaaaaaaaaaaaull,0xccccccccccccccccull,0xf0f0f0f0f0f0f0f0ull,0xff00ff00ff00ff00ull,0xffff0000ffff0000ull,0xffffffff00000000ull};
 for(u hi=0;hi<((u)1<<(2*N-6));hi++){fill(o.begin(),o.end(),0);fill(n.begin(),n.end(),0);o[cz]=~(u)0;n[cz]=n[cz+1]=~(u)0;
  auto b=[&](int i){return i<6?lo[i]:((hi>>(i-6))&1?~(u)0:0);};
  for(int j=0;j<N;j++){int z=5+Q*j+(ctl==1);o[cz-z]^=b(j);n[cz-z+1]^=b(j);z=4+Q*j+sh;o[cz+z]^=b(N+j);n[cz+z-1]^=b(N+j);}
  for(int t=0;t<T;t++){for(int z=1;z<L-1;z++)o[z]^=(n[z-1]&n[z+1])|((n[z-1]^n[z+1])&~n[z]);swap(o,n);}
  // (l&r)|((l^r)&~m): l+r>m
  for(int k=0;k<64;k++){int p=0;for(int j=0;j<N;j++)p+=(int)(b(N+j)>>k&1)-(int)(b(j)>>k&1);int hits=0,ok=0;
    for(int q=-N-2;q<=N+2;q++){int key=0;for(int z=-2;z<=2;z++)key=key*4+(o[cz+q+z]>>k&1)*2+(n[cz+q+z]>>k&1);if(ref.count(key)){hits++;ok|=q==p;}}
    tot++;if(!(ok&&hits==1))bad++;}}
 printf("N %d Q %d shift %d control %d: words %ld wrong %ld (core patterns %zu)\n",N,Q,sh,ctl,tot,bad,ref.size());}
