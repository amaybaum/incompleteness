#include "raw.hpp"
using namespace raw;
void reflect(int k,int h,Pair u) {
  auto add=[k](int x,int y,int z,int d){g.inc(-2,p(k*x,k*y,2-z),d);};
  add(0,0,-4,2);
  add(-2,0,0,u.d[0]);add(0,-2,0,u.d[1]);
  add(u.j?0:-2,u.j?-2:0,-2,-3);
  add(-2,-1,-1,-1);add(-1,-2,-1,-1);
  g.inc(-1,p(0,0,3),h);
  g.inc(-1,p(k,0,4),-1);g.inc(-1,p(0,k,4),-1);
}
int main(){
  geometry();
  for(int k:{0,-1,1})for(int fix:{9,0,1,2,3}){
    int l=0,r=0,b=0,bad=0,n=0;
    for(int a=0;a<16;a++)for(int d=0;d<(k?16:2);d++){
      Pair u(a),v(d);
      int x=u.selected(),y=k?v.selected():d;
      g.setup(5);
      closed(a/8,u);
      if(k)reflect(k,d/8,v);else g.set(-2,2*A,-d);
      for(int t=0;t<=4;t++)g.step(t);
      l+=g.row(4)[O]!=3+x; r+=g.row(4)[2*A]!=3+y;
      if(fix<2){g.set(4,O,fix);x=fix;}
      if(fix==2 || fix==3){g.set(4,2*A,fix-2);y=fix-2;}
      g.step(5);
      int out=g.row(5)[A];
      b+=out!=3+x*y;
      bad+=out!=3 && out!=4;
      n++;
    }
    printf("orientation %d fix %d errors left %d right %d AND %d invalid %d / %d\n",k,fix,l,r,b,bad,n);
  }
}
