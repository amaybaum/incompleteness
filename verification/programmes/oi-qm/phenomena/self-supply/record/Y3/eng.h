// own engine: marks on stripes; toggle iff mz-ms>=1 or ms-mz>=3.  G x G columns, W words along z
#include <cstdio>
#include <cstdint>
#include <cstring>
#include <cstdlib>
#include <vector>
#include <array>
#include <set>
#include <map>
#include <random>
#include <algorithm>
#include <string>
typedef uint64_t u; 
template<int G,int W> struct S{ static const int ZB=32*W; u a[G*G][W],b[G*G][W]; int t; // a older, b newer = slice t
  void clr(){memset(this,0,sizeof *this);}
  static bool g(const u*r,int z){z+=ZB;return r[z>>6]>>(z&63)&1;} static void f(u*r,int z){z+=ZB;r[z>>6]^=1ull<<(z&63);}
  void step(const uint8_t*act=0){ static u n[G*G][W]; static const u Z[W]={0};
    for(int i=0;i<G*G;i++){ if(act&&!act[i]){memset(n[i],0,sizeof n[i]);continue;}
      int x=i/G,y=i%G;const u*p=y?b[i-1]:Z,*q=y<G-1?b[i+1]:Z,*m=x?b[i-G]:Z,*w=x<G-1?b[i+G]:Z,*v=b[i];u L[W],R[W];
      L[0]=v[0]<<1;for(int j=1;j<W;j++)L[j]=v[j]<<1|v[j-1]>>63; R[W-1]=v[W-1]>>1;for(int j=0;j<W-1;j++)R[j]=v[j]>>1|v[j+1]<<63;
      for(int j=0;j<W;j++){u h1=p[j]^q[j],c1=p[j]&q[j],h2=m[j]^w[j],c2=m[j]&w[j],k=h1&h2;
        u s0=h1^h2, s2=c1&c2, s1=(c1^c2)|k; // k with c1/c2 excl: h1&c1=0 ; k->2 ; count=s0+2 s1+4 s2, c1^c2=1&s0 -> 3
        u z1=L[j]^R[j],z2=L[j]&R[j];
        u ge3=(s0&s1)|s2; u e=(~(z1|z2)&ge3)|(z1&(~(s0|s1|s2)|s2))|(z2&~(s1|s2));
        n[i][j]=a[i][j]^e; } }
    memcpy(a,b,sizeof a);memcpy(b,n,sizeof b);t++; } };
