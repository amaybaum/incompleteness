// Own re-test of the scan (O2). q=2, raw rule, one parity half. Cells with (x+y+z+t) even are updated at tick t.
// Backgrounds: all states on Z^3/L, L even sublattice of index V given by Hermite form. usage: rescan V maxpat seed mode
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
int V; struct Lat{int a,b,c,d,e,f;} L;
static inline int fd(int p,int q){int r=p/q;return p%q<0?r-1:r;}
int cid(int x,int y,int z){int k=fd(z,L.f);z-=k*L.f;x-=k*L.d;y-=k*L.e;k=fd(y,L.c);y-=k*L.c;x-=k*L.b;x-=L.a*fd(x,L.a);return (z*L.c+y)*L.a+x;}
const int N[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
int nb[64][6],par[64],rep[64][3];
// history: val[t] holds for every cell the most recent value after tick t (cells of parity t are updated at t)
vector<unsigned> H; int P; // bits, H[t] t=0..P-1, P even
bool period(unsigned s,int maxP){ H.clear(); unsigned c=s;H.push_back(c); // s: state after tick 1 say (odd just updated), label tick 1->index0
  for(int t=1;t<=maxP;t++){int p=(t+1)&1; unsigned n=c; for(int i=0;i<V;i++)if(par[i]==p){int S=0;for(int k=0;k<6;k++)S+=c>>nb[i][k]&1; int r=((S+1)/3)&1; if(r)n^=1u<<i;} // new = r - old
    c=n; if(!(t&1)&&c==s){P=t;return true;} H.push_back(c);} return false;}
// index t of H corresponds to update parity (t+1)&1 at tick t (t>=1)
struct Hash{ static const int M=1<<17; vector<ll> key; vector<char> v; vector<int> used; Hash():key(M,-1),v(M,0){}
  int slot(ll k){unsigned long long h=(unsigned long long)k*0x9E3779B97F4A7C15ull; int i=h>>47; while(key[i]!=-1&&key[i]!=k)i=(i+1)&(M-1); return i;}
  char get(ll k){int i=slot(k);return key[i]==k?v[i]:0;}
  void set(ll k,char c){int i=slot(k);if(key[i]==-1){key[i]=k;used.push_back(i);}v[i]=c;}
  void clear(){for(int i:used){key[i]=-1;v[i]=0;}used.clear();}
} D;
static inline ll K(int x,int y,int z){return ((ll)(x+2000)<<24)|((ll)(y+2000)<<12)|(z+2000);}
static inline void U(ll k,int&x,int&y,int&z){z=(k&4095)-2000;y=((k>>12)&4095)-2000;x=(k>>24)-2000;}
struct Err{int t,x,y,z;};
int sim(vector<Err> er,int T,int cap,vector<int>&cn,vector<int>*rc=nullptr){ // cn[n]= wrong cells after n ticks from first error (both parities' latest state)
  cn.clear();D.clear();int t0=1e9;for(auto&e:er)t0=min(t0,e.t);vector<ll> act,cand; int ox=er[0].x,oy=er[0].y,oz=er[0].z,far=0;
  for(int t=t0;t<=t0+T;t++){int p=(t+1)&1; cand.clear();
    for(ll k:act){int x,y,z;U(k,x,y,z);if(((x+y+z)&1)==p)cand.push_back(k);else for(auto&n:N)cand.push_back(K(x+n[0],y+n[1],z+n[2]));}
    sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());
    unsigned B=H[((t-1)%P+P)%P]; vector<pair<ll,char>> up;
    for(ll k:cand){int x,y,z;U(k,x,y,z);int S=0,S0=0;for(auto&n:N){int b=B>>cid(x+n[0],y+n[1],z+n[2])&1;S0+=b;S+=b^D.get(K(x+n[0],y+n[1],z+n[2]));}
      int f=(((S+1)/3)^((S0+1)/3))&1; char o=D.get(k),w=o^f; if(w!=o)up.push_back({k,w});}
    for(auto&u:up)D.set(u.first,u.second);
    for(auto&e:er)if(e.t==t){ll k=K(e.x,e.y,e.z);D.set(k,D.get(k)^1);cand.push_back(k);}
    for(ll k:cand)act.push_back(k); sort(act.begin(),act.end());act.erase(unique(act.begin(),act.end()),act.end());
    size_t m=0;for(ll k:act)if(D.get(k))act[m++]=k;act.resize(m); cn.push_back(m);
    int fr=0;for(ll k:act){int x,y,z;U(k,x,y,z);fr=max(fr,max(abs(x-ox),max(abs(y-oy),abs(z-oz))));} far=max(far,fr); if(rc)rc->push_back(fr);
    if((int)m>cap)return -1; if(D.used.size()>100000){return -1;}}
  return far;}
int mx(const vector<int>&c,int a,int b){int r=0;for(int i=a;i<b&&i<(int)c.size();i++)r=max(r,c[i]);return r;}
int main0(int ac,char**av){V=atoi(av[1]);int want=atoi(av[2]);mt19937_64 rng(atoi(av[3]));double tl=atof(av[4]); auto T0=clock();
  vector<Lat> ls;for(int a=2;a<=V;a+=2)if(V%a==0)for(int c=1;c<=V/a;c++)if(V/a%c==0){int f=V/a/c;for(int b=0;b<a;b++)for(int d=0;d<a;d++)for(int e=0;e<c;e++)if((b+c)%2==0&&(d+e+f)%2==0)ls.push_back({a,b,c,d,e,f});}
  shuffle(ls.begin(),ls.end(),rng); struct Pat{Lat l;unsigned s;}; vector<Pat> good; ll nh=0,ns=0,npat=0; int nl=0; long sums[2]={0,0};
  for(auto&l:ls){ if(!want?false:(clock()-T0)/1e6>tl/2)break; nl++; L=l;for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=cid(x,y,z);rep[i][0]=x;rep[i][1]=y;rep[i][2]=z;par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=cid(x+N[k][0],y+N[k][1],z+N[k][2]);}
    vector<bool> vis(1u<<V); for(unsigned s=0;s<(1u<<V);s++){ if(vis[s])continue; if(!period(s,64))continue; for(int t=0;t<P;t+=2)vis[H[t]]=1; npat++;
      bool ok=true,sg=false; vector<int> cn; for(int t=1;t<=P&&ok;t++)for(int i=0;i<V&&ok;i++)if(par[i]==((t+1)&1)){int r=sim({{t,rep[i][0],rep[i][1],rep[i][2]}},20,14,cn); if(r<0)ok=false;}
      for(int t=1;t<=P&&ok;t++)for(int i=0;i<V&&ok;i++)if(par[i]==((t+1)&1)){int r=sim({{t,rep[i][0],rep[i][1],rep[i][2]}},120,40,cn); if(r<0||mx(cn,90,121)>mx(cn,20,60)+2)ok=false; if(r>30)sg=true;}
      if(!ok)continue; nh++; if(!sg)continue; ns++; good.push_back({l,s}); }}
  printf("V %d: lattices %d/%zu, periodic patterns %lld, singles harmless (120 ticks) %lld, of these with travelling single error %lld; %.0fs\n",V,nl,ls.size(),npat,nh,ns,(clock()-T0)/1e6);fflush(stdout);
  shuffle(good.begin(),good.end(),rng); int tested=0,found=0,bal=0; ll kp=0,kg=0,stop=0,late=0;
  for(auto&g:good){ if(tested>=want||(clock()-T0)/1e6>tl)break; tested++; L=g.l;for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=cid(x,y,z);rep[i][0]=x;rep[i][1]=y;rep[i][2]=z;par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=cid(x+N[k][0],y+N[k][1],z+N[k][2]);}
    period(g.s,64); bool b=true; for(int t=1;t<=P;t++)for(int i=0;i<V;i++)if(par[i]==((t+1)&1)){int S=0;for(int k=0;k<6;k++)S+=H[t-1]>>nb[i][k]&1;if(S<2||S>4)b=false;} bal+=b;
    bool fnd=false; vector<int> cn; int g75=0; for(int n=0;n<6000&&(n<150||!fnd);n++){int i=rng()%V,t=1+rng()%(P/2)*2-(par[i]?1:0)+ (0); if(t<1)t+=P; if(par[i]!=((t+1)&1))t++; int dx=(int)(rng()%9)-4,dy=(int)(rng()%9)-4,dz=(int)(rng()%9)-4,dt=rng()%10; if(abs(dx)+abs(dy)+abs(dz)>4||((dx+dy+dz+dt)&1)||(!dt&&!dx&&!dy&&!dz)){n--;continue;}
      vector<Err> er={{t,rep[i][0],rep[i][1],rep[i][2]},{t+dt,rep[i][0]+dx,rep[i][1]+dy,rep[i][2]+dz}}; kp++; int r=sim(er,75,60,cn); bool gr=r<0||mx(cn,60,76)>mx(cn,25,38)+4; 
      r=sim(er,400,2500,cn); bool g4=r<0||mx(cn,340,401)>mx(cn,150,210)+8; if(gr){kg++; if(!g4)stop++;} else if(g4)late++; if(g4)fnd=true; }
    if(fnd)found++; else {printf("NO GROWING PAIR: %d %d %d %d %d %d s=%u P=%d\n",L.a,L.b,L.c,L.d,L.e,L.f,g.s,P);fflush(stdout);} }
  printf("  sample %d patterns (balanced %d): with a pair growing to 400 ticks %d; pairs %lld, growing at 75: %lld, of these stopped by 400: %lld, only growing later: %lld; %.0fs\n",tested,bal,found,kp,kg,stop,late,(clock()-T0)/1e6);
}

int main(int ac,char**av){ // V a b c d e f bits : reach and count of all single errors
 V=atoi(av[1]);L={atoi(av[2]),atoi(av[3]),atoi(av[4]),atoi(av[5]),atoi(av[6]),atoi(av[7])};unsigned s=strtoul(av[8],0,10);int T=atoi(av[9]);
 for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=cid(x,y,z);rep[i][0]=x;rep[i][1]=y;rep[i][2]=z;par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=cid(x+N[k][0],y+N[k][1],z+N[k][2]);}
 printf("period %d\n",period(s,64)?P:-1); vector<int> cn,rc; for(int t=1;t<=P;t++)for(int i=0;i<V;i++)if(par[i]==((t+1)&1)){rc.clear();int r=sim({{t,rep[i][0],rep[i][1],rep[i][2]}},T,900,cn,&rc);printf("t%d cell %d: far %d; count",t,i,r);for(int k=0;k<(int)cn.size();k+=T/10)printf(" %d(%d)",cn[k],rc[k]);
   int hh=0;for(int t2=0;t2<1;t2++){}
   printf(" | last:");int q=0;for(int u:D.used)if(D.v[u]&&q++<6){int x,y,z;U(D.key[u],x,y,z);printf(" (%d,%d,%d)",x-rep[i][0],y-rep[i][1],z-rep[i][2]);}puts("");}}
