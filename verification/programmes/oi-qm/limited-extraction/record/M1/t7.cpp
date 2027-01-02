#include "rule.h"
void show(const char*n,const S&s){printf("%s:",n);for(int i=0;i<(int)s.size();i++){auto&p=s[i];int wx=p.z[0]-p.y[0],wy=p.z[1]-p.y[1];printf(" %d(%d,%d",i,p.z[0],p.z[1]);if(wx||wy)printf(" v%d,%d",wx,wy);printf(")");}printf("\n");}
int heat(const S&s){int h=0;for(auto&p:s)h+=p.h;return h;}
S world(int ev,int ctl){S s={mk(0,0),mk(5,0)};link(s,0,1,0);            //0,1 record
  for(int k=0;k<5;k++){s.push_back(mk(6+5*k+(ctl==3?1000:0),20));if(k)link(s,1+k,2+k,0);} //2..6 copy
  s.push_back(mk(ctl==1?500:6,0));s.push_back(mk(6,1));s.push_back(mk(26,21));s.push_back(mk(25,20)); //7..10 catchers
  s.push_back(mk(ctl==2?2:1,-10,0,1));      //11 probe, row 0 at t=10
  s.push_back(mk(6+60,21+60,-1,-1));        //12 reset, at (6,21) at t=60
  if(ev)s.push_back(mk(-4,0,1,0));          //13 event, hits at t=4
  return s;}
int main(){
 for(int c=0;c<4;c++)for(int ev=0;ev<2;ev++){S s=world(ev,c);ll e=E2(s);int l=links(s);printf("== A control %d event %d particles %zu\n",c,ev,s.size());
  for(int t=0;t<=130;t++){if(t==9||t==20||t==50||t==130){printf(" t=%d record (%d,%d)-(%d,%d) copy end (%d,%d)-(%d,%d) moving:",t,s[0].z[0],s[0].z[1],s[1].z[0],s[1].z[1],s[2].z[0],s[2].z[1],s[6].z[0],s[6].z[1]);
     for(int i=0;i<(int)s.size();i++){int a=s[i].z[0]-s[i].y[0],b=s[i].z[1]-s[i].y[1];if(a||b)printf(" #%d at (%d,%d) v(%d,%d)",i,s[i].z[0],s[i].z[1],a,b);}printf("\n");}
    step(s);}
  printf(" energy off %lld bonds %d/%d heat %d; resting loose:",E2(s)-e,links(s),l,heat(s));for(int i=7;i<(int)s.size();i++)if(s[i].z[0]==s[i].y[0]&&s[i].z[1]==s[i].y[1])printf(" (%d,%d)",s[i].z[0],s[i].z[1]);printf("\n");}
 // B
 for(int c=0;c<2;c++){printf("== B %s\n",c?"control: no catchers":"meter");
 for(int v=1;v<=3;v++)for(int j=1;j<=2;j++){S s={mk(0,0),mk(0,5),mk(42,0),mk(42,5)};link(s,0,1,1);link(s,2,3,1);
  if(!c)for(int u=1;u<=3;u++){s.push_back(mk(u,5));s.push_back(mk(42+u,0));s.push_back(mk(u,6));}
  int tau[4]={0,20,11,8};for(int u=1;u<=3;u++)s.push_back(mk(u,-tau[u],0,1));
  s.push_back(mk(-18*j,0,v,0));ll e=E2(s);int l=links(s);int T=120;for(int t=0;t<T;t++)step(s);
  int fx=-18*j+v*(T-2);bool ok=0;for(auto&p:s)if(p.out[1]<0&&p.in[1]<0&&p.z[0]==fx&&p.z[1]==0&&p.z[0]-p.y[0]==v&&p.z[1]==p.y[1])ok=1;
  bool cold=s[0].z[0]==s[0].y[0]&&s[0].z[1]==s[0].y[1]&&s[1].z[0]==s[1].y[0]&&s[1].z[1]==s[1].y[1];
  printf(" v=%d place %d: pair 1 at (%d,%d) %s; pair 2 at (%d,%d); traveller goes on as if free, 2 steps late: %s; energy off %lld bonds %d/%d\n",v,-18*j,s[0].z[0],s[0].z[1],cold?"cold, at rest":"moving",s[2].z[0],s[2].z[1],ok?"YES":"no",E2(s)-e,links(s),l);}}
 // C chaser
 {S s={mk(-12,0,2,0),mk(-12,5,2,0)};link(s,0,1,1);s.push_back(mk(0,0,1,0));for(int t=0;t<=16;t+=1){if(t==0||t==11||t==12||t==13||t==14||t==16){printf("chase t=%d",t);show("",s);}step(s);}}
}
