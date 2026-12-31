// all backgrounds X_t(r)=g_t(ax+by+cz mod N) (every pair g_0,g_1), true rule mod q; fate of EVERY one-cell error (all phases, all wrong values).
// (see scan.cpp) q N T cap [samples seed]   prints class counts and every background in which no error exceeds cap cells up to tick T
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <map>
#include <set>
#include <string>
#include <array>
#include <algorithm>
#include <random>
using namespace std;
const int B=256,M=B-1; int q,N,T,cap;
static signed char *D[2]; vector<int> L[2];
inline int id(int x,int y,int z){return ((x&M)<<16)|((y&M)<<8)|(z&M);}
int A[3]; vector<vector<int>> g; vector<vector<int>> SS; int P;
int R(int m){return (m+1)/3;}
int nb(int c,int k){int x=c>>16,y=(c>>8)&M,z=c&M; int s=k&1?1:-1; if(k<2)x+=s; else if(k<4)y+=s; else z+=s; return id(x,y,z);}
int ph(int c){int x=(c>>16)-128,y=((c>>8)&M)-128,z=(c&M)-128; int n=(A[0]*x+A[1]*y+A[2]*z)%N; return n<0?n+N:n;}
static int stamp[B*B*B],st=0;
// returns final count, or -1 if > cap; mx = max count
int run(int t0,int n0,int dv,int T,int&mx,vector<array<int,4>>*out=0,int cp=-1){ if(cp<0)cp=cap;
  for(int s:{0,1}){for(int c:L[s])D[s][c]=0;L[s].clear();}
  // place at a cell with phase n0 near the centre
  int c0=-1; for(int r=0;r<=N&&c0<0;r++)for(int x=-r;x<=r&&c0<0;x++)for(int y=-r;y<=r&&c0<0;y++)for(int z=-r;z<=r;z++){int c=id(128+x,128+y,128+z);if(ph(c)==n0){c0=c;break;}}
  if(c0<0)return 0; int b=g[t0%P][n0]; int v=((b+dv)%q)-b; int p=0,c=1; D[1][c0]=v;L[1].push_back(c0); mx=1;
  for(int t=1;t<=T;t++){ // cur slice = t0+t-1
    st++; vector<int> nw; vector<int> nl; static vector<pair<int,signed char>> w; w.clear();
    auto doit=[&](int cc){ if(stamp[cc]==st)return; stamp[cc]=st; int m=0; for(int k=0;k<6;k++)m+=D[c][nb(cc,k)]; int n=ph(cc);
      int S=SS[(t0+t-1)%P][n]; int pv=g[(t0+t-2+P)%P][n]+D[p][cc]; int nx=((R(S+m)-pv)%q+q)%q; int e=nx-g[(t0+t)%P][n]; if(e)w.push_back({cc,(signed char)e});};
    for(int cc:L[c])for(int k=0;k<6;k++)doit(nb(cc,k)); for(int cc:L[p])doit(cc);
    for(int cc:L[p])D[p][cc]=0; L[p].clear(); for(auto&u:w){D[p][u.first]=u.second;L[p].push_back(u.first);} swap(p,c);
    int cnt=max(L[0].size(),L[1].size()); mx=max(mx,cnt); if(cnt>cp)return -t;
  }
  if(out)for(int cc:L[c])out->push_back({(cc>>16)-(c0>>16),((cc>>8)&M)-((c0>>8)&M),(cc&M)-(c0&M),D[c][cc]});
  return L[c].size();}

#include <iostream>
// follow: reads "q N a b c g0 g1"; for all errors prints counts at T/4,T/2,T, and mean signed response moments per slice
int main(int ac,char**av){T=atoi(av[1]);cap=atoi(av[2]);for(int s:{0,1})D[s]=(signed char*)calloc(B*B*B,1);string g0,g1;
 while(cin>>q>>N>>A[0]>>A[1]>>A[2]>>g0>>g1){g.clear();SS.clear();vector<int>a(N),b(N);for(int i=0;i<N;i++)a[i]=g0[i]-'0',b[i]=g1[i]-'0';g={a,b};
  auto sum=[&](vector<int>&c,int n){int S=0;for(int i=0;i<3;i++)S+=c[(n+A[i])%N]+c[(n-A[i]+N)%N];return S;};
  while(1){int t=g.size();vector<int>c(N);for(int n=0;n<N;n++)c[n]=((R(sum(g[t-1],n))-g[t-2][n])%q+q)%q;g.push_back(c);if(g[t-1]==a&&c==b)break;}
  g.pop_back();g.pop_back();P=g.size();for(int t=0;t<P;t++){vector<int>c(N);for(int n=0;n<N;n++)c[n]=sum(g[t],n);SS.push_back(c);}
  printf("q%d N%d a=(%d,%d,%d) %s %s P=%d\n",q,N,A[0],A[1],A[2],g0.c_str(),g1.c_str(),P);
  for(int TT:{T/4,T/2,T}){double Q=0,Cn=0,m[6]={0};int mxx=0,ne=0,big=0;map<int,int>h;
   for(int t0=0;t0<P;t0++)for(int n0=0;n0<N;n0++)for(int dv=1;dv<q;dv++){int mx;vector<array<int,4>>o;int r=run(t0,n0,dv,TT,mx,&o,cap);ne++;if(r<0){big++;continue;}mxx=max(mxx,mx);h[r]++;int e0=((g[t0][n0]+dv)%q)-g[t0][n0];
     Cn+=r;for(auto&e:o){double w=e[3]*(e0>0?1:-1);Q+=w;int k=0;for(int i=0;i<3;i++)for(int j=i;j<3;j++)m[k++]+=w*e[i]*e[j];}}
   printf("  T=%d errors %d over-cap %d maxcount %d meancount %.2f charge %.2f 2nd moments/T^2 xx %.3f xy %.3f xz %.3f yy %.3f yz %.3f zz %.3f | counts",TT,ne,big,mxx,Cn/ne,Q/ne,m[0]/ne/TT/TT,m[1]/ne/TT/TT,m[2]/ne/TT/TT,m[3]/ne/TT/TT,m[4]/ne/TT/TT,m[5]/ne/TT/TT);
   int c=0;for(auto&x:h)if(c++<12)printf(" %d:%d",x.first,x.second);puts("");}}}
