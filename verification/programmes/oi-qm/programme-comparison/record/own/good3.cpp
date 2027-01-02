// Three slices between a blank wall and the drive. From given halves: full forward closure, then strongly connected parts with both outputs.
#include "tet.hpp"
int main(int ac,char**av){init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 vector<u> inv(65536,999);for(u q=0;q<512;q++)inv[E[q]]=q; mt19937 g(5);
 vector<u> starts;string w;vector<array<u,3>> in;for(int i=1;i+2<ac;i+=3)in.push_back({(u)strtoul(av[i],0,16),(u)strtoul(av[i+1],0,16),(u)strtoul(av[i+2],0,16)});
 for(auto&a:in)starts.push_back(inv[a[0]]<<18|inv[a[1]]<<9|inv[a[2]]);int ng=starts.size();for(int i=0;i<60;i++)starts.push_back(g()&((1u<<27)-1));
 for(size_t z=0;z<starts.size();z++){ unordered_map<u,int> id;vector<u> nd;vector<vector<int>> ad;auto get=[&](u k){auto it=id.emplace(k,(int)nd.size());if(it.second)nd.push_back(k);return it.first->second;};
  get(starts[z]);bool full=true;size_t edges=0;vector<char> fire;
  for(size_t i=0;i<nd.size();i++){if(nd.size()>400000||edges>12000000){full=false;break;}u k=nd[i],s0=k>>18,s1=k>>9&511,s2=k&511;u a=F(E[s0],E[s1]),b=F(E[s1],E[s2]);fire.push_back(a>>4&1);vector<int> v;for(u r:R[s2])v.push_back(get(a<<18|(a^b)<<9|(b^r)));edges+=v.size();ad.push_back(v);}
  if(!full){printf("start %zu: more than %zu states (not finished)\n",z,nd.size());if((int)z>=ng+8)break;continue;}
  int N=nd.size(),t=0,nc=0;vector<int> idx(N,-1),low(N),comp(N,-1),st;vector<char> on(N);
  for(int r=0;r<N;r++)if(idx[r]<0){vector<pair<int,size_t>> cs{{r,0}};idx[r]=low[r]=t++;st.push_back(r);on[r]=1;while(!cs.empty()){int n=cs.back().first;size_t&i=cs.back().second;if(i<ad[n].size()){int m=ad[n][i++];if(idx[m]<0){idx[m]=low[m]=t++;st.push_back(m);on[m]=1;cs.push_back({m,0});}else if(on[m])low[n]=min(low[n],idx[m]);}else{cs.pop_back();if(!cs.empty())low[cs.back().first]=min(low[cs.back().first],low[n]);if(low[n]==idx[n]){int m;do{m=st.back();st.pop_back();on[m]=0;comp[m]=nc;}while(m!=n);nc++;}}}}
  map<int,array<int,2>> c;for(int n=0;n<N;n++){bool l=false;for(int m:ad[n])l|=comp[m]==comp[n];if(l)c[comp[n]][fire[n]]++;}
  int both=0,big=0;for(auto&p:c)if(p.second[0]&&p.second[1]){both++;big=max(big,p.second[0]+p.second[1]);}
  if((int)z<ng||both)printf("start %zu %07X: closure %d, recurrent parts with both outputs %d, largest %d\n",z,starts[z],N,both,big);}
}
