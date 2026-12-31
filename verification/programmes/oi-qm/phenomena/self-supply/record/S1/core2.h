// Stripes, marks world, one parity half: x+y+z+t even. Columns N x N, z = bit 0..63.
// mark changes iff n>k or k>=n+3.  Outgoing (transparent) ends in z, checked by the condition on f.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <map>
#include <set>
#include <string>
#include <algorithm>
#include <array>
#include <tuple>
typedef unsigned __int128 u64;
#ifndef NN
#define NN 7
#endif
const int N=NN, W=128; // border columns must stay empty
struct St{ u64 a[N*N], b[N*N]; }; // a: slice t-1, b: slice t
inline bool operator<(const St&p,const St&q){return memcmp(&p,&q,sizeof(St))<0;}
inline bool operator==(const St&p,const St&q){return memcmp(&p,&q,sizeof(St))==0;}
inline int chg(int n,int k){return n>k||k>=n+3;}
struct Sim{
  St s; long t; bool bad; // bad: outgoing ansatz violated or border reached
  int inc; // input column (bottom) or -1
  uint8_t top[2][N*N], bot[2][N*N]; // last outgoing values f(u-1), f(u)
  // values just outside at slice t: top end cell z=64, bottom z=-1
  u64 to[N*N], bo[N*N];
  void init(){memset(this,0,sizeof(*this));inc=-1;lo=li=-1000000;}
  // incoming bit for slice t+1 at z=-1 in column inc
  void step(int inbit){
    u64 c[N*N];
    // outside cells at slice t are to/bo (0/1)
    for(int x=1;x<N-1;x++)for(int y=1;y<N-1;y++){int i=x*N+y;
      u64 v=s.b[i],l=(v<<1)|bo[i],r=(v>>1)|(to[i]<<127);
      u64 n1=l^r,n2=l&r; // n= n1+2 n2
      u64 p=s.b[i-1],q=s.b[i+1],m=s.b[i-N],w=s.b[i+N];
      u64 h1=p^q,c1=p&q,h2=m^w,c2=m&w; u64 k0=h1^h2,cc=h1&h2; // k = k0 +2(c1+c2+cc)
      u64 k1=c1^c2^cc, k2=(c1&c2)|(c1&cc)|(c2&cc);
      // n>k: n=1,k=0 ; n=2,k<=1 ; k>=n+3: n=0,k>=3 ; n=1,k=4
      u64 kz=~(k0|k1|k2), kle1=~(k1|k2), k3=(k0&k1)|k2;
      u64 ch=(n1&kz)|(n2&kle1)|(~(n1|n2)&k3)|(n1&k2);
      c[i]=s.a[i]^ch;
    }
    for(int i=0;i<N*N;i++){int x=i/N,y=i%N;if(x==0||y==0||x==N-1||y==N-1)c[i]=0;}
    u64 nto[N*N],nbo[N*N];
    for(int i=0;i<N*N;i++){nto[i]=s.b[i]>>127;nbo[i]=s.b[i]&1;}
    if(inc>=0){
      if(nbo[inc]){ if(t+1-li<4) bad=true; lo=t+1; }
      if(inbit){ if(t+1-lo<4) bad=true; li=t+1; }
      nbo[inc]|=inbit;
      if(nbo[inc-1]|nbo[inc+1]|nbo[inc-N]|nbo[inc+N]) bad=true;
    }
    // border columns: detect ignition of column next to border
    for(int x=1;x<N-1;x++)for(int y=1;y<N-1;y++)if(x==1||y==1||x==N-2||y==N-2)if(c[x*N+y])bad=true;
    // ansatz check: need f(u+1)^f(u-1)==chg(f(u-1)+f(u+1), sum sides f(u)). to[] = f at slice t ; nto = slice t+1
    for(int x=1;x<N-1;x++)for(int y=1;y<N-1;y++){int i=x*N+y;
      int k=to[i-1]+to[i+1]+to[i-N]+to[i+N]; int a=pt[i],b=nto[i];
      if((a^b)!=chg(a+b,k))bad=true;
      if(inc<0||(i!=inc)){ k=bo[i-1]+bo[i+1]+bo[i-N]+bo[i+N]; a=pb[i];b=nbo[i];
        if(inc>=0&&(i==inc-1||i==inc+1||i==inc-N||i==inc+N)){} else
        if((a^b)!=chg(a+b,k))bad=true;}
    }
    memcpy(pt,to,sizeof to);memcpy(pb,bo,sizeof bo);
    memcpy(to,nto,sizeof to);memcpy(bo,nbo,sizeof bo);
    memcpy(s.a,s.b,sizeof c);memcpy(s.b,c,sizeof c);t++;
  }
  u64 pt[N*N],pb[N*N]; bool okIn; long lo,li;
};
