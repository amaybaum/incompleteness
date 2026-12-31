// item 4: how long does the renewing row S,P,A,E (known, #2142) work in a quiet box of half side H inside a uniformly random sea; and beside a random half space at distance d
#include <bits/stdc++.h>
using namespace std; int L; vector<unsigned char> P,C,N; inline int I(int x,int y,int z){return ((x+L)%L)*L*L+((y+L)%L)*L+(z+L)%L;}
void st(){for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){int s=C[I(x-1,y,z)]+C[I(x+1,y,z)]+C[I(x,y-1,z)]+C[I(x,y+1,z)]+C[I(x,y,z-1)]+C[I(x,y,z+1)];N[I(x,y,z)]=P[I(x,y,z)]^((s+1)/3&1);}swap(P,C);swap(C,N);}
int main(){mt19937 g(4);
 for(int mode=0;mode<2;mode++)for(int H:mode?vector<int>{3,4}:vector<int>{4,7,10,13}){L=mode?24:2*H+16;P.assign(L*L*L,0);C=P;N=P;int lo=1e9,sum=0,n=mode?6:10;
  for(int tr=0;tr<n;tr++){int a=g()&1,b=g()&1;int o=L/2;
   // mode 0: known empty box |x-o|<=H around the row centre, random outside. mode 1: slab: random for x-o in [-12,-H], quiet else, x not periodic for the sea because the quiet side faces it on both ends
   for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){bool sea=mode?(y-o>=-11&&y-o<=-H):(abs(x-o)>H||abs(y-o)>H||abs(z-o)>H);P[I(x,y,z)]=sea?g()&1:0;C[I(x,y,z)]=sea?g()&1:0;}
   int x0=o-1;P[I(x0,o,o)]=b;C[I(x0,o,o)]=a;for(int k:{2,3})P[I(x0+k,o,o)]=C[I(x0+k,o,o)]=1;
   int T=0;int lim=mode?1200:200; for(;T<lim;){int t2;for(t2=0;t2<6;t2++){st();}T+=6;bool ok=P[I(x0,o,o)]==b&&C[I(x0,o,o)]==a&&!P[I(x0+1,o,o)]&&!C[I(x0+1,o,o)];for(int k:{2,3})ok&=P[I(x0+k,o,o)]&&C[I(x0+k,o,o)];if(!ok)break;}
   lo=min(lo,T);sum+=T;}
  printf("%s %d: first failed return at tick: least %d, mean %.1f of %d runs%s\n",mode?"beside a random slab, distance":"quiet box in random sea, half side",H,lo,(double)sum/n,n,mode?" (1200 = never failed in the run)":"");}}
