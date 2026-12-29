// Own check of the stated obstruction: all receiver states reachable from the 33 starts under ANY drive on both sides at every tick.
#include "tet.hpp"
int main(){init();const u C=0x9669,D=0x6ff6,M=0x1ff8;
 vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 auto Eq=[&](u a,u b,u c,u d){return (ul)a<<27|(ul)b<<18|(ul)c<<9|d;}; unordered_map<ul,char> seen;deque<ul> q;
 auto add=[&](ul k){if(seen.emplace(k,1).second)q.push_back(k);};
 for(int s=0;s<33;s++){u cl=C,cr=mir(C);if(s>0&&s<17)cl^=1u<<(s-1);if(s>=17)cr=mir(C^(1u<<(s-17)));
  u a=F(cl,D),b=F(D,M),c=F(M,mir(M)),d=F(mir(M),mir(D)),e=F(mir(D),cr);add(Eq(a^b,b^c,c^d,d^e));}
 long sf=0,fs=0,zeroSilent=0,silent=0;size_t cap=20000000;
 while(!q.empty()&&seen.size()<cap){ul k=q.front();q.pop_front();u s0=k>>27&511,s1=k>>18&511,s2=k>>9&511,s3=k&511;u b=F(E[s0],E[s1]),c=F(E[s1],E[s2]),d=F(E[s2],E[s3]);bool f=c>>4&1;
  if(!f){silent++;if(!s1||!s2)zeroSilent++;}
  set<ul> nx;for(u a:R[s0])for(u e:R[s3])nx.insert(Eq(a^b,b^c,c^d,d^e));
  bool any=false;{u S1=b^c,S2=c^d;any=F(E[S1],E[S2])>>4&1;} if(!f&&any)sf++;if(f&&!any)fs++;
  for(ul n:nx)add(n);}
 printf("states %zu finished %d silent %ld (centre blank %ld) silent->firing %ld firing->silent %ld\n",seen.size(),(int)q.empty(),silent,zeroSilent,sf,fs);}
