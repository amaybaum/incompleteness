// k slices between a blank wall and an arbitrary drive. A run that goes on for ever within k+1 slices projects to one within k slices,
// so its recurrent part lies over a recurrent both-output part for k. Lift from k=1 (or 2) upwards, exactly.
#include "tet.hpp"
typedef array<uint16_t,12> K; struct H{size_t operator()(const K&a)const{size_t h=0;for(auto x:a)h=h*1000003+x;return h;}};
int main(int ac,char**av){int tag=ac>1?atoi(av[1]):4;init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 vector<K> cur;{for(u a=0;a<512;a++)for(u b=0;b<512;b++){K k{};k[0]=a;k[1]=b;cur.push_back(k);}}
 for(int k=2;k<=9;k++){ // nodes cur: square masks of s0..s_{k-1}
  unordered_map<K,int,H> id;for(size_t i=0;i<cur.size();i++)id.emplace(cur[i],i);int N=cur.size();
  vector<vector<int>> ad(N);vector<char> fire(N);size_t edges=0;
  for(int n=0;n<N;n++){K&s=cur[n];u f[12];for(int i=0;i+1<k;i++)f[i]=F(E[s[i]],E[s[i+1]]);fire[n]=f[0]>>4&1;K z{};z[0]=f[0];for(int i=1;i+1<k;i++)z[i]=f[i-1]^f[i];for(u r:R[s[k-1]]){z[k-1]=f[k-2]^r;auto it=id.find(z);if(it!=id.end())ad[n].push_back(it->second);}edges+=ad[n].size();}
  int t=0,nc=0;vector<int> idx(N,-1),low(N),comp(N,-1),st;vector<char> on(N);
  for(int r=0;r<N;r++)if(idx[r]<0){vector<pair<int,size_t>> cs{{r,0}};idx[r]=low[r]=t++;st.push_back(r);on[r]=1;while(!cs.empty()){int n=cs.back().first;size_t&i=cs.back().second;if(i<ad[n].size()){int m=ad[n][i++];if(idx[m]<0){idx[m]=low[m]=t++;st.push_back(m);on[m]=1;cs.push_back({m,0});}else if(on[m])low[n]=min(low[n],idx[m]);}else{cs.pop_back();if(!cs.empty())low[cs.back().first]=min(low[cs.back().first],low[n]);if(low[n]==idx[n]){int m;do{m=st.back();st.pop_back();on[m]=0;comp[m]=nc;}while(m!=n);nc++;}}}}
  vector<array<int,2>> c(nc);vector<char> loop(nc),branch(nc);vector<int> sz(nc);vector<vector<int>> mem(nc);
  for(int n=0;n<N;n++){int in=0;for(int m:ad[n])in+=comp[m]==comp[n];if(in)loop[comp[n]]=1;if(in>1)branch[comp[n]]=1;c[comp[n]][fire[n]]++;sz[comp[n]]++;mem[comp[n]].push_back(n);}
  vector<K> keep;int parts=0,choice=0,big=0;
  for(int q=0;q<nc;q++)if(loop[q]&&c[q][0]&&c[q][1]){parts++;big=max(big,sz[q]);
    // real choice: greatest set W with, for some period P<=12 and offset T, both answers from every member back into W
    bool ch=false;if(branch[q])for(int P=1;P<=12&&!ch;P++)for(int T=0;T<P&&!ch;T++){vector<char> W(N);for(int n:mem[q])W[n]=1;bool chg=true;while(chg){chg=false;vector<char> v[2];for(int b=0;b<2;b++){vector<char> x=W;for(int s=P-1;s>=0;s--){vector<char> y(N);for(int n:mem[q]){if(s==T&&fire[n]!=b)continue;for(int m:ad[n])if(x[m]){y[n]=1;break;}}x.swap(y);}v[b]=x;}for(int n:mem[q])if(W[n]&&!(v[0][n]&&v[1][n])){W[n]=0;chg=true;}}long cnt=0;for(int n:mem[q])cnt+=W[n];if(cnt){ch=true;printf("  k=%d part of %d: free choice every %d ticks, read at %d, from %ld states\n",k,sz[q],P,T,cnt);int shown=0;for(int n:mem[q])if(W[n]&&shown++<1){printf("   e.g.");for(int i=0;i<k;i++)printf(" %04X",E[cur[n][i]]);puts("");}}}
    choice+=ch;for(int n:mem[q])keep.push_back(cur[n]);}
  printf("k=%d nodes %d edges %zu: parts with both outputs %d (largest %d), with a real choice %d, states kept %zu\n",k,N,edges,parts,big,choice,keep.size());fflush(stdout);
  if(keep.empty())break;cur.clear();for(auto&s:keep)for(u r=0;r<512;r++){K z=s;z[k]=r;cur.push_back(z);}if(cur.size()>3000000){puts("too many");break;}}
}
