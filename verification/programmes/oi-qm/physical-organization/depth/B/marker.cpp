#include "raw.hpp"
using namespace raw;
int test(int t,int x,int y,int z,int d){
  int good=0;
  for(int a=0;a<16;a++)for(int b=0;b<8;b++){
    Pair u(a),v(b);
    g.setup(6);closed(a/8,u);second(v);
    auto i=v.j?p(y,x,z):p(x,y,z);
    if(g.row(t)[i]!=3)return 0;
    g.inc(t,i,d);
    for(int s=0;s<=4;s++)g.step(s);
    if(g.row(4)[0]!=3+u.selected())return good;
    int before[6];
    for(int j=0;j<6;j++)before[j]=g.row(3)[2*A+ball[j+1].i];
    for(int q:{9,0,1}){
      if(q!=9)g.set(4,0,q);
      for(int j=0;j<6;j++)g.row(3)[2*A+ball[j+1].i]=before[j];
      // t5 uses all t4 neighbors in radius two. Restore its center after each clamp case.
      auto center=g.row(4)[2*A];
      g.step(5);g.step(6);
      if(g.row(6)[2*A]!=3+(q==9?u.selected():q)*v.selected())return good;
      g.row(4)[2*A]=center;
    }
    good++;
  }
  return good;
}
int main(){
  geometry();
  int best=0,n=0;
  for(int i=0;i<size[4];i++)for(int t:{-2,-1})for(int d=1;d<=7;d++){
    auto [offset,x,y,z]=ball[i];
    int score=test(t,x-1,y,z+1,d);n++;
    if(score>best || score==128){
      printf("index %d t %d marker (%d,%d,%d) offset %d prefix %d\n",n,t,x-1,y,z+1,d,score);
      best=score;
    }
  }
  printf("tried %d best prefix %d\n",n,best);
}
