#include <cstdio>
#include <vector>
#include <map>
#include <array>
#include <cstring>
#include <unordered_set>
#include <algorithm>
using namespace std; typedef array<unsigned char,16> P;
P id(){P r;for(int i=0;i<16;i++)r[i]=i;return r;}
P mul(const P&a,const P&b){P r;for(int i=0;i<16;i++)r[i]=b[a[i]];return r;} // a then b
P inv(const P&a){P r;for(int i=0;i<16;i++)r[a[i]]=i;return r;}
struct G{ // Schreier-Sims, base 0..15
 vector<P> S[16]; bool has[16][16]; P T[16][16];
 G(){for(int i=0;i<16;i++)for(int j=0;j<16;j++)has[i][j]=false;for(int i=0;i<16;i++){has[i][i]=true;T[i][i]=id();}}
 bool sift(P g,int l=0){for(int i=l;i<16;i++){int j=g[i];if(!has[i][j])return false;g=mul(g,inv(T[i][j]));}return true;}
 void add(int l,const P&g){ if(l>=16||sift(g,l))return; S[l].push_back(g);
  for(int j=0;j<16;j++)if(has[l][j])ext(l,mul(T[l][j],g)); }
 void ext(int l,const P&t){int j=t[l]; if(has[l][j]){add(l+1,mul(t,inv(T[l][j])));}
  else{has[l][j]=true;T[l][j]=t;for(size_t k=0;k<S[l].size();k++){P s=S[l][k];ext(l,mul(t,s));}}}
 double order(){double o=1;for(int i=0;i<16;i++){int c=0;for(int j=0;j<16;j++)c+=has[i][j];o*=c;}return o;}
};
// state = x1 | p1<<1 | x2<<2 | p2<<3
template<class F>P mk(F f){P r;for(int s=0;s<16;s++){int a=s&1,b=s>>1&1,c=s>>2&1,d=s>>3&1;f(a,b,c,d);r[s]=a|b<<1|c<<2|d<<3;}return r;}
bool affine(const P&g){for(int a=0;a<16;a++)for(int b=0;b<16;b++)if((g[a^b]^g[0])!=((g[a]^g[0])^(g[b]^g[0])))return false;return true;}
int w(int u,int v){auto f=[](int u,int v){return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1));};return f(u&3,v&3)^f(u>>2,v>>2);}
bool sympl(const P&g){if(!affine(g))return false;for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(w(g[1<<a]^g[0],g[1<<b]^g[0])!=w(1<<a,1<<b))return false;return true;}

unsigned img(const P&g,unsigned m){unsigned r=0;while(m){int i=__builtin_ctz(m);m&=m-1;r|=1u<<g[i];}return r;}
// can some word turn: x2=0 known, p2 unknown -> x2' = bit (of cell 1) exactly?
bool vis(const vector<P>&gs,int bit){unsigned A=0,B=0,x2=0;for(int s=0;s<16;s++){if(s>>2&1){x2|=1u<<s;continue;}if(s>>bit&1)B|=1u<<s;else A|=1u<<s;}
 unordered_set<unsigned> seen;vector<unsigned> q{A|B<<16};seen.insert(q[0]);
 for(size_t h=0;h<q.size();h++){unsigned a=q[h]&65535,b=q[h]>>16;if(!(a&x2)&&(b&x2)==b)return true;
  for(auto&g:gs){unsigned n=img(g,a)|img(g,b)<<16;if(seen.insert(n).second)q.push_back(n);}}return false;}
int main(){
 P R=mk([](int&a,int&b,int&c,int&d){int t=a;a=b;b=t;}),K=mk([](int&a,int&b,int&c,int&d){c^=a;b^=d;}),
 X=mk([](int&a,int&b,int&c,int&d){int t=a;a=c;c=t;t=b;b=d;d=t;}),s1=mk([](int&a,int&b,int&c,int&d){a^=1;}),s2=mk([](int&a,int&b,int&c,int&d){b^=1;}),
 gent=mk([](int&a,int&b,int&c,int&d){c^=a;});
 vector<P> M={K,X,s1,s2}; printf("control: menu with turn sees p %d, without %d\n",vis({K,X,s1,s2,R},1),vis(M,1));
 G g0;for(auto&g:M)g0.add(0,g); map<array<int,3>,int> cnt; map<array<int,3>,P> ex; vector<P> all8;
 int q[4]={0,1,2,3};
 do{ if(q[0]==0&&q[1]==1&&q[2]==2)continue; for(int f=0;f<256;f++){
   P D=mk([&](int&a,int&b,int&c,int&d){int v=c|d<<1;b^=(f>>(v+4*a))&1;if(a){v=q[v];c=v&1;d=v>>1;}});
   G g=g0;g.add(0,D); if(g.sift(gent))continue; auto M2=M;M2.push_back(D); array<int,3>k={sympl(D)?2:affine(D)?1:0,vis(M2,0),vis(M2,1)};cnt[k]++;if(k[2])all8.push_back(D);ex[k]=D;}
 }while(next_permutation(q,q+4));
 for(auto&c:cnt){if(c.first[2])for(auto&D:all8){printf("G");for(int i=0;i<16;i++)printf(" %d",D[i]);puts("");}
 printf("no turn, no gentle x: type %d late x %d late p %d : %d; e.g.",c.first[0],c.first[1],c.first[2],c.second);for(int i=0;i<16;i++)printf(" %d",ex[c.first][i]);puts("");}
}