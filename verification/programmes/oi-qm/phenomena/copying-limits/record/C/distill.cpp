// (H) everywhere at the start: one known slot per cell, the other uniform.  Closed native systems as in native2.cpp (exterior quiet).
// How well can a region be known later?  Smallest entropy (bits) of a region of m cells over all laws, ticks and regions.  Additive rule: never below m.
#include <bits/stdc++.h>
using namespace std; typedef unsigned u;
int main(int a,char**v){ bool cube=v[1][0]=='C'; int n=cube?8:atoi(v[2]), rule=atoi(v[3]), T=atoi(v[4]), mm=atoi(v[5]); long cap=a>6?atol(v[6]):1L<<40;
  vector<u> nb(n,0); for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(cube? __builtin_popcount(i^j)==1 : abs(i-j)==1) nb[i]|=1u<<j;
  u F=(1u<<n)-1; vector<u> tog(1u<<n); for(u c=0;c<=F;c++) for(int i=0;i<n;i++){int k=__builtin_popcount(c&nb[i]); if(rule?(k&1):(k>=2&&k<=4)) tog[c]|=1u<<i;}
  vector<u> reg; for(u q=1;q<=F;q++) if(__builtin_popcount(q)<=mm) reg.push_back(q);
  vector<double> best(mm+1,1e9); vector<string> ex(mm+1); long full=0,laws=0; vector<int> cnt(1u<<(2*n)); mt19937 rng(5);
  long total=1L<<(2*n); bool samp=total>cap; long R=samp?cap:total;
  for(long l=0;l<R;l++){ u L=samp? rng()&(total-1):l, which=L&F, val=L>>n; laws++; bool f=false; // which bit 1: newer slot known
    vector<pair<u,u>> st(1u<<n); for(u z=0;z<=F;z++) st[z]={ (which&z)|(~which&val&F), (~which&z&F)|(which&val)};
    for(int t=1;t<=T;t++){ for(auto&x:st){u nx=x.first^tog[x.second]; x={x.second,nx};}
      u o1=0,o2=0,a1=F,a2=F; for(auto&x:st){o1|=x.first;o2|=x.second;a1&=x.first;a2&=x.second;} u k1=~(o1^a1)&F,k2=~(o2^a2)&F; if(k1&k2) f=true;
      for(u q:reg){int m=__builtin_popcount(q); if(best[m]<=0) continue; vector<u> keys; keys.reserve(st.size()); double h=0; for(auto&x:st){u z=(x.first&q)|((x.second&q)<<n); if(!cnt[z]++) keys.push_back(z);} 
        for(u z:keys){double p=cnt[z]/(double)st.size(); h-=p*log2(p); cnt[z]=0;} if(h<best[m]-1e-9){best[m]=h; char b[160]; sprintf(b,"newer-known %x values %x tick %d region %x",which,val,t,q);ex[m]=b;}}}
    if(f) full++; }
  printf("%s n=%d %s T=%d laws %ld%s: laws with a cell completely known at some tick: %ld;",v[1],n,rule?"parity":"rounded",T,laws,samp?" (sampled)":"",full); for(int m=1;m<=mm;m++) printf(" m=%d min H %.4f (%s);",m,best[m],ex[m].c_str()); puts(""); }
