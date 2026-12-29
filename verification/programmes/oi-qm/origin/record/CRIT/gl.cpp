// all groups between L x L and GL4(2); limit decided by exhaustive search over plans (one unknown cell, one helper)
#include <bits/stdc++.h>
using namespace std; typedef unsigned short M; typedef unsigned long long U;
// vector bits: 0=x1 1=p1 2=x2 3=p2 ; matrix = images of basis vectors, 4 bits each
static inline int ap(M a,int v){int r=0;for(int i=0;i<4;i++)if(v>>i&1)r^=a>>(4*i)&15;return r;}
static M mul(M a,M b){M r=0;for(int i=0;i<4;i++)r|=ap(a,b>>(4*i)&15)<<(4*i);return r;}
static M mk(int a,int b,int c,int d){return a|b<<4|c<<8|d<<12;}
const M I=mk(1,2,4,8);
struct G{vector<M> gen; vector<M> el; bitset<65536> in;};
G clos(vector<M> gen){G g;g.gen=gen;g.el={I};g.in[I]=1;for(size_t i=0;i<g.el.size();i++)for(M s:gen){M y=mul(s,g.el[i]);if(!g.in[y]){g.in[y]=1;g.el.push_back(y);}}return g;}
U xr(U m,int f){static const U K[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0xffffffffULL};
 for(int b=0;b<6;b++)if(f>>b&1){int s=1<<b;m=((m&K[b])<<s)|((m>>s)&K[b]);}return m;}
int w2(int a,int b){auto o=[](int u,int v){return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1));};return o(a&3,b&3)^o(a>>2,b>>2);}
struct R{int learn;int asks;size_t states;};
R limit1(const G&g,int role){ set<pair<int,int>> sh; 
 for(M a:g.el){ // functional x_c∘a, kick a^-1 e_p
  for(int c=0;c<2;c++){int f=0,k=-1;for(int i=0;i<4;i++)if((a>>(4*i)&15)>>(2*c)&1)f|=1<<i;for(int v=1;v<16;v++)if(ap(a,v)==(2<<(2*c)))k=v;if(role){f=(f>>2)|((f&3)<<2);k=(k>>2)|((k&3)<<2);}sh.insert({f,k});}}
 U perp[16];for(int k=0;k<16;k++){perp[k]=0;for(int f=0;f<64;f++)if(!(__builtin_popcount(f&15&k)&1))perp[k]|=1ULL<<f;}
 auto span=[&](U m,int f){return m|xr(m,f);}; U s=1;s=span(s,1|16);s=span(s,2|32);s=span(s,4);
 unordered_set<U> seen{s};vector<U> q{s};int best=0,as=0;const U pu=1|1ULL<<16|1ULL<<32|1ULL<<48;
 for(size_t i=0;i<q.size();i++){U m=q[i];int d=__builtin_popcountll(m&pu);best=max(best,d);for(int j=1;j<4;j++)if(m>>(16*j)&1)as|=1<<j;
  for(auto&p:sh){U t=span(m,p.first)&perp[p.second];if(seen.insert(t).second)q.push_back(t);}}
 return {best==1?0:best==2?1:2,__builtin_popcount(as),q.size()};}
R limit(const G&g){R a=limit1(g,0),b=limit1(g,1);return {max(a.learn,b.learn),min(a.asks,b.asks),0};}
int main(int c,char**v){ string L=v[1]; int maxg=atoi(v[2]);
 // local maps on (x,p)=bits 1,2
 map<string,vector<pair<int,int>>> loc={{"S3",{{2,1},{3,2}}},{"C3",{{2,3}}},{"turn",{{2,1}}},{"shear",{{3,2}}},{"none",{}}}; // images of x-unit and p-unit; shear: x-unit->x+p : p+=x
 vector<M> g0;for(auto&l:loc[L]){g0.push_back(mk(l.first,l.second,4,8));g0.push_back(mk(1,2,l.first<<2,l.second<<2));}
 vector<M> all;for(int a=1;a<16;a++)for(int b=1;b<16;b++)for(int d=1;d<16;d++)for(int e=1;e<16;e++){M m=mk(a,b,d,e);bool ok=true;for(int x=1;x<16&&ok;x++)if(!ap(m,x))ok=false;if(ok)all.push_back(m);}
 vector<G> gs{clos(g0)};unordered_map<size_t,vector<int>> ix;hash<bitset<65536>> hs;ix[hs(gs[0].in)].push_back(0);
 bool full=true;
 int depth=c>3?atoi(v[3]):1<<30; for(size_t i=0;i<gs.size();i++){ if((int)i>=depth){full=false;break;} if((int)gs.size()>maxg){full=false;break;} bitset<65536> done=gs[i].in; auto el=gs[i].el;auto gen=gs[i].gen;
  for(M g:all)if(!done[g]){ if(el.size()<200){for(M a:el){M t=mul(a,g);for(M b:el)done[mul(t,b)]=1;}}else for(M a:el){done[mul(a,g)]=1;done[mul(g,a)]=1;}
   auto ge=gen;ge.push_back(g);G k=clos(ge);auto&b=ix[hs(k.in)];bool f=false;for(int j:b)if(gs[j].in==k.in)f=true;if(!f){b.push_back(gs.size());gs.push_back(k);} } }
 map<string,int> tab;int bad=0;
 for(auto&g:gs){bool con=false,pr=true,ps=true,o12=false,o21=false;
  for(M a:g.el){int A=(a&0x33),B=(a>>2&0x33),C=(a>>8&0x33),D=(a>>10&0x33);bool loc=(!B&&!C)||(!A&&!D);if(!loc)con=true;
   for(int i=0;i<4;i++)for(int j=0;j<i;j++)if(w2(a>>(4*i)&15,a>>(4*j)&15)!=w2(1<<i,1<<j))pr=false;
   {auto B=[&](int u,int v){return w2(u,v)^((u&1)&(v>>2&1))^((u>>2&1)&(v&1));};for(int i=0;i<4;i++)for(int j=0;j<i;j++)if(B(a>>(4*i)&15,a>>(4*j)&15)!=B(1<<i,1<<j))ps=false;}
   if(A==0x21&&D==0x21&&((B!=0)!=(C!=0))){if(B)o12=true;else o21=true;}}
  R r=limit(g);char s[200];sprintf(s,"contact %d | keeps pairing %d, shifted pairing %d | one-way %d | digits of unknown cell learnt (max) %d | different questions answerable %d",con,pr,ps,o12+o21,r.learn,r.asks);
  if(L=="S3"||L=="C3")sprintf(s+strlen(s)," | order %zu",g.el.size());tab[s]++;
  if(0&&con&&!pr&&r.learn<2&&r.asks==3&&bad++<6){printf("  EXAMPLE order %zu gens",g.el.size());for(M m:g.gen)printf(" %04x",m);puts("");}
  if(0&&con&&!pr&&r.learn<2&&r.asks==2&&bad++<3){printf("  EXAMPLE(2 questions) order %zu gens",g.el.size());for(M m:g.gen)printf(" %04x",m);puts("");}}
 printf("L=%s |GL|=%zu groups %zu complete=%d\n",L.c_str(),all.size(),gs.size(),full);for(auto&t:tab)printf("%5d x %s\n",t.second,t.first.c_str());}
