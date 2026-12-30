// random scatterers on a finite guided wire, full 3-D rounded rule (displacement form, no wrap)
#include <bits/stdc++.h>
using namespace std;
const int H=7,X=2*H+1,W0=30,W1=36,W=W0+W1+1; // w from -W0..W1
typedef int16_t I;
struct Fld{ I v[X][X][W+3]; };
static int r4(int p){p=((p%4)+4)%4; return p==0?1:p==2?-1:0;}
static int F7(int n){static int f[7]={1,0,-2,0,2,0,-1}; return n>=0&&n<=6?f[n]:0;}
static int pul(int w,int t,int c){int n=3*w-t+c-2; return ((t&1)?1:-1)*F7(n);}
static inline void step(Fld&a,const Fld&b){ // a <- R(sum b)-a
  for(int x=1;x<X-1;x++)for(int y=1;y<X-1;y++){
    I*A=a.v[x][y];const I*B=b.v[x][y],*p=b.v[x-1][y],*q=b.v[x+1][y],*u=b.v[x][y-1],*d=b.v[x][y+1];
    for(int k=1;k<=W;k++){ I m=B[k-1]+B[k+1]+p[k]+q[k]+u[k]+d[k]+31; A[k]=(I)(((uint16_t)m*21846u)>>16)-10-A[k]; }
  }}
struct C{int x,y,w,s;};
int main(int argc,char**argv){
  uint64_t seed=atoi(argv[1]); double secs=atof(argv[2]); int kmin=atoi(argv[3]),kmax=atoi(argv[4]); int rad=atoi(argv[5]), wl=atoi(argv[6]);
  int gmode=argc>7?atoi(argv[7]):0; // 1: may delete guide cells
  mt19937_64 g(seed); auto T0=chrono::steady_clock::now(); long n=0,ns=0; map<string,long> cnt;
  static Fld a,b,a0,b0;
  set<string> seen;
  int base=gmode; int depth=kmin; int wlo=-6,whi=2; (void)kmax;(void)rad;(void)wl;(void)g;
  int orb[9][2]={{0,0},{1,-1},{1,1},{1,0},{2,0},{2,-2},{2,2},{2,1},{2,-1}};
  struct Op{int o,w,s;}; vector<Op> ops; for(int o=0;o<9;o++)if(o!=3)for(int w=wlo;w<=whi;w++)for(int s:{1,-1,0}){ if(s==0&&o!=1)continue; if(o==1&&s==1)continue; ops.push_back({o,w,s});}
  int NO=ops.size(); long tot=1; for(int i=0;i<depth;i++)tot*=NO; long part=atol(argv[1]);
  fprintf(stderr,"ops %d tot %ld\n",NO,tot);
  for(long id=0;id<tot;id++){ if(chrono::duration<double>(chrono::steady_clock::now()-T0).count()>secs){fprintf(stderr,"stopped at %ld\n",id);break;}
    long idx = part? (long)(((unsigned __int128)id*1000003u+part)%tot):id;
    long q0=idx; int pr=-1; bool good=true; vector<Op> ch0; for(int i=0;i<depth;i++){int j=q0%NO;q0/=NO; if(j<=pr){good=false;break;} pr=j; ch0.push_back(ops[j]);} if(!good)continue;
    n++;
    map<array<int,3>,int> S;
    for(int w=-W0+2;w<=W1-2;w++){S[{1,-1,w}]=1;S[{-1,1,w}]=1;}
    vector<C> add;
    if(base){S[{0,0,0}]=1;S[{1,-1,0}]=0;S[{-1,1,0}]=0;}
    for(auto&o:ch0){int x=orb[o.o][0],y=orb[o.o][1]; add.push_back({x,y,o.w,o.s}); int P[4][2]={{x,y},{y,x},{-y,-x},{-x,-y}}; for(auto&p:P)S[{p[0],p[1],o.w}]=o.s;}
    // static test: for each cell sum of nbr s*r(t-w): amplitude in units, even sector
    // nbr at w+-1 : r(t-w-1) vs r(t-w+1) opposite: amplitude q = S(w-1)... at time t with t-w odd: r(t-w+1)=-r(t-w-1)
    bool ok=true;
    { map<array<int,3>,int> q; // use value at time with t-w-1 = 0 mod 4
      map<array<int,3>,int> q2;
      // transverse nbrs same w: t-w odd -> r(t-w)=0; so transverse nbr has zero there; parity: nbr (x+1) in same sector nonzero when t-w' + (x+y) even
      (void)q;(void)q2; }
    // general: value of oscillator at cell (x,y,w) with sign s: s*r(t-w-x-y ... ) choose phase p = w+x+y mod 4 -> s*r(t-w-(x+y))
    memset(&a,0,sizeof a);memset(&b,0,sizeof b);
    int t=-50; // slices t-1,t  pulse near w ~ -17
    for(auto&e:S){int x=e.first[0],y=e.first[1],w=e.first[2],s=e.second; a.v[x+H][y+H][w+W0+1]=s*r4(t-1-w-x-y); b.v[x+H][y+H][w+W0+1]=s*r4(t-w-x-y);}
    a0=a;b0=b;
    // static check 2 ticks give negation
    step(a,b); swap(a,b); step(a,b); swap(a,b);
    for(size_t i=0;i<sizeof(a)/2&&ok;i++) if(((I*)&a)[i]!=-((I*)&a0)[i]||((I*)&b)[i]!=-((I*)&b0)[i]) ok=false;
    if(!ok) continue;
    ns++;
    a=a0;b=b0;
    for(int w=-W0;w<=W1;w++){a.v[H][H][w+W0+1]+=pul(w,t-1,2);b.v[H][H][w+W0+1]+=pul(w,t,2);}
    int TE=94; // pulse at ~ w=+27 at t=80
    for(;t<TE;t++){step(a,b);swap(a,b);}
    // periodicity 0 mod 4 of reference: t from -50 to 80 : 130 = 2 mod 4 -> negate; adjust one more pair
    for(;(t+50)%4;t++){step(a,b);swap(a,b);}
    // transmitted?
    bool trans=false; int lag=2;
    // topmost |v|=2 in centre column decides lag
    { int kk=-1; for(int k=W;k>=1;k--) if(abs(a.v[H][H][k])==2||abs(b.v[H][H][k])==2){kk=k;break;}
      if(kk>0){int w=kk-1-W0; if(w>=12) for(int c=t-3*w-9;c<=t-3*w+9&&!trans;c++){ bool m=true; for(int u=w-4;u<=W1-2&&m;u++){int qa=pul(u,t-1,c),qb=pul(u,t,c); if(u<w-0){ if((qa||qb)&&(a.v[H][H][u+W0+1]!=qa||b.v[H][H][u+W0+1]!=qb))m=false;} else if(a.v[H][H][u+W0+1]!=qa||b.v[H][H][u+W0+1]!=qb)m=false;} if(m){trans=true;lag=c;} } } }
    bool refl=false; int maxv=0; int diff=0; vector<C> ch; bool simple=true;
    for(int x=0;x<X;x++)for(int y=0;y<X;y++)for(int k=1;k<=W;k++){
      int w=k-1-W0; int da=a.v[x][y][k],db=b.v[x][y][k]; 
      if(trans&&x==H&&y==H){da-=pul(w,t-1,lag);db-=pul(w,t,lag);}
      maxv=max(maxv,max(abs(da),abs(db)));
      int ea=da-a0.v[x][y][k],eb=db-b0.v[x][y][k]; if(ea||eb){diff++; if(ch.size()<40)ch.push_back({x-H,y-H,w,(da?da*r4(t-1-w-(x-H)-(y-H)):db*r4(t-w-(x-H)-(y-H)))});}
    }
    string key=string(trans?"T"+to_string(lag-2):string("-"))+" max"+to_string(min(maxv,9))+" diff"+to_string(diff>12?99:diff);
    cnt[key]++;
    if((maxv<=1&&(diff>0||(lag!=2&&lag!=10&&lag!=18)))||(!trans&&diff<=12)||(diff>0&&diff<=6)){
      string o=key+" |";
      sort(add.begin(),add.end(),[](const C&a,const C&b){return tie(a.x,a.y,a.w)<tie(b.x,b.y,b.w);});
      for(auto&c:add)o+=" ("+to_string(c.x)+","+to_string(c.y)+","+to_string(c.w)+","+to_string(c.s)+")"; o+=" ->";
      for(auto&c:ch)o+=" ("+to_string(c.x)+","+to_string(c.y)+","+to_string(c.w)+","+to_string(c.s)+")";
      if(seen.insert(o).second&&seen.size()<3000) puts(o.c_str());
    }
  }
  fprintf(stderr,"n %ld static %ld\n",n,ns); vector<pair<long,string>> v; for(auto&e:cnt)v.push_back({e.second,e.first}); sort(v.rbegin(),v.rend()); for(size_t i=0;i<v.size()&&i<40;i++)fprintf(stderr,"%ld %s\n",v[i].first,v[i].second.c_str());
}
