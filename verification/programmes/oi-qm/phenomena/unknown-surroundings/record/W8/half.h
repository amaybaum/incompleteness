// One parity half of the raw rounded rule (q=2): s(r)=X(t,r) for t of the right parity; even and odd cells in turn:
// s(r) ^= [2 <= ones among six neighbours <= 4].  64 cells of x per word; x,y periodic; planes z=-1 and z=NZ are fixed zeros.
#pragma once
#include <cstdint>
#include <vector>
typedef uint64_t u;
static inline void half_step(std::vector<u>&s,int W,int NY,int NZ,long t){const u E=0x5555555555555555ull;size_t P=(size_t)W*NY;
 static std::vector<u> lb,hb;lb.resize(W);hb.resize(W);u*__restrict l=lb.data(),*__restrict h=hb.data();
 for(int z=0;z<NZ;z++){u*S=&s[P*(z+1)];for(int y=0;y<NY;y++){u*__restrict r=S+y*W;const u*n=S+(y+1==NY?0:y+1)*W,*m=S+(y?y-1:NY-1)*W,*up=r+P,*dn=r-P;const u M=((z+y+t)&1)?~E:E;
  l[0]=(r[0]<<1)|(r[W-1]>>63);for(int i=1;i<W;i++)l[i]=(r[i]<<1)|(r[i-1]>>63);
  h[W-1]=(r[W-1]>>1)|(r[0]<<63);for(int i=0;i<W-1;i++)h[i]=(r[i]>>1)|(r[i+1]<<63);
  #pragma GCC ivdep
  for(int i=0;i<W;i++){u A=l[i],B=h[i],C=n[i],D=m[i],F=up[i],G=dn[i];u s1=A^B^C,c1=(A&B)|(C&(A^B)),s2=D^F^G,c2=(D&F)|(G&(D^F)),lo=s1^s2,c3=s1&s2,two=c1^c2^c3,four=(c1&c2)|(c3&(c1^c2));
   r[i]^=((two&~four)|(four&~two&~lo))&M;}}}
}
