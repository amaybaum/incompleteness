#include "raw.hpp"
using namespace raw;
struct Layout {
  int orientation, compTime=-2,compSite=0,compAmt=0;
  int x()const{return orientation&1?1:-1;}
  int y()const{return orientation&2?1:-1;}
  int gate(int j)const{return j?y()*W:x();}
  int marker(int j)const{
    int cross=j?((orientation&8)?-1:1):((orientation&4)?-1:1);
    return j?p(cross,3*y(),2):p(3*x(),cross,2);
  }
  void load(int start,Pair v,int mode=0,bool odd=true) const {
    if(mode!=2){
      for(int j:{0,1})g.set(-2,2*gate(j)+start*A, (odd?-1:1)*v.d[j]);
    }
    if(mode!=1)g.set(-2,marker(v.j^(mode==3))+(start-2)*A,4);
    if(compAmt)g.inc(compTime,compSite,compAmt);
  }
};
struct Checks {
  int count=0,first=0,last=0,bad=0,gate=0,cone=0;
  bool exact()const{return !first && !last && !gate && !cone;}
  void print()const{
    printf("n %d first %d last %d invalid %d gates %d cone %d\n",count,first,last,bad,gate,cone);
  }
};
Checks pairTest(Layout l,int fix,int mode=0,int clamp=9,int remove=0,bool fast=false){
  Checks q;
  for(int h:{0,1})for(int a=0;a<8;a++)for(int b=0;b<8;b++){
    Pair u(a),v(b);
    g.setup(6,1);
    closed(h,u);
    if(remove==1 || remove==3)g.set(-1,P+1,0);
    if(remove==2 || remove==3)g.set(-1,P+W,0);
    if(remove==4)g.set(-2,4*C,0);
    l.load(2,v,mode);
    for(int t=0;t<=3;t++){
      g.step(t);
      if(t==0 && clamp!=9)g.set(0,P,clamp);
    }
    bool cone=true;
    for(int m=0;m<size[1];m++)cone &= g.row(3)[2*A+ball[m].i]==3;
    g.step(4);
    q.count++;
    int z=fix==9?u.selected():fix;
    q.first+=g.row(4)[O]!=3+u.selected();
    if(fix!=9)g.set(4,O,fix);
    auto s=g.row(4)+2*A;
    for(int m=0;m<size[2];m++){
      int i=ball[m].i;
      int d=i==-2*A?z:i==l.gate(v.j)-A?1:i==2*l.x()?v.d[0]:i==2*l.y()*W?v.d[1]:0;
      cone &= s[i]==3+d;
    }
    q.cone+=!cone;
    g.step(5);
    bool ideal=true;
    for(int m=1;m<size[1];m++){
      int i=ball[m].i;
      int d=i==-A?z:i==l.gate(v.j)?v.selected():0;
      ideal &= g.row(5)[2*A+i]==3+d;
    }
    q.gate+=!ideal;
    g.step(6);
    auto ans=g.row(6)[2*A];
    q.last+=ans!=3+z*v.selected();
    q.bad+=ans!=3 && ans!=4;
    if(fast && (q.last||q.first||q.gate))return q;
  }
  return q;
}
void pairControls(){
  for(int j=0;j<16;j++)for(int fix:{9,0,1}){
    auto q=pairTest({j},fix);
    printf("orientation %d fix %d ",j,fix);q.print();
  }
  for(int fix=-3;fix<=4;fix++){
    auto q=pairTest({0},fix);
    printf("link %d ",fix);q.print();
    q=pairTest({0},9,0,fix);
    printf("P clamp %d ",fix);q.print();
  }
  for(int k=1;k<=4;k++){
    printf("remove %d ",k);pairTest({0},9,0,9,k).print();
  }
  for(int k=1;k<=3;k++){
    printf("mode %d ",k);pairTest({0},9,k).print();
  }
}
void compensate(){
  for(int j:{0,3}){
    int tested=0,success=0,strict=0;
    for(int m=0;m<size[3];m++)for(int t:{-2,-1})for(int d=1;d<=7;d++){
      int site=2*A+ball[m].i;
      Layout l{j,t,site,d};
      if(t==-2 && (site==2*A+2*l.x() || site==2*A+2*l.y()*W || site==-2 || site==-2*W || site==l.marker(0)||site==l.marker(1)))continue;
      if(t==-1 && site==-A)continue;
      tested++;
      bool win=true,clean=true;
      for(int fix:{9,0,1}){
        auto q=pairTest(l,fix,0,9,0,true);
        if(q.first || q.last || q.gate){win=false;break;}
        clean &= q.exact();
      }
      if(win){
        success++;strict+=clean;
        if(success<=4 || clean)printf("orient %d comp t%d (%d,%d,%d) d%d strict%d\n",j,t,ball[m].x,ball[m].y,2+ball[m].z,d,clean);
      }
    }
    printf("orient %d tested %d clean gates %d strict %d\n",j,tested,success,strict);
  }
}
void longer(){
  for(int j:{0,3})for(int n:{3,4}){
    int bad=0,total=0,err[4]={},inv[4]={};
    for(int h:{0,1})for(int w=0;w<(1<<(3*n));w++){
      g.setup(2+2*n);
      closed(h,Pair(w));
      for(int i=1;i<n;i++)Layout{i%2?0:j}.load(2*i,Pair(w>>(3*i)),0,i%2);
      int z=1;
      bool wrong=false;
      for(int t=0;t<=2+2*n;t++){
        g.step(t);
        if(t>=4 && !(t%2)){
          int k=(t-4)/2;
          z*=Pair(w>>(3*k)).selected();
          int ans=g.row(t)[2*k*A];
          err[k]+=ans!=3+z;
          wrong |= ans!=3+z;
          inv[k]+=ans!=3 && ans!=4;
        }
      }
      bad+=wrong;total++;
    }
    printf("longer %d n%d errors %d/%d by stage",j,n,bad,total);
    for(int k=0;k<n;k++)printf(" %d(invalid %d)",err[k],inv[k]);
    puts("");
  }
}
int main(){
  geometry();pairControls();compensate();longer();
}
