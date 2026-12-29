#include "tet.hpp"
int main(){init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 vector<u> st(1592799);FILE*f=fopen("rec3.bin","rb");size_t nr=fread(st.data(),4,st.size(),f);fclose(f);int N=nr;
 vector<int> id(1u<<27,-1);for(int i=0;i<N;i++)id[st[i]]=i;
 vector<int> comp(N,-1),low(N),idx(N,-1),stk;vector<char> on(N),fire(N);vector<u> base(N),bq(N);
 for(int i=0;i<N;i++){u k=st[i],a=F(E[k>>18],E[k>>9&511]),b=F(E[k>>9&511],E[k&511]);base[i]=a<<18|(a^b)<<9;bq[i]=b;fire[i]=a>>4&1;}
 auto nxt=[&](int n,int&i){auto&r=R[st[n]&511];while(i<(int)r.size()){int m=id[base[n]|(bq[n]^r[i])];i++;if(m>=0)return m;}return -1;};
 int t=0,nc=0;for(int r=0;r<N;r++)if(idx[r]<0){vector<pair<int,int>> cs{{r,0}};idx[r]=low[r]=t++;stk.push_back(r);on[r]=1;while(!cs.empty()){int n=cs.back().first;int m=nxt(n,cs.back().second);if(m>=0){if(idx[m]<0){idx[m]=low[m]=t++;stk.push_back(m);on[m]=1;cs.push_back({m,0});}else if(on[m])low[n]=min(low[n],idx[m]);}else{cs.pop_back();if(!cs.empty())low[cs.back().first]=min(low[cs.back().first],low[n]);if(low[n]==idx[n]){int m2;do{m2=stk.back();stk.pop_back();on[m2]=0;comp[m2]=nc;}while(m2!=n);nc++;}}}}
 vector<array<int,2>> cnt(nc);vector<char> loop(nc);vector<int> size(nc);for(int n=0;n<N;n++){size[comp[n]]++;cnt[comp[n]][fire[n]]++;int i=0,m;while((m=nxt(n,i))>=0)if(comp[m]==comp[n]){loop[comp[n]]=1;break;}}
 vector<int> o;for(int c=0;c<nc;c++)if(loop[c]&&cnt[c][0]&&cnt[c][1])o.push_back(c);sort(o.begin(),o.end(),[&](int a,int b){return size[a]>size[b];});
 printf("recurrent parts with both outputs: %zu; largest",o.size());for(size_t i=0;i<o.size()&&i<8;i++)printf(" %d(%d silent,%d firing)",size[o[i]],cnt[o[i]][0],cnt[o[i]][1]);puts("");
 // components are numbered in reverse topological order: reach-good
 vector<char> gc(nc);for(int c:o)gc[c]=1;vector<char> good(N);vector<vector<int>> mem(nc);for(int n=0;n<N;n++)mem[comp[n]].push_back(n);
 for(int c=0;c<nc;c++){if(!gc[c])for(int n:mem[c]){int i=0,m;while((m=nxt(n,i))>=0)if(gc[comp[m]]){gc[c]=1;break;}if(gc[c])break;}if(gc[c])for(int n:mem[c])good[n]=1;}
 vector<u> g;for(int n=0;n<N;n++)if(good[n])g.push_back(st[n]);printf("good states %zu\n",g.size());f=fopen("good3.bin","wb");fwrite(g.data(),4,g.size(),f);fclose(f);
 vector<u> b;if(!o.empty())for(int n:mem[o[0]])b.push_back(st[n]);f=fopen("big3.bin","wb");fwrite(b.data(),4,b.size(),f);fclose(f);
 set<u> D;for(u k:b)D.insert(k&511);printf("collar values in largest part %zu\n",D.size());for(int i=0;i<6&&i<(int)b.size();i++){u k=b[i*(b.size()/6)];printf(" [%04X %04X %04X]\n",E[k>>18],E[k>>9&511],E[k&511]);}}
