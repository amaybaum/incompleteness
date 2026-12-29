#include "r.h"
ll bad=0,tot=0;
void chk(const S&s){tot++;S a=s;ll e=E2(a),p=Pm(a,0),q=Pm(a,1);step(a);if(E2(a)!=e||Pm(a,0)!=p||Pm(a,1)!=q){bad++;return;}for(auto&u:a)if(u.h<0)bad++;back(a);if(!(a==s))bad++;
  a=s;back(a);step(a);if(!(a==s))bad++;}
int main(int c,char**v){
 // box A: two particles, 2D, first one fixed at origin at rest (allowed: rule unchanged by shifts and boosts)
 // image count on box A(1D part) for controls
 for(int m=0;m<3;m++){MUT=m;set<vector<int>>im;ll n=0,eb=0;
  for(int b=0;b<3;b++)for(int v0=-3;v0<=3;v0++)for(int y=-10;y<=10;y++)for(int z=-18;z<=18;z++)for(int h0=0;h0<20;h0++)for(int h1=0;h1<2;h1++){S s={mk(0,0,v0,0,h0),mk(z,0,z-y,0,h1)};if(b==1)link(s,0,1,0);if(b==2)link(s,1,0,0);ll e=E2(s);step(s);n++;eb+=E2(s)!=e;
   {vector<int>k;for(auto&p:s)k.insert(k.end(),(int*)&p,(int*)&p+sizeof(P)/sizeof(int));im.insert(k);}}
  printf("line, 2 particles, rule variant %d: states %lld images %zu, energy wrong %lld\n",m,n,im.size(),eb);}
 return 0;
 for(int b=0;b<5;b++)for(int y=-8;y<=8;y++)for(int y1=-8;y1<=8;y1++)for(int z=-9;z<=9;z++)for(int z1=-9;z1<=9;z1++)for(int h=0;h<6;h+=1){S s={mk(0,0,0,0,h),mk(z,z1,z-y,z1-y1,h/2)};if(b)link(s,(b-1)&1,1-((b-1)&1),(b-1)/2);chk(s);}
 printf("plane, 2 particles: states %lld bad %lld (contacts %lld breaks %lld bonds made %lld)\n",tot,bad,nC,nBr,nBi);
 tot=bad=nC=nBr=nBi=0;
 int BL[6][2]={{0,1},{1,0},{0,2},{2,0},{1,2},{2,1}};
 for(int m=0;m<64;m++){S t={mk(0,0),mk(0,0),mk(0,0)};bool ok=1;for(int k=0;k<6;k++)if(m>>k&1){int i=BL[k][0],j=BL[k][1];if(t[i].out[0]>=0||t[j].in[0]>=0||bonded(t[i],j))ok=0;else link(t,i,j,0);}
  if(!ok)continue;
  for(int y=-6;y<=7;y++)for(int z=-9;z<=9;z++)for(int u=-6;u<=7;u++)for(int x=-9;x<=9;x++)for(int h=0;h<3;h++){S s=t;s[1].y[0]=y;s[1].z[0]=z;s[2].y[0]=u;s[2].z[0]=x;s[0].h=h*2;s[1].h=h;s[2].h=3*(h==1);chk(s);}}
 printf("line, 3 particles: states %lld bad %lld (contacts %lld breaks %lld bonds made %lld)\n",tot,bad,nC,nBr,nBi);
}
