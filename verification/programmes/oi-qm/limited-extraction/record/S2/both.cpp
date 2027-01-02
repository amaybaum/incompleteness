#include <cstdio>
#include <vector>
#include <functional>
#include <random>
#include <numeric>
#include <map>
#include <algorithm>
using namespace std; typedef vector<int> P; mt19937 R(7);
P mul(const P&a,const P&b){P r(a.size());for(size_t i=0;i<a.size();i++)r[i]=b[a[i]];return r;}
P inv(const P&a){P r(a.size());for(size_t i=0;i<a.size();i++)r[a[i]]=i;return r;}
int Q; int md(int v){return ((v%Q)+Q)%Q;}
P mk(function<void(int&,int&,int&,int&)> f){int n=Q*Q*Q*Q;P r(n);vector<char>s(n,0);for(int i=0;i<n;i++){int a=i%Q,b=i/Q%Q,c=i/Q/Q%Q,d=i/Q/Q/Q;f(a,b,c,d);r[i]=md(a)+Q*(md(b)+Q*(md(c)+Q*md(d)));if(s[r[i]]++){puts("NOT one-to-one");exit(1);}}return r;}
int block(const vector<P>&g,int n){int best=n;for(int t=1;t<n;t++){vector<int>u(n);iota(u.begin(),u.end(),0);function<int(int)>F=[&](int x){while(u[x]!=x)x=u[x]=u[u[x]];return x;};vector<pair<int,int>>q{{0,t}};u[t]=0;
 while(q.size()){auto e=q.back();q.pop_back();for(auto&h:g){int a=F(h[e.first]),b=F(h[e.second]);if(a!=b){u[b]=a;q.push_back({a,b});}}}
 int c=0;for(int i=0;i<n;i++)c+=F(i)==F(0);if(c<best)best=c;if(best==2)break;}return best;}
bool prime(int p){if(p<2)return false;for(int i=2;i*i<=p;i++)if(p%i==0)return false;return true;}
int cert(vector<P> g,int n){ // prime cycle
 vector<P>s=g;while(s.size()<12)s.push_back(g[R()%g.size()]);for(int k=0;k<4000;k++){int i=R()%s.size(),j=R()%s.size();if(i==j)continue;s[i]=(R()&1)?mul(s[i],s[j]):mul(s[j],s[i]);if(k<150)continue;
  map<int,int>c;vector<char>v(n,0);for(int a=0;a<n;a++)if(!v[a]){int l=0,b=a;while(!v[b]){v[b]=1;b=s[i][b];l++;}c[l]++;}
  for(auto&e:c)if(e.second==1&&prime(e.first)&&e.first<=n-3){bool ok=true;for(auto&f:c)if(f.first!=e.first&&f.first%e.first==0)ok=false;if(ok)return e.first;}}
 return 0;}
int main(){
 auto K=[](int&a,int&b,int&c,int&d){c+=a;b-=d;};auto T1=[](int&a,int&b,int&c,int&d){int t=a;a=b;b=-t;};
 for(int q:{2,3,5}){Q=q;P k=mk(K),t=mk(T1);P b=mul(mul(inv(t),k),t),b2=mul(mul(t,k),inv(t));P z=mul(mul(k,b),mul(inv(k),inv(b)));
  P e1=mk([](int&a,int&b,int&c,int&d){c+=2*d;}),e2=mk([](int&a,int&b,int&c,int&d){c-=2*d;});P id=mk([](int&,int&,int&,int&){});printf("N1 q=%d commutator is shear by 2: %d, trivial: %d\n",q,z==e1||z==e2,z==id);}
 for(int mode=0;mode<7;mode++){Q=mode<5?4:6;int n=Q*Q*Q*Q;
  P k=mk(K),t=mk(T1),x=mk([](int&a,int&b,int&c,int&d){swap(a,c);swap(b,d);}),s=mk([](int&a,int&b,int&c,int&d){a+=1;}),sh=mk([](int&a,int&b,int&c,int&d){b+=a;});vector<P> base={k,t,x,s,sh};
  if(mode==0){printf("linear mod 4: smallest block %d\n",block(base,n));auto g=base;g.push_back(mk([](int&a,int&b,int&c,int&d){c+=a*a;b-=2*a*d;}));printf("control mod 4, x2+=x1^2 lifted: smallest block %d\n",block(g,n));continue;}
  int N=Q==4?300:25,ok=0,imp=0,no=0;map<int,int> bl;const char*nm[]={"","fine steers shift by 1, no reaction","fine steers shift by 1, random reaction","fine steers turn, random reaction","fine steers random map, random reaction","mod 3 digit shifts mod 2 digit, random reaction","mod 3 digit turns the bit pair, random reaction"};
  if(mode==1)N=1;
  for(int i=0;i<N;i++){vector<int>f(Q*Q*Q);for(auto&v:f)v=mode==1?0:R()%Q;vector<int>g(Q*Q);iota(g.begin(),g.end(),0);if(mode==4)shuffle(g.begin(),g.end(),R);
   auto D=[&](int&a,int&b,int&c,int&d){b+=f[a+Q*(c+Q*d)];if(Q==4){if(a>=2){if(mode<=2)c+=1;else if(mode==3){int u=c;c=d;d=-u;}else{int v=g[c+Q*d];c=v%Q;d=v/Q;}}}
     else if(a%3==1){if(mode==5)c+=3;else{int c2=c%2,d2=d%2;c+=3*(c2+d2);d+=3*(c2+d2);}}};
   auto G=base;G.push_back(mk(D));int b=block(G,n);if(b<n){imp++;bl[b]++;continue;}if(cert(G,n))ok++;else no++;}
  printf("mod %d, %s: %d samples, all even permutations %d, blocks remain %d, no certificate %d;",Q,nm[mode],N,ok,imp,no);for(auto&e:bl)printf(" block %d:%d",e.first,e.second);puts("");fflush(stdout);}
}
