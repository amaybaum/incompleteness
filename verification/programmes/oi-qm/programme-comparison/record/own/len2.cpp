// Exact version. Output cube between s_o and s_{o+1}. In a strongly connected part, the source has a choice at the output iff some
// state has two futures that differ at the output at the same time (pairs reachable from the diagonal). No bound on periods.
#include "tet.hpp"
typedef array<uint16_t,8> K; struct H{size_t operator()(const K&a)const{size_t h=0;for(auto x:a)h=h*1000003+x;return h;}};
int main(int ac,char**av){int o=atoi(av[1]);init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 vector<K> cur; int k0; if(o==0){k0=2;for(u a=0;a<512;a++)for(u b=0;b<512;b++){K k{};k[0]=a;k[1]=b;cur.push_back(k);}}
 else{k0=3;FILE*f=fopen("rec3.bin","rb");vector<u> st(1592799);size_t r=fread(st.data(),4,st.size(),f);fclose(f);for(size_t i=0;i<r;i++){K k{};k[0]=st[i]>>18;k[1]=st[i]>>9&511;k[2]=st[i]&511;cur.push_back(k);}}
 for(int k=k0;k<=6;k++){ unordered_map<K,int,H> id;id.reserve(cur.size()*2);for(size_t i=0;i<cur.size();i++)id.emplace(cur[i],i);int N=cur.size();
  vector<vector<int>> ad(N);vector<char> fire(N);size_t edges=0;
  for(int n=0;n<N;n++){K&s=cur[n];u f[8];for(int i=0;i+1<k;i++)f[i]=F(E[s[i]],E[s[i+1]]);fire[n]=f[o]>>4&1;K z{};z[0]=f[0];for(int i=1;i+1<k;i++)z[i]=f[i-1]^f[i];for(u r:R[s[k-1]]){z[k-1]=f[k-2]^r;auto it=id.find(z);if(it!=id.end())ad[n].push_back(it->second);}edges+=ad[n].size();}
  int t=0,nc=0;vector<int> idx(N,-1),low(N),comp(N,-1),st;vector<char> on(N);
  for(int r=0;r<N;r++)if(idx[r]<0){vector<pair<int,size_t>> cs{{r,0}};idx[r]=low[r]=t++;st.push_back(r);on[r]=1;while(!cs.empty()){int n=cs.back().first;size_t&i=cs.back().second;if(i<ad[n].size()){int m=ad[n][i++];if(idx[m]<0){idx[m]=low[m]=t++;st.push_back(m);on[m]=1;cs.push_back({m,0});}else if(on[m])low[n]=min(low[n],idx[m]);}else{cs.pop_back();if(!cs.empty())low[cs.back().first]=min(low[cs.back().first],low[n]);if(low[n]==idx[n]){int m;do{m=st.back();st.pop_back();on[m]=0;comp[m]=nc;}while(m!=n);nc++;}}}}
  vector<vector<int>> mem(nc);vector<array<int,2>> c(nc);for(int n=0;n<N;n++){mem[comp[n]].push_back(n);c[comp[n]][fire[n]]++;}
  vector<K> keep;int parts=0,choice=0,big=0;long skipped=0;vector<int> loc(N,-1);
  for(int q=0;q<nc;q++){if(!c[q][0]||!c[q][1])continue;auto&m=mem[q];int z=m.size();for(int i=0;i<z;i++)loc[m[i]]=i;vector<vector<int>> a(z);bool br=false,lp=false;for(int i=0;i<z;i++){for(int x:ad[m[i]])if(comp[x]==q)a[i].push_back(loc[x]);br|=a[i].size()>1;lp|=!a[i].empty();}if(!lp)continue;parts++;if(!br)continue;
    if(z>20000){skipped++;for(int n:m)keep.push_back(cur[n]);choice++;big=max(big,z);continue;}
    vector<bool> S((size_t)z*z);vector<pair<int,int>> qv;for(int i=0;i<z;i++){S[(size_t)i*z+i]=1;qv.push_back({i,i});}bool ch=false;for(size_t h=0;h<qv.size()&&!ch;h++){auto [x,y]=qv[h];if(fire[m[x]]!=fire[m[y]]){ch=true;break;}for(int p:a[x])for(int r:a[y])if(p<=r&&!S[(size_t)p*z+r]){S[(size_t)p*z+r]=1;qv.push_back({p,r});}}
    if(ch){choice++;big=max(big,z);for(int n:m)keep.push_back(cur[n]);}}
  printf("output after %d slices, k=%d: nodes %d edges %zu, parts with both outputs %d, with a free choice %d (largest %d, not tested because too large %ld)\n",o,k,N,edges,parts,choice,big,skipped);fflush(stdout);
  if(keep.empty())break;cur.clear();for(auto&s:keep)for(u r=1;r<512;r++){K z=s;z[k]=r;cur.push_back(z);}if(cur.size()>6000000){printf("next would have %zu nodes, stop\n",cur.size());break;}}
}
