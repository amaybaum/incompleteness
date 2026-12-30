// own bit-parallel simulator, q=2, a tube of X*Y columns (zero outside), z on 64*W bits
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstring>
#include <algorithm>
#include <string>
typedef uint64_t u; 
template<int W> struct Tube{ int X,Y; std::vector<u> a,b,zr; // a=slice t-1, b=slice t
  Tube(int x,int y):X(x),Y(y),a(x*y*W,0),b(x*y*W,0),zr(W,0){}
  u*A(int x,int y){return &a[(x*Y+y)*W];} const u*B(int x,int y)const{ if(x<0||y<0||x>=X||y>=Y)return &zr[0]; return &b[(x*Y+y)*W];}
  void step(){ for(int x=0;x<X;x++)for(int y=0;y<Y;y++){ u*o=A(x,y); const u*c=B(x,y),*n[4]={B(x+1,y),B(x-1,y),B(x,y+1),B(x,y-1)};
      for(int i=0;i<W;i++){ u up=(c[i]<<1)|(i?c[i-1]>>63:0), dn=(c[i]>>1)|(i+1<W?c[i+1]<<63:0);
        u s1=n[0][i]^n[1][i]^n[2][i], c1=(n[0][i]&n[1][i])|(n[2][i]&(n[0][i]^n[1][i]));
        u s2=n[3][i]^up^dn, c2=(n[3][i]&up)|(dn&(n[3][i]^up));
        u ones=s1^s2, k=s1&s2, twos=c1^c2^k, fours=(c1&c2)|(k&(c1^c2)); // sum=ones+2twos+4fours
        o[i]^=(twos&~fours)|(fours&~twos&~ones); } } // sum 2,3 or 4
    a.swap(b);}
};
