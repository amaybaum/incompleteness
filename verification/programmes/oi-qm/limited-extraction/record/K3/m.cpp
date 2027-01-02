#include <cstdio>
#include <vector>
#include <numeric>
#include <random>
using namespace std;typedef vector<int> P;int q,N;mt19937 R(77);
int id(int x,int p,int y,int r){return ((x%q+q)%q)+q*((p%q+q)%q)+q*q*((y%q+q)%q)+q*q*q*((r%q+q)%q);}
template<class F>P mk(F f){P a(N);for(int i=0;i<N;i++)a[i]=f(i%q,i/q%q,i/q/q%q,i/q/q/q);return a;}
bool perm(const P&a){vector<char>s(N);for(int v:a){if(s[v])return false;s[v]=1;}return true;}
int fnd(P&u,int a){while(u[a]!=a)a=u[a]=u[u[a]];return a;}
int blocks(const vector<P>&g){int best=N;for(int j=1;j<N;j++){P u(N);iota(u.begin(),u.end(),0);vector<pair<int,int>>st{{0,j}};u[j]=0;int c=N-1;while(!st.empty()){auto[a,b]=st.back();st.pop_back();for(auto&h:g){int x=fnd(u,h[a]),y=fnd(u,h[b]);if(x!=y){u[x]=y;c--;st.push_back({h[a],h[b]});}}if(c==1)break;}
 if(c>1){int s=0;for(int i=0;i<N;i++)s+=fnd(u,i)==fnd(u,0);if(s<best)best=s;}}return best;}
bool pr(int l){for(int d=2;d*d<=l;d++)if(l%d==0)return false;return l>1;}
int jordan(const vector<P>&g,int tries){P a=g[0];for(int t=0;t<tries;t++){const P&h=g[R()%g.size()];P b(N);for(int i=0;i<N;i++)b[i]=h[a[i]];a=b;if(t<30)continue;vector<char>s(N);vector<int>c;for(int i=0;i<N;i++)if(!s[i]){int l=0,k=i;while(!s[k]){s[k]=1;k=a[k];l++;}c.push_back(l);}
 for(int l:c)if(l<=N-3&&l>N/40&&pr(l)){int m=0;for(int k:c)m+=k%l==0;if(m==1)return l;}}return 0;}
int main(){for(int Q:{4,6}){q=Q;N=q*q*q*q;vector<P>g{mk([](int x,int p,int y,int r){return id(x,p-r,y+x,r);}),mk([](int x,int p,int y,int r){return id(x+y,p,y,r-p);}),mk([](int x,int p,int y,int r){return id(p,-x,y,r);}),mk([](int x,int p,int y,int r){return id(x,p,r,-y);}),mk([](int x,int p,int y,int r){return id(y,r,x,p);}),mk([](int x,int p,int y,int r){return id(x+1,p,y,r);}),mk([](int x,int p,int y,int r){return id(x,p+x,y,r);})};
 int ok=0,n=q==4?40:6,bl=0;for(int t=0;t<n;t++){vector<int>f(q*q*q);for(int&v:f)v=R()%q;int kind=t%2;P C=mk([&](int x,int p,int y,int r){int d=q==4?x%2:(x%3==1);int F=f[x+q*y+q*q*r];int Y=y,S=r;if(d){if(kind)Y=r,S=-y;else Y=y+(q==4?1:3);}return id(x,p+F,Y,S);});if(!perm(C)){puts("not one-to-one");return 1;}auto G=g;G.push_back(C);int b=blocks(G),j=jordan(G,20000);bl+=b==N;ok+=b==N&&j;}
 printf("mod %d: laws %d, no blocks %d, and prime cycle %d\n",q,n,bl,ok);
 if(q==4){auto G=g;G.push_back(mk([](int x,int p,int y,int r){return id(x,p-2*x*r,y+x*x,r);}));printf("control coarse... x2+=x1^2 proper kick: smallest block %d; menu alone: %d\n",blocks(G),blocks(g));}}}
