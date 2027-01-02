// claim 1: strongly connected parts and phases, k=3 base then k=4,5,6 (own code)
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long U;typedef unsigned u32;typedef array<U,8> B;
static unsigned short FF[512][512];B A[512];vector<unsigned short> AL[512];
struct Set{vector<U> k;vector<u32> h;U m;void build(){size_t s=1;while(s<k.size()*2+2)s*=2;h.assign(s,0);m=s-1;for(u32 i=0;i<k.size();i++){U p=k[i]*0x9E3779B97F4A7C15ull>>20&m;while(h[p])p=(p+1)&m;h[p]=i+1;}}
 int find(U x)const{U p=x*0x9E3779B97F4A7C15ull>>20&m;while(h[p]){if(k[h[p]-1]==x)return h[p]-1;p=(p+1)&m;}return -1;}};
// key: g0 lowest 9 bits ... g_{k-1}
struct St{U base;int g,fl;}; // base = next key without last f; last slot xored by f
inline U fixed(U s,int K,int&last){int prev=0;U r=0;int g=s&511;for(int i=0;i<K;i++){if(i==K-1){r|=(U)prev<<(9*i);last=g;break;}int n=s>>(9*(i+1))&511;int f=FF[g][n];r|=(U)(prev^f)<<(9*i);prev=f;g=n;}return r;}
int outA(U s){return FF[s&511][s>>9&511]>>4&1;} int outB(U s){return FF[s>>9&511][s>>18&511]>>4&1;}
// returns the states in mixed parts
vector<U> analyse(vector<U>&&keys,int K,int(*out)(U),const char*nm){
 Set S;S.k=move(keys);S.build();size_t n=S.k.size();
 auto succ=[&](u32 i,auto fn){int l;U b=fixed(S.k[i],K,l);for(int f:AL[l]){int j=S.find(b^((U)f<<(9*(K-1))));if(j>=0)fn(j);}};
 vector<u32> low(n),num(n,0);vector<int> comp(n,-1);vector<u32> st;u32 c=0;int nc=0;
 struct Fr{u32 v;U b;int l;u32 i;};vector<Fr> cs;vector<size_t> sz;
 for(u32 r=0;r<n;r++)if(!num[r]){auto push=[&](u32 v){num[v]=low[v]=++c;st.push_back(v);int l;U b=fixed(S.k[v],K,l);cs.push_back({v,b,l,0});};push(r);
  while(!cs.empty()){Fr&f=cs.back();if(f.i<AL[f.l].size()){int j=S.find(f.b^((U)AL[f.l][f.i++]<<(9*(K-1))));if(j<0)continue;if(!num[j])push(j);else if(comp[j]<0)low[f.v]=min(low[f.v],num[j]);}
   else{u32 v=f.v;cs.pop_back();if(!cs.empty())low[cs.back().v]=min(low[cs.back().v],low[v]);if(low[v]==num[v]){size_t s=0;while(1){u32 w=st.back();st.pop_back();comp[w]=nc;s++;if(w==v)break;}sz.push_back(s);nc++;}}}}
 // phases
 vector<int> d(n,-1);vector<U> res;map<string,int> rep;int nontriv=0,mixed=0;U inm=0;
 for(u32 r=0;r<n;r++)if(d[r]<0){int C=comp[r];vector<u32> q{r};d[r]=0;int g=0;for(size_t i=0;i<q.size();i++)succ(q[i],[&](int j){if(comp[j]!=C)return;if(d[j]<0){d[j]=d[q[i]]+1;q.push_back(j);}else g=__gcd(g,abs(d[q[i]]+1-d[j]));});
  if(g==0)continue;nontriv++;vector<char> ph(g,0);U on=0;for(u32 v:q){int o=out(S.k[v]);on+=o;ph[d[v]%g]|=1<<o;}bool mx=false;for(char x:ph)mx|=x==3;
  if(mx){mixed++;inm+=q.size();for(u32 v:q)res.push_back(S.k[v]);if(mixed<=6)printf("   part of %zu states, period %d, firing in %llu\n",q.size(),g,on);}
  else{char b[99];sprintf(b,"size %zu period %d firing %llu",q.size(),g,on);rep[b]++;}}
 printf("%s k=%d: %zu candidate states, %d cyclic parts, %d can steer for ever, states in them %llu\n",nm,K,n,nontriv,mixed,inm);int z=0;for(auto&x:rep)if(z++<8)printf("   not steering: %s  x%d\n",x.first.c_str(),x.second);fflush(stdout);return res;}
vector<U> grow(const vector<U>&P,int K){ // K = new length; prefixes in P, successor prefix must be in P too; trim forward/back
 Set S;S.k=P;S.build();vector<U> c;
 // last source slice g for prefix p gives p' ; precompute
 for(U p:S.k){int l;U b=fixed(p,K-1,l);for(int g=0;g<512;g++){int j=S.find(b^((U)FF[l][g]<<(9*(K-2))));if(j>=0)c.push_back(p|(U)g<<(9*(K-1)));}}
 printf(" k=%d candidates %zu\n",K,c.size());fflush(stdout);
 for(int it=0;it<200;it++){Set T;T.k=c;T.build();vector<char> in(c.size(),0);vector<char> o(c.size(),0);
  for(u32 i=0;i<c.size();i++){int l;U b=fixed(c[i],K,l);for(int f:AL[l]){int j=T.find(b^((U)f<<(9*(K-1))));if(j>=0){o[i]=1;in[j]=1;}}}
  vector<U> n;for(u32 i=0;i<c.size();i++)if(in[i]&&o[i])n.push_back(c[i]);bool e=n.size()==c.size();c.swap(n);if(e||c.empty())break;}
 printf(" k=%d after trimming %zu\n",K,c.size());fflush(stdout);return c;}
int main(int c,char**v){{ifstream i("tab.bin",ios::binary);i.read((char*)FF,sizeof FF);i.read((char*)A,sizeof A);}
 for(int a=0;a<512;a++)for(int f=0;f<512;f++)if(A[a][f>>6]>>(f&63)&1)AL[a].push_back(f);

 // late single choice for k=4,5: random walks of a free source; keep states whose output path is periodic-forever under some drive, then branch
 int K=atoi(v[1]);bool B_=v[2][0]=='B';auto out=B_?outB:outA;mt19937_64 R(5);
 // find cycles: random walk, constant-policy search for a state on a cycle that fires sometimes
 long found=0,late=0,tried=0;U ex=0;int exlen=0;
 for(int t=0;t<20000&&found<200;t++){U s=0;for(int j=0;j<K;j++)s|=(R()&511)<<(9*j);vector<U> path;unordered_map<U,int> seen;U pol=R();
  int start=-1;for(int n=0;n<400;n++){auto it=seen.find(s);if(it!=seen.end()){start=it->second;break;}seen[s]=n;path.push_back(s);int l;U b=fixed(s,K,l);auto&a=AL[l];s=b^((U)a[(s*0x9E3779B97F4A7C15ull^pol)>>40%64&0xffffff%0x1000000 ? ((s*0x9E3779B97F4A7C15ull^pol)>>33)%a.size():0]<<(9*(K-1)));}
  tried++;if(start<0)continue;bool fire=0;for(size_t n=start;n<path.size();n++)fire|=out(path[n]);if(!fire)continue;found++;
  // on the cycle: from path[start], all futures; compare with cycle
  size_t P=path.size()-start;bool diff=false;for(int q=0;q<3000&&!diff;q++){U x=path[start+q%P];int o0=q%P;for(int n=1;n<=24;n++){int l;U bb=fixed(x,K,l);x=bb^((U)AL[l][R()%AL[l].size()]<<(9*(K-1)));if(out(x)!=out(path[start+(o0+n)%P])){diff=true;if(!ex||(int)P<exlen){ex=path[start+o0];exlen=P;}break;}}}
  late+=diff;}
 printf("k=%d %s: walks %ld, ending on a cycle that fires %ld, of these with a late different future %ld; shortest cycle %d state",K,B_?"B":"A",tried,found,late,exlen);
 for(int j=0;j<K;j++)printf(" %03llx",ex>>(9*j)&511);puts("");}
