#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>

namespace raw {
// Dense raw fields with a fixed stencil. The domain at each step is the
// inclusive L1 ball of points that can still affect the final read.
constexpr int W = 43, A = W*W, N = W*A, mid = N/2;
constexpr int p(int x, int y, int z) { return x + y*W + z*A; }
constexpr int O = 0, P = p(0,0,-2), C = p(0,0,-1);
constexpr int ax[2]={-1,-W};
struct Cell { int i,x,y,z; };
inline Cell ball[N];
inline int size[17];
inline void geometry() {
  int q=0;
  for(int r=0;r<=16;r++){
    for(int z=-r;z<=r;z++) for(int y=-r;y<=r;y++) for(int x=-r;x<=r;x++)
      if(std::abs(x)+std::abs(y)+std::abs(z)==r) ball[q++] = {p(x,y,z),x,y,z};
    size[r] = q;
  }
}
struct Grid {
  uint8_t raw[2][N];
  int target, last, extra;
  uint8_t *row(int t) {return raw[(t+2)%2]+mid;}
  void setup(int end, int padding=0) {
    last=end;
    target=p(0,0,end-4);
    extra=padding;
    int r=end+1+extra;
    assert(end>=4 && r<=16 && end-4+r<W/2);
    for(int t=-2;t<0;t++) {
      auto a=row(t)+target;
      for(int j=0;j<size[r];j++) a[ball[j].i]=3;
    }
  }
  void inc(int t,int i,int d) {
    row(t)[i]= (row(t)[i]+8+d)%8;
  }
  void set(int t,int i,int d) {
    row(t)[i]= (3+d+8)%8;
  }
  void step(int t) {
    auto a=row(t)+target;
    const auto b=row(t-1)+target;
    for(int q=0;q<size[last-t+extra];q++){
      const int i=ball[q].i;
      int s=b[i-1]+b[i+1]+b[i-W]+b[i+W]+b[i-A]+b[i+A];
      a[i]=((s+1)/3+8-a[i])%8;
    }
  }
};
inline Grid g{};
struct Pair {
  int d[2],j;
  Pair(int v=0):d{(v/4)%2,(v/2)%2},j(v%2){}
  int selected() const {return d[j];}
};
inline void closed(int h,Pair u) {
  // Independently specified programmed arrival on the two launch slices.
  g.set(-2,p(0,0,-4),2);
  g.set(-2,p(-2,0,0),u.d[0]);
  g.set(-2,p(0,-2,0),u.d[1]);
  g.set(-2,u.j?p(0,-2,-2):p(-2,0,-2),-3);
  g.set(-2,p(-2,-1,-1),-1);
  g.set(-2,p(-1,-2,-1),-1);
  g.set(-1,p(0,0,-1),h);
  g.set(-1,p(1,0,-2),-1);
  g.set(-1,p(0,1,-2),-1);
}
inline void second(Pair v) {
  g.set(-2,p(-2,0,2),-v.d[0]);
  g.set(-2,p(0,-2,2),-v.d[1]);
}
}
