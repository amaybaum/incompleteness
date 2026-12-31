// Exhaustive test in closed native systems (a box of the q=2 rounded rule in vacuum stays in the box: every outside cell has <=1 neighbour inside).
// graph: line n or cube 2x2x2.  rule 0: rounded (toggle iff 2,3,4 neighbours are 1); rule 1: parity (additive, same graph, comparison).
// apparatus knowledge: every apparatus cell has pattern: 2 = both slots known, 1 = one slot known, 0 = none.   mode H: one slot each; mode Q: all known;
// mode m: every set of m known slots.  Question: COMPLETE state (both slots) of the source cell.  Broadcast: a set Q of cells and its complement both determine it at the same tick.
#include <bits/stdc++.h>
using namespace std; typedef unsigned u;
int n; vector<u> nb; int rule;
u stepv(u p,u c){u r=p; for(int i=0;i<n;i++){int k=__builtin_popcount(c&nb[i]); if(rule? (k&1):(k>=2&&k<=4)) r^=1u<<i;} return r;}
int main(int a,char**v){ // shape n rule source mode Tmax   shape: L or C
  bool cube=v[1][0]=='C'; n=cube?8:atoi(v[2]); rule=atoi(v[3]); int src=atoi(v[4]); string mode=v[5]; int T=atoi(v[6]);
  nb.assign(n,0); for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(cube? __builtin_popcount(i^j)==1 : abs(i-j)==1) nb[i]|=1u<<j;
  u N=1u<<(2*n), full=(1u<<n)-1; vector<vector<u>> S(T+1,vector<u>(N)); for(u x=0;x<N;x++) S[0][x]=x;   // x = older | newer<<n
  for(int t=1;t<=T;t++) for(u x=0;x<N;x++){u y=S[t-1][x],p=y&full,c=y>>n; S[t][x]=c|(stepv(p,c)<<n);}
  // period of the whole system
  vector<u> slots; for(int i=0;i<n;i++) if(i!=src){slots.push_back(i);slots.push_back(n+i);}
  int m=slots.size(); vector<u> known; // masks of known slots
  for(u k=0;k<(1u<<m);k++){ u M=0; for(int i=0;i<m;i++) if(k>>i&1) M|=1u<<slots[i];
    bool ok; if(mode=="H"){ok=true; for(int i=0;i<m;i+=2) ok&=((k>>i&1)+(k>>(i+1)&1))==1;} else if(mode=="Q") ok=__builtin_popcount(k)==m; else ok=__builtin_popcount(k)==atoi(mode.c_str());
    if(ok) known.push_back(M);}
  // for each law, tick and cut: the finest function of the 4 source states (bits: s&1 older, s>>1 newer) that each side determines, as a partition code.
  u SM=(1u<<src)|(1u<<(n+src)); long tested=0; vector<int> seen(N,-1); vector<char> who(N); int stamp=0;
  map<array<int,2>,long> cnt; map<array<int,2>,string> ex; 
  auto code=[&](int*r){int c=0; for(int i=0;i<4;i++) c=c*4+r[i]; return c;};
  for(u K:known){ u U=(N-1)&~K&~SM;
    for(u kv=K;;kv=(kv-1)&K){ vector<u> st; for(u y=U;;y=(y-1)&U){for(int s=0;s<4;s++) st.push_back(kv|y|((s&1)<<src)|(((s>>1)&1)<<(n+src))); if(!y)break;}
      tested++; set<array<int,2>> here;
      for(int t=1;t<=T;t++) for(u Q=1;Q<(1u<<(n-1));Q++){ int cd[2]; bool dead=false;
        for(int side=0;side<2&&!dead;side++){u q=side?(full&~Q):Q; u mk=q|(q<<n); stamp++; int r[4]={0,1,2,3}; int blocks=4;
          for(size_t i=0;i<st.size()&&blocks>1;i++){u z=S[t][st[i]]&mk; int s=i&3; if(seen[z]!=stamp){seen[z]=stamp;who[z]=s;} else {int A=r[(int)who[z]],B=r[s]; if(A!=B){if(A>B)swap(A,B); for(int j=0;j<4;j++) if(r[j]==B) r[j]=A; blocks--;}}}
          cd[side]=code(r); if(blocks==1) dead=true;}
        if(dead) continue; array<int,2> key={min(cd[0],cd[1]),max(cd[0],cd[1])}; here.insert(key);
        if(!ex.count(key)){char b[200];sprintf(b,"known %x values %x tick %d cut %x",K,kv,t,Q);ex[key]=b;}}
      for(auto&k:here) cnt[k]++;
      if(!kv)break;}}
  auto nm=[&](int c){string o; int r[4]; for(int i=3;i>=0;i--){r[i]=c%4;c/=4;} if(r[0]==0&&r[1]==1&&r[2]==2&&r[3]==3) return string("ALL"); string p; for(int i=0;i<4;i++) p+=char('0'+r[i]); if(p=="0101") return string("older"); if(p=="0022") return string("newer"); if(p=="0110") return string("parity"); return "f"+p;};
  printf("%s n=%d rule=%s src=%d mode=%s T=%d laws %ld:",v[1],n,rule?"parity":"rounded",src,mode.c_str(),T,tested); long diff=0,all=0,same=0;
  for(auto&k:cnt){ bool A=k.first[0]==27||k.first[1]==27; if(k.first[0]==27&&k.first[1]==27) all+=k.second; else if(k.first[0]!=k.first[1]) diff+=k.second; else same+=k.second; if(a>7) printf("\n   %s | %s : %ld laws, first %s",nm(k.first[0]).c_str(),nm(k.first[1]).c_str(),k.second,ex[k.first].c_str());}
  printf(" both ALL %ld, two different functions %ld, same function %ld (law x kind)\n",all,diff,same);
}
