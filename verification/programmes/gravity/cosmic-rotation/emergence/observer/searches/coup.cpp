// random scatterers on a finite guided wire, full 3-D rounded rule (displacement form, no wrap)
#include <bits/stdc++.h>
using namespace std;
const int SG=1; static int LL=3; static int dl[3]={DL}; const int H=7,X=2*H+1,W0=30,W1=36,W=W0+W1+1; // w from -W0..W1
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
  while(chrono::duration<double>(chrono::steady_clock::now()-T0).count()<secs){
    n++;
    map<array<int,3>,int> S; // oscillators
    for(int w=-W0+2;w<=W1-2;w++){S[{0,-1,w}]=SG;S[{-2,1,w}]=SG;S[{2,1,w}]=SG;}
    int del=dl[g()%3];
    int k=kmin+g()%(kmax-kmin+1); vector<C> add;
    for(int i=0;i<k;i++){int x=(int)(g()%(2*rad+1))-rad,y=(int)(g()%(2*rad+1))-rad,w=g()%wl; int s=g()%3; 
      s = s==2?0:(s?1:-1); if(!gmode&&s==0)s=1; add.push_back({x,y,w,s}); S[{x,y,w}]=s;}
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
    for(int w=-W0;w<=W1;w++){a.v[H-1][H][w+W0+1]+=pul(w,t-1,LL);b.v[H-1][H][w+W0+1]+=pul(w,t,LL);a.v[H+1][H][w+W0+1]+=pul(w,t-1,LL+del);b.v[H+1][H][w+W0+1]+=pul(w,t,LL+del);}
    int TE=94; // pulse at ~ w=+27 at t=80
    for(;t<TE;t++){step(a,b);swap(a,b);}
    // periodicity 0 mod 4 of reference: t from -50 to 80 : 130 = 2 mod 4 -> negate; adjust one more pair
    for(;(t+50)%4;t++){step(a,b);swap(a,b);}
    // transmitted?
    bool trans=true; int lag=0; int lg[2]={-99,-99};
    for(int q=0;q<2;q++){int xc=H-1+2*q; int kk=-1; for(int k=W;k>=1;k--) if(abs(a.v[xc][H][k])==2||abs(b.v[xc][H][k])==2){kk=k;break;}
      bool got=false; if(kk>0){int w=kk-1-W0; if(w>=8) for(int c=t-3*w-9;c<=t-3*w+9&&!got;c++){ bool m=true; int nn=0; for(int u=-W0;u<=W1-2&&m;u++){int qa=pul(u,t-1,c),qb=pul(u,t,c); nn+=(qa!=0)+(qb!=0); if((qa||qb)&&(a.v[xc][H][u+W0+1]!=qa||b.v[xc][H][u+W0+1]!=qb))m=false;} if(m&&nn>=3){got=true;lg[q]=c-LL-(q?del:0);} } } trans&=got; }
    bool refl=false; int maxv=0; int diff=0; vector<C> ch; bool simple=true;
    for(int x=0;x<X;x++)for(int y=0;y<X;y++)for(int k=1;k<=W;k++){
      int w=k-1-W0; int da=a.v[x][y][k],db=b.v[x][y][k]; 
      if(trans&&y==H&&(x==H-1||x==H+1)){int c=LL+(x==H-1?lg[0]:del+lg[1]);da-=pul(w,t-1,c);db-=pul(w,t,c);}
      maxv=max(maxv,max(abs(da),abs(db)));
      int ea=da-a0.v[x][y][k],eb=db-b0.v[x][y][k]; if(ea||eb){diff++; if(ch.size()<40)ch.push_back({x-H,y-H,w,(da?da*r4(t-1-w-(x-H)-(y-H)):db*r4(t-w-(x-H)-(y-H)))});}
    }
    string key="d"+to_string(del)+" "+string(trans?"T"+to_string(lg[0])+","+to_string(lg[1]):string("-"))+" max"+to_string(min(maxv,9))+" diff"+to_string(diff>12?99:diff);
    cnt[key]++;
    if(maxv<=1&&trans){
      string o=key+" |";
      sort(add.begin(),add.end(),[](const C&a,const C&b){return tie(a.x,a.y,a.w)<tie(b.x,b.y,b.w);});
      for(auto&c:add)o+=" ("+to_string(c.x)+","+to_string(c.y)+","+to_string(c.w)+","+to_string(c.s)+")"; o+=" ->";
      for(auto&c:ch)o+=" ("+to_string(c.x)+","+to_string(c.y)+","+to_string(c.w)+","+to_string(c.s)+")";
      if(seen.insert(o).second&&seen.size()<400) puts(o.c_str());
    }
  }
  fprintf(stderr,"n %ld static %ld\n",n,ns); vector<pair<long,string>> v; for(auto&e:cnt)v.push_back({e.second,e.first}); sort(v.rbegin(),v.rend()); for(size_t i=0;i<v.size()&&i<40;i++)fprintf(stderr,"%ld %s\n",v[i].first,v[i].second.c_str());
}
