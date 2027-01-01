#include "raw.hpp"
#include <map>
using namespace raw;
void extension(){
  for(int base:{-1,1})for(int dir:{1,-1}){
    int count=0,err[3]={},n=0,bad[3]={};
    for(int h:{0,1})for(int v=0;v<512;v++){
      g.setup(8);
      closed(h,Pair(v));
      for(int j:{1,2}){
        auto u=Pair(v>>(3*j));
        int r=(j==1?1:dir);
        for(int m:{0,1})g.set(-2,2*j*A-2*r*ax[m],(j==1?-1:1)*u.d[m]);
        g.set(-2,p(r,r,2*j),j==1?1:base);
        g.set(-2,p(r*(u.j?1:3),r*(u.j?3:1),2*j),4);
      }
      int z=1;
      bool wrong=false;
      for(int t=0;t<=8;t++){
        g.step(t);
        if(t>=4 && t%2==0){
          int i=t/2-2;
          z*=Pair(v>>(3*i)).selected();
          int x=g.row(t)[2*i*A];
          bad[i]+=x!=3 && x!=4;
          err[i]+=x!=3+z;
          wrong|=x!=3+z;
        }
      }
      count+=wrong;n++;
    }
    printf("stage3 direction %d compensator %d errors %d/%d by stage %d %d %d invalid %d %d %d\n",dir,base,count,n,err[0],err[1],err[2],bad[0],bad[1],bad[2]);
  }
}
void checkCollision(){
  for(int r:{1,-1}){
    std::map<std::array<int,4>,int> hist;
    for(int a=0;a<16;a++)for(int b=0;b<16;b++){
      g.setup(5,2);
      Pair u(a),v(b);
      closed(a/8,u);
      // independently coded second launch in coordinates of its local axes
      g.set(-2,6*A,2);
      g.set(-2,4*A+2*r*ax[v.j],-3);
      for(int i:{0,1}){
        g.set(-2,2*A+2*r*ax[i],v.d[i]);
        g.set(-2,3*A+r*(ax[0]+ax[1]+ax[i]),-1);
        g.set(-1,4*A-r*ax[i],-1);
      }
      g.set(-1,3*A,b/8);
      for(int t=0;t<=4;t++)g.step(t);
      auto z=g.row(4);
      assert(z[0]==3+u.selected() && z[2*A]==3+v.selected());
      int extra=z[A+1]+z[A-1]+z[A-W]+z[A+W]-12;
      int old=g.row(3)[A]-3;
      g.step(5);
      int error=g.row(5)[A]-3-u.selected()*v.selected();
      hist[{old,extra,u.selected()+v.selected(),error}]++;
    }
    for(auto [x,n]:hist)printf("cross dir %d prev %d side %d inputs %d error %d: %d\n",r,x[0],x[1],x[2],x[3],n);
  }
}
int main(){geometry();extension();checkCollision();}
