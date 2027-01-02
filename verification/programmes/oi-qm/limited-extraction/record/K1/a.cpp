// K1: stripped-partner law, own complete search. state = 4 bits (x1,p1,x2,p2); belief = weights over (U,state).
// one move = ANY of the 720 pairing-preserving maps of two full cells, then a strip of cell 1 (x seen, p gone) + refill. rows sorted (names of U don't matter)
#include <bits/stdc++.h>
using namespace std; typedef vector<array<uint8_t,16>> B; vector<array<uint8_t,16>> G;
int w(int a,int b){auto g=[](int v,int i){return v>>i&1;};return (g(a,0)&g(b,1))^(g(a,1)&g(b,0))^(g(a,2)&g(b,3))^(g(a,3)&g(b,2));}
int mode; // 0 law, 1 clean refill, 2 extra contact bare+=x of a full cell (nothing else changed)
void norm(B&b){int g=0;for(auto&r:b)for(auto v:r)g=__gcd(g,(int)v);for(auto&r:b)for(auto&v:r)v/=g;sort(b.begin(),b.end());}
B canon(const B&b){B best;for(auto&g:G){B c(b.size());for(size_t i=0;i<b.size();i++)for(int s=0;s<16;s++)c[i][g[s]]=b[i][s];sort(c.begin(),c.end());if(best.empty()||c<best)best=c;}return best;}
map<pair<B,int>,double> memo; map<B,B> cm; double tot(const B&b){double t=0;for(auto&r:b)for(auto v:r)t+=v;return t;}
double V(const B&b0,int L){double T=tot(b0),best=0;for(auto&r:b0){double t=0;for(auto v:r)t+=v;best=max(best,t/T);} if(!L||best==1)return best;
 auto it=cm.find(b0);if(it==cm.end())it=cm.emplace(b0,canon(b0)).first;B b=it->second;auto k=make_pair(b,L);auto m=memo.find(k);if(m!=memo.end())return m->second;
 set<pair<B,B>> seen;
 for(auto&g:G)for(int pk=0;pk<(mode==2?2:1);pk++){B c[2];double t[2]={0,0};for(int o=0;o<2;o++){c[o].assign(b.size(),{});}
  for(size_t i=0;i<b.size();i++)for(int s=0;s<16;s++)if(b[i][s]){int n=g[s],o=n&1,v=b[i][s];t[o]+=v;
   if(pk)c[o][i][n]+=v; else if(mode==1)c[o][i][n&12]+=2*v; else {c[o][i][n&12]+=v;c[o][i][(n&12)|2]+=v;}}
  double r=0;B d[2];for(int o=0;o<2;o++)if(t[o]){d[o]=c[o];norm(d[o]);} if(!seen.insert({d[0],d[1]}).second)continue;
  for(int o=0;o<2;o++)if(t[o])r+=t[o]/T*V(d[o],L-1); best=max(best,r);}
 return memo[k]=best;}
int main(){for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(w(a,b))for(int c=1;c<16;c++)if(!w(a,c)&&!w(b,c))for(int d=1;d<16;d++)if(!w(a,d)&&!w(b,d)&&w(c,d)){array<uint8_t,16>g;for(int s=0;s<16;s++)g[s]=(s&1?a:0)^(s&2?b:0)^(s&4?c:0)^(s&8?d:0);G.push_back(g);}
 printf("pairing-preserving maps %zu\n",G.size());
 B one(4),two(16);for(auto&r:one)r.fill(0);for(auto&r:two)r.fill(0);for(int u=0;u<4;u++)for(int q=0;q<2;q++)one[u][u|(q<<3)]=1;for(int u=0;u<16;u++)two[u][u]=1;
 for(mode=0;mode<3;mode++){memo.clear();const char*nm[]={"law as stated","control: clean refill","law + bare+=x(full)"};
  printf("%-24s one record+one unknown spare, L=0..6:",nm[mode]);for(int L=0;L<=(mode?3:6);L++)printf(" %g",V(one,L));puts("");
  printf("%-24s two records, L=0..5:               ",nm[mode]);for(int L=0;L<=(mode?4:5);L++){printf(" %g",V(two,L));fflush(stdout);}puts("");}}
