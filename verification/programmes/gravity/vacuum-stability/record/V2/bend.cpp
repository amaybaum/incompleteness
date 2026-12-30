// Search for a corner that passes a signal, q=2, one sublattice. Two idle rods at right angles meet in a patch; every filling of the patch is tried.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstdlib>
#include <cstring>
#include <algorithm>
#include <random>
using namespace std; typedef uint64_t u; 
static inline u f6(u a,u b,u c,u d,u e,u g){ u s1=a^b^c,c1=(a&b)|(c&(a^b)); u s2=d^e^g,c2=(d&e)|(g&(d^e)); u o=s1^s2,k=s1&s2; u t=c1^c2^k, h=(c1&c2)|(k&(c1^c2)); return (t&~h)|(h&~t&~o);}
int NX,NY,NZ; 
int val(int t,int n){return ((t+n)%3+3)%3==2?0:1;}
int main(int c,char**v){
  int px=atoi(v[1]),py=atoi(v[2]),pz=atoi(v[3]),n=atoi(v[4]); long lim=c>5?atol(v[5]):0; // patch size, arm length, random sample if lim>0
  // grid coordinates offset 1. patch x 0..px-1, y 0..py-1, z 0..pz-1. arm1 at (0,0,-1-j), arm2 at (px+j,0,z2)
  long found=0,quiet=0,tried=0; mt19937_64 rng(5);
  for(int z2=0;z2<pz;z2++)for(int x1=0;x1<px;x1++){
  NX=px+n+2;NY=py+2;NZ=pz+n+2; int N=NX*NY*NZ; auto id=[&](int x,int y,int z){return ((x+1)*NY+(y+1))*NZ+(z+n+1);};
  vector<int> P;for(int x=0;x<px;x++)for(int y=0;y<py;y++)for(int z=0;z<pz;z++)P.push_back(id(x,y,z)); int np=P.size();
  vector<int> upd[2];for(int x=0;x<px+n;x++)for(int y=0;y<py;y++)for(int z=-n;z<pz;z++)upd[(x+y+z+64)&1].push_back(id(x,y,z));
  int sy=NZ,sx=NY*NZ;
  static const u pat[6]={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};
  for(int ph1=0;ph1<3;ph1++)for(int ph2=0;ph2<3;ph2++)for(int par=0;par<2;par++){
    long nb=1l<<max(0,np-6); long loops=lim?lim:nb;
    for(long k=0;k<loops;k++){ long kk=k; vector<u> rnd; if(lim){rnd.resize(np);for(auto&r:rnd)r=rng();}
      tried+=64; u ok=~0ull; vector<u> end[2]; u diffarm=0; bool dead=false;
      for(int A=0;A<2&&!dead;A++){
        vector<u> s(N,0);
        auto arm=[&](int d,int len,int ph,int A,int cellpar){ // cell d from far end; its last update time tt in {0,-1}: parity par at time 0
          int tt=(cellpar==par)?0:-1; if(d==0)return 1; return val(tt+ph,(A&&d<=2)?1:0);};
        for(int j=0;j<n;j++){int d=n-1-j; s[id(x1,0,-1-j)]=arm(d,n,ph1,A,(x1+(-1-j)+64)&1)?~0ull:0; s[id(px+j,0,z2)]=arm(d,n,ph2,0,(px+j+z2)&1)?~0ull:0;}
        for(int i=0;i<np;i++)s[P[i]]=lim?rnd[i]:(i<6?pat[i]:((kk>>(i-6))&1?~0ull:0));
        int T=6*n+12; 
        for(int t=1;t<=T;t++){ for(int i:upd[(par+t)&1]) s[i]^=f6(s[i-1],s[i+1],s[i-sy],s[i+sy],s[i-sx],s[i+sx]);
          if(!A){ // idle arms must stay idle at distance >=4 from the patch
            for(int j=4;j<n-1;j++){ int cp=(px+j+z2)&1; if(cp==((par+t)&1)) ok&=~(s[id(px+j,0,z2)]^(val(t+ph2,0)?~0ull:0)); cp=(x1-1-j+64)&1; if(cp==((par+t)&1)) ok&=~(s[id(x1,0,-1-j)]^(val(t+ph1,0)?~0ull:0)); }
            if(!ok){dead=true;break;} }
          else for(int j=n-3;j<n-1;j++) diffarm|= ((px+j+z2)&1)==((par+t)&1) ? s[id(px+j,0,z2)]^(val(t+ph2,0)?~0ull:0):0;
        }
      }
      quiet+=__builtin_popcountll(ok); if(dead)continue; u g=ok&diffarm; if(g){ if(found<12){int l=__builtin_ctzll(g); printf("found z2=%d x1=%d ph1=%d ph2=%d par=%d patch=",z2,x1,ph1,ph2,par); for(int i=0;i<np;i++)printf("%d",(int)(((lim?rnd[i]:(i<6?pat[i]:((kk>>(i-6))&1?~0ull:0)))>>l)&1)); puts("");} found+=__builtin_popcountll(g);} 
    }}}
  printf("bend patch %dx%dx%d arm %d %s: fillings tried %ld, arms stay idle %ld, signal turns the corner %ld\n",px,py,pz,n,lim?"random":"exhaustive",tried,quiet,found);
}
