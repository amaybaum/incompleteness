#include "raw.hpp"
#include <map>
using namespace raw;
enum Trial {LIVE, PRE, CLOSED, OLDER, CLOSEDLATE, OLDERPRE};
struct Control {
  int clamp=9, remove=0;
  int time=-2, site=0, delta=0, link=9;
};
struct Readings {
  int at[11]={};
  int replies[4]={};
  bool operator==(const Readings&) const=default;
};
Readings run(Trial trial,int h,int n,int word,Control c={},int padding=0){
  Readings r;
  int end=2+2*n;
  g.setup(end,padding);
  Pair a[4];
  for(int i=0;i<n;i++)a[i]=Pair(word>>(3*i));
  bool isclosed=trial==CLOSED || trial==CLOSEDLATE;
  if(isclosed) closed(h,a[0]);
  else {
    if(c.remove!=5)g.set(-2,p(0,0,-4),2);
    g.set(-1,C,h);
    if(c.remove!=1 && c.remove!=3)g.set(-1,P-1,-1);
    if(c.remove!=2 && c.remove!=3)g.set(-1,c.remove==4?p(0,-6,0):P+1,-1);
  }
  if(c.delta)g.inc(c.time,c.site,c.delta);
  if(trial==PRE || trial==CLOSED || trial==OLDERPRE){
    for(int j= (trial==PRE ? 0:1);j<n;j++)
      for(int i=0;i<2;i++)g.inc(-2,2*j*A+2*ax[i],(j%2?-1:1)*a[j].d[i]);
  }
  for(int t=0;t<=end;t++){
    g.step(t);
    auto b=g.row(t);
    if(!t){
      r.at[0]=b[P];
      if(c.clamp!=9)g.set(t,P,c.clamp);
    }
    if(t==1)r.at[1]=b[C];
    if(t>=4 && !(t%2)){
      int k=t/2-2;
      r.replies[k]=b[2*k*A];
      if(!k && c.link!=9)g.set(t,O,c.link);
    }
    for(int k=0;k<n;k++){
      if(!k && isclosed)continue;
      int z=2*k*A;
      if(t==2*k && trial==LIVE){
        for(int i=0;i<2;i++)g.inc(t,z+2*ax[i],-a[k].d[i]);
      }
      if(t==2*k+1 && (trial==OLDER || trial==CLOSEDLATE || (!k && trial==OLDERPRE)))
        for(int i=0;i<2;i++)g.inc(t,z+3*ax[i],2*a[k].d[i]);
      if(t==2*k+2)g.inc(t,z+C+ax[a[k].j],1);
    }
    if(t==2){
      int d=2;
      for(int pos:{P,-2,-2*W,C-1,C-W})r.at[d++]=b[pos];
    }
    if(t==3){ r.at[7]=b[-1]; r.at[8]=b[-W];r.at[9]=b[C]; }
    if(t==4)r.at[10]=b[O];
  }
  return r;
}
struct Hits {
  int x[2]={},bad[2]={};
  void print()const{printf("hits %d %d invalid %d %d\n",x[0],x[1],bad[0],bad[1]);}
};
Hits single(Control c,bool inverted=false){
  Hits a;
  for(int h:{0,1})for(int v=0;v<8;v++){
    if(inverted)c.clamp=-h;
    auto x=run(LIVE,h,1,v,c);
    auto y=run(LIVE,h,1,v,c,2);
    assert(x==y);
    a.x[v%2]+=x.at[10]==3+Pair(v).selected();
    a.bad[v%2]+=x.at[10]!=3 && x.at[10]!=4;
  }
  return a;
}
void singles(){
  for(auto t:{CLOSED,LIVE}){
    printf("raw %s at P0 c1 P2 X2 Y2 qX2 qY2 a3 b3 c3 O4\n",t==CLOSED?"closed":"live");
    for(int h:{0,1})for(int v=0;v<8;v++){
      Pair s(v);
      auto r=run(t,h,1,v);
      assert(r==run(t,h,1,v,{},2));
      printf("%d%d%d%d",h,s.d[0],s.d[1],s.j);
      int expected[]={h-1,-h,1-h,s.d[0],s.d[1],1-s.j,s.j,s.d[0]*(1-s.j),s.d[1]*s.j,1,s.selected()};
      for(int k=0;k<=10;k++) {
        printf(" %d",r.at[k]);
        assert(r.at[k]==3+expected[k]);
      }
      puts("");
    }
  }
  single({}).print();
  for(int v=-3;v<=4;v++){printf("clamp %d ",v); single({v}).print();}
  for(int v=1;v<=5;v++){printf("remove %d ",v); single({9,v}).print();}
  printf("inverted ");single({},true).print();
}
void chains(){
  for(auto t:{LIVE,PRE,CLOSED,OLDER,OLDERPRE,CLOSEDLATE}){
    for(int n=1;n<=((t==LIVE || t==PRE)?4:2);n++){
      for(int link:{9,0,1}){
        if(link!=9 && n!=2)continue;
        int errors=0,total=0,first=0;
        int hits[2][3]={};
        for(int h:{0,1})for(int v=0;v<(1<<(3*n));v++){
          Control c;
          c.link=link;
          auto r=run(t,h,n,v,c);
          if(n<=3)assert(r==run(t,h,n,v,c,1));
          int z=1;
          bool ok=true;
          for(int k=0;k<n;k++){
            z*=Pair(v>>(3*k)).selected();
            if(r.replies[k]!=3+z){ok=false;if(!k)first++;}
            if(k==0 && link!=9)z=link;
          }
          int last=r.replies[n-1];
          hits[z][last==3?0:last==4?1:2]++;
          errors+=!ok;total++;
        }
        printf("test %d length %d link %d errors %d first %d total %d last 0:[%d,%d,%d] 1:[%d,%d,%d]\n",t,n,link,errors,first,total,hits[0][0],hits[0][1],hits[0][2],hits[1][0],hits[1][1],hits[1][2]);
      }
    }
  }
}
void mutations(){
  for(int t:{-2,-1}){
    std::map<int,int> hist;
    int good=0,invalid=0,tests=0;
    int byj[2]={},badj[2]={};
    for(int k=0;k<size[t+6];k++)for(int change=1;change<=7;change++){
      auto v=ball[k];
      auto z=single({9,0,t,v.i,change});
      int total=z.x[0]+z.x[1];
      hist[total]++;
      good+=total;
      invalid+=z.bad[0]+z.bad[1];
      tests++;
      for(int j:{0,1}){byj[j]+=z.x[j];badj[j]+=z.bad[j];}
      if(total<=2)printf("adverse %d %d %d %d +%d right %d\n",t,v.x,v.y,v.z,change,total);
    }
    printf("mutation t=%d changes %d right %d invalid %d per-arm %d %d bad %d %d, hist",t,tests,good,invalid,byj[0],byj[1],badj[0],badj[1]);
    for(auto [x,y]:hist)printf(" %d:%d",x,y);
    puts("");
  }
}
int main(){
  geometry();
  singles();
  chains();
  mutations();
}
