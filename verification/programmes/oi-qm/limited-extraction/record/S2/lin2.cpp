#include <cstdio>
#include <vector>
#include <map>
#include <array>
#include <cstring>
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

int main(){P R=mk([](int&a,int&b,int&c,int&d){int t=a;a=b;b=t;}),K=mk([](int&a,int&b,int&c,int&d){c^=a;b^=d;}),X=mk([](int&a,int&b,int&c,int&d){int t=a;a=c;c=t;t=b;b=d;d=t;}),ge=mk([](int&a,int&b,int&c,int&d){c^=a;});
 int tot=0,in=0,out=0,g1=0,gin=0;for(int m=0;m<65536;m++){int c[4]={m&15,m>>4&15,m>>8&15,m>>12};P p;unsigned seen=0;for(int s=0;s<16;s++){int r=0;for(int k=0;k<4;k++)if(s>>k&1)r^=c[k];p[s]=r;seen|=1u<<r;}if(seen!=65535)continue;tot++;
 G g;g.add(0,R);g.add(0,K);g.add(0,X);g.add(0,p);bool h=g.sift(ge);if(sympl(p)){in++;gin+=h;}else{out++;g1+=h;}}
 printf("N3 linear contacts %d; pairing-preserving %d, of these give gentle %d; others %d, of these give gentle %d\n",tot,in,gin,out,g1);}