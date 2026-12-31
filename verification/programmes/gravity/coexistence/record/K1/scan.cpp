// all backgrounds X_t(r)=g_t(ax+by+cz mod N) (every pair g_0,g_1), true rule mod q; fate of EVERY one-cell error (all phases, all wrong values).
// usage: scan q N T cap [samples seed]   prints class counts and every background in which no error exceeds cap cells up to tick T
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
int main(int ac,char**av){q=atoi(av[1]);N=atoi(av[2]);T=atoi(av[3]);cap=atoi(av[4]);long ns=ac>5?atol(av[5]):0;mt19937_64 rng(ac>6?atoi(av[6]):1);
  for(int s:{0,1})D[s]=(signed char*)calloc(B*B*B,1);
  long tot=1;for(int i=0;i<2*N;i++)tot*=q; map<string,long> cls; long nbg=0; set<string> seen;
  for(A[0]=0;A[0]<=N/2;A[0]++)for(A[1]=A[0];A[1]<=N/2;A[1]++)for(A[2]=A[1];A[2]<=N/2;A[2]++){
    int G=N;for(int i=0;i<3;i++)G=__gcd(G,A[i]); if(G>1)continue;
    long lim=ns?ns:tot; for(long s=0;s<lim;s++){ long u=ns?(long)(rng()%tot):s;
      vector<int>a(N),b(N);long w=u;for(int i=0;i<N;i++){a[i]=w%q;w/=q;}for(int i=0;i<N;i++){b[i]=w%q;w/=q;}
      // canonical: only the smallest among rotations/reflections of the initial pair (time shifts not removed)
      if(!ns){bool ok=true;for(int r=0;r<N&&ok;r++)for(int m:{1,-1}){int cmpv=0;for(int i=2*N-1;i>=0&&!cmpv;i--){int j=i%N;int jj=((m*j+r)%N+N)%N;int o=i>=N?b[j]:a[j],e=i>=N?b[jj]:a[jj];cmpv=e-o;}if(cmpv<0){ok=false;break;}}if(!ok)continue;}
      nbg++; g.clear();SS.clear();g.push_back(a);g.push_back(b);
      auto sum=[&](vector<int>&c,int n){int S=0;for(int i=0;i<3;i++)S+=c[(n+A[i])%N]+c[(n-A[i]+N)%N];return S;};
      const int PC=400; bool full=false; 
      while((int)g.size()<PC+2){int t=g.size();vector<int>c(N);for(int n=0;n<N;n++)c[n]=((R(sum(g[t-1],n))-g[t-2][n])%q+q)%q;g.push_back(c);if(g[t-1]==a&&c==b){full=true;break;}}
      if(!full){cls["period>400"]++;continue;}
      g.pop_back();g.pop_back();P=g.size(); // slices 0..P-1
      for(int t=0;t<P;t++){vector<int>c(N);for(int n=0;n<N;n++)c[n]=sum(g[t],n);SS.push_back(c);}
      // errors: reject fast
      int mxall=0;bool bad=false; double chg=0;double m2[6]={0};long ne=0; map<int,int> cnts; vector<array<int,4>> ends;
      for(int t0=0;t0<P&&!bad;t0++)for(int n0=0;n0<N&&!bad;n0++)for(int dv=1;dv<q;dv++){int mx;vector<array<int,4>>o;int r=run(t0,n0,dv,T,mx,&o);if(r<0){bad=true;break;}mxall=max(mxall,mx);cnts[r]++;ne++;
         double sg=0; for(auto&e:o){ends.push_back(e);} }
      if(bad){cls["some error > cap"]++;continue;}
      // runner directions
      set<array<int,3>> dirs; int far=0; for(auto&e:ends){ int m=max(abs(e[0]),max(abs(e[1]),abs(e[2]))); if(m>T/8){auto sgn=[&](int v){return abs(v)*3>m?(v>0?1:-1):0;};dirs.insert({sgn(e[0]),sgn(e[1]),sgn(e[2])});}else far=1;}
      char k[200];sprintf(k,"contained: max %d cells, %d runner directions%s",mxall<=1?1:mxall<=2?2:mxall<=8?8:mxall<=20?20:mxall<=40?40:cap,(int)dirs.size(),far?", some stay":", ALL LEAVE");cls[k]++;
      if(dirs.size()){string d;for(auto&x:dirs){char z[40];sprintf(z,"(%d%d%d)",x[0],x[1],x[2]);d+=z;}
        char key[300];sprintf(key,"%d%d%d|%s|%d|%d",A[0],A[1],A[2],d.c_str(),mxall,P); if(seen.insert(key).second){printf("q%d N%d a=(%d,%d,%d) P=%d g0=",q,N,A[0],A[1],A[2],P);for(int v:a)printf("%d",v);printf(" g1=");for(int v:b)printf("%d",v);printf(" max=%d %s dirs %s\n",mxall,far?"some-stay":"ALL-LEAVE",d.c_str());fflush(stdout);}}
    }}
  printf("q=%d N=%d backgrounds %ld\n",q,N,nbg);for(auto&c:cls)printf("  %-60s %ld\n",c.first.c_str(),c.second);}
