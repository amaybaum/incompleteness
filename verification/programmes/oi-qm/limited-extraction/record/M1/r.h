#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <set>
#include <array>
#include <random>
using namespace std;
typedef long long ll;
const int A=5,R=12;          // rest length, window of the stretch
struct P{ int y[2],z[2]; int h; int out[2],in[2]; }; // h in quarter units; out[t]: head of bond t (0=along x,1=along y)
typedef vector<P> S;
int DD=9;                    // 4D (quarter units) => D=9/4
int MUT=0;
int BADH=0;
bool operator==(const P&a,const P&b){return !memcmp(&a,&b,sizeof(P));}
ll E2(const S&s){ll e=0;for(auto&p:s){for(int c=0;c<2;c++){ll w=p.z[c]-p.y[c];e+=2*w*w;}e+=p.h;
  for(int t=0;t<2;t++)if(p.out[t]>=0){auto&q=s[p.out[t]];for(int c=0;c<2;c++){int a=(c==t)?A:0;e+=2ll*(q.y[c]-p.y[c]-a)*(q.z[c]-p.z[c]-a);}e-=DD;}}return e;}
ll Pm(const S&s,int c){ll e=0;for(auto&p:s)e+=p.z[c]-p.y[c];return e;}
// force component c on i at frozen z, all bonds
int F(const S&s,int i,int c){int f=0;const P&p=s[i];for(int t=0;t<2;t++){int a=(c==t)?A:0;
  if(p.out[t]>=0)f+=s[p.out[t]].z[c]-p.z[c]-a; if(p.in[t]>=0)f-=p.z[c]-s[p.in[t]].z[c]-a;}return f;}
bool bonded(const P&p,int j){return p.out[0]==j||p.out[1]==j||p.in[0]==j||p.in[1]==j;}
int deg(const P&p){return (p.out[0]>=0)+(p.out[1]>=0)+(p.in[0]>=0)+(p.in[1]>=0);}
ll nC=0,nBr=0,nBi=0;
void C(S&s){int n=s.size();for(int i=0;i<n;i++){int k=0,j=-1;for(int m=0;m<n;m++)if(m!=i&&s[m].z[0]==s[i].z[0]&&s[m].z[1]==s[i].z[1]){k++;j=m;}
  if(k!=1||j<i||bonded(s[i],j))continue;
  for(int c=0;c<2;c++){int q=2*(s[i].z[c]-s[i].y[c]-s[j].z[c]+s[j].y[c])+F(s,i,c)-F(s,j,c);if(q%2)continue;int d=q/2;if(d)nC++;s[i].y[c]+=d;s[j].y[c]-=d;}}}
struct K{int cls,t,i,j,s[2];};
void flip(S&s,const K&k){P&p=s[k.i],&q=s[k.j];int t=k.t;bool on=p.out[t]==k.j;
  if(!on){if(p.out[0]>=0||p.out[1]>=0||q.in[0]>=0||q.in[1]>=0||bonded(p,k.j))return;}
  int c;int L=k.s[t],T=k.s[1-t];if(L>0&&L>=abs(T))c=t;else if(T)c=1-t;else return;
  int sg=k.s[c]>0?1:-1;
  int f=F(s,k.i,c)-F(s,k.j,c); if(on)f-=2*k.s[c];
  int Q=2*(p.z[c]-p.y[c]-q.z[c]+q.y[c])+f;
  int sy[2];for(int e=0;e<2;e++)sy[e]=q.y[e]-p.y[e]-(e==t?A:0);
  auto U=[&](int sh){int u=-DD;for(int e=0;e<2;e++)u+=2*(sy[e]+(e==c?sh:0))*k.s[e];return u;}; // 4U with stretch before shifted by sh
  if(on){
    if(-sg*Q>0&&U(0)>=0){p.h+=U(0)+(MUT==2);p.out[t]=-1;q.in[t]=-1;nBr++;return;}
    int Q2=Q+4*sg;int W=U(0)-2*sg*Q-4;
    if(-sg*Q2>0&&W>=0){int h2=p.h+W;int U2=U(2*sg);           // off partner (Q2,h2)
      if(MUT!=1&&U2>=0&&h2>=U2)return;                         // partner already taken by a plain flip
      p.h=h2;p.y[c]-=sg;q.y[c]+=sg;p.out[t]=-1;q.in[t]=-1;nBr++;}
  }else{
    if(-sg*Q>0&&U(0)>=0&&p.h>=U(0)){p.h-=U(0);p.out[t]=k.j;q.in[t]=k.i;nBi++;return;}
    int Q1=Q-4*sg;int U1=U(-2*sg);int W=U1-2*sg*Q1-4;
    if(-sg*Q>0&&W>=0&&p.h>=W){ if(-sg*Q1>0&&U1>=0)return;
      p.h-=W;p.y[c]+=sg;q.y[c]-=sg;p.out[t]=k.j;q.in[t]=k.i;nBi++;}
  }}
void Phi(S&s,bool rev){int n=s.size();static vector<K>v;v.clear();
  auto cnt=[&](int x,int y){int k=0;for(auto&p:s)k+=p.z[0]==x&&p.z[1]==y;return k;};
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){int d0=s[j].z[0]-s[i].z[0],d1=s[j].z[1]-s[i].z[1];
    for(int t=0;t<2;t++){int s0=d0-(t==0?A:0),s1=d1-(t==1?A:0);if(abs(s0)>R||abs(s1)>R||(!s0&&!s1)||(t?s1:s0)<0)continue;
      if(cnt(s[i].z[0],s[i].z[1])!=1||cnt(s[j].z[0],s[j].z[1])!=1||cnt(s[i].z[0]-d0,s[i].z[1]-d1)||cnt(s[j].z[0]+d0,s[j].z[1]+d1))continue;
      v.push_back({(t*(2*R+1)+s0+R)*(2*R+1)+s1+R,t,i,j,{s0,s1}});}}
  stable_sort(v.begin(),v.end(),[](const K&a,const K&b){return a.cls<b.cls;});
  if(!rev)for(auto&k:v)flip(s,k);else for(int m=(int)v.size()-1;m>=0;m--)flip(s,v[m]);}
void H(S&s){int n=s.size();static vector<array<int,2>>g;g.resize(n);for(int i=0;i<n;i++)for(int c=0;c<2;c++)g[i][c]=2*s[i].z[c]-s[i].y[c]+F(s,i,c)+(BADH&&s[i].out[0]>=0&&c==0?1:0);
  for(int i=0;i<n;i++)for(int c=0;c<2;c++){s[i].y[c]=s[i].z[c];s[i].z[c]=g[i][c];}}
void Hi(S&s){for(auto&p:s)for(int c=0;c<2;c++)swap(p.y[c],p.z[c]);H(s);for(auto&p:s)for(int c=0;c<2;c++)swap(p.y[c],p.z[c]);}
void step(S&s){C(s);Phi(s,0);H(s);}
void back(S&s){Hi(s);Phi(s,1);C(s);}
P mk(int x,int y,int vx=0,int vy=0,int h=0){P p;p.z[0]=x;p.z[1]=y;p.y[0]=x-vx;p.y[1]=y-vy;p.h=h;p.out[0]=p.out[1]=p.in[0]=p.in[1]=-1;return p;}
void link(S&s,int i,int j,int t){s[i].out[t]=j;s[j].in[t]=i;}
int links(const S&s){int k=0;for(auto&p:s)k+=(p.out[0]>=0)+(p.out[1]>=0);return k;}
