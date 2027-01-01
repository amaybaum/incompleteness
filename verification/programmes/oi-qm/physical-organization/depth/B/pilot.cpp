#include "raw.hpp"
using namespace raw;
int main(){
  geometry();
  for(int k=0;k<=2;k++) for(int fix:{9,0,1}){
    int f=0,b=0,z=0,count=0;
    for(int h:{0,1})for(int a=0;a<8;a++)for(int r=0;r<(k?8:2);r++){
      Pair u(a),v(r);
      g.setup(6);
      closed(h,u);
      if(k)second(v);
      if(k==1)g.set(-2,A+ax[v.j],-1);
      if(!k)g.set(-2,2*A-2,-r);
      int first=0;
      for(int t=0;t<=6;t++){
        g.step(t);
        if(t==4){
          first=g.row(4)[O]-3;
          if(fix!=9)g.set(4,O,fix);
          if(k==2)g.set(4,A+ax[v.j],1);
        }
      }
      int expected=(fix==9?u.selected():fix)*(k?v.selected():r);
      int answer=g.row(6)[2*A]-3;
      f+=first!=u.selected();
      b+=answer!=expected;
      z+=answer!=0 && answer!=1;
      count++;
    }
    printf("type %d fix %d first %d second %d invalid %d of %d\n",k,fix,f,b,z,count);
  }
}
