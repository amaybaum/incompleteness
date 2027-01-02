// glider (moving along +(1,1,1)) against one unit error of the same class; all impact parameters in a tube; exact outcome
#include "fate.h"
#include <map>
#include <string>
#include <array>
int main(int n,char**v){int q=atoi(v[1]),c=atoi(v[2]);int L=60;Sim S(120,q,c),S2(120,q,c);map<string,int>cnt;map<string,string>ex;int tot=0;
 // glider at slice0: (000):-1.. use phases: slice s=1:(0,0,-1)perm -1 ; s=2:(000)-2  -> d0 = perms(0,0,-1):-1, d1=(000):-2
 for(int u=9;u<=23;u++)for(int x=-3;x<=u;x++)for(int y=-3;y<=u;y++){int z=u-x-y;double m=u/3.;if(abs(x-m)>4||abs(y-m)>4||abs(z-m)>4)continue;for(int sg=-1;sg<=1;sg+=2){
   vector<Cell>C={{0,0,0,-1,-1},{0,0,-1,0,-1},{0,-1,0,0,-1},{1,0,0,0,-2}};int sl=(u%2==0)?1:0;C.push_back({sl,x,y,z,sg});tot++;
   // free reference: does error touch? run
   S.reset();for(auto&e:C)S.set(e.s,e.x,e.y,e.z,e.v);bool big=false,G=false;int t;for(t=1;t<=400;t++){if(!S.step()){big=true;break;}if(t%10==0&&S.count()>400){big=true;break;}if(t>=130){G=true;break;}}
   string r;if(big)r="chaos";else{ // components
    int l[3],h[3];for(int i=0;i<3;i++){l[i]=S.lo[i];h[i]=S.hi[i];}int d[3]={h[0]-l[0]+1,h[1]-l[1]+1,h[2]-l[2]+1};vector<char>mm((size_t)d[0]*d[1]*d[2]);auto I3=[&](int x,int y,int z){return((size_t)(x-l[0])*d[1]+(y-l[1]))*d[2]+z-l[2];};
    for(int x=l[0];x<=h[0];x++)for(int y=l[1];y<=h[1];y++)for(int z=l[2];z<=h[2];z++)mm[I3(x,y,z)]=S.A[S.id(x,y,z)]||S.B[S.id(x,y,z)];
    map<string,int>cc;for(int x=l[0];x<=h[0];x++)for(int y=l[1];y<=h[1];y++)for(int z=l[2];z<=h[2];z++)if(mm[I3(x,y,z)]==1){vector<array<int,3>>st,co;st.push_back({x,y,z});mm[I3(x,y,z)]=2;while(st.size()){auto p=st.back();st.pop_back();co.push_back(p);for(int a=-3;a<=3;a++)for(int b=-3;b<=3;b++)for(int e=-3;e<=3;e++)if(abs(a)+abs(b)+abs(e)<=3){int X=p[0]+a,Y=p[1]+b,Z=p[2]+e;if(X<l[0]||X>h[0]||Y<l[1]||Y>h[1]||Z<l[2]||Z>h[2])continue;if(mm[I3(X,Y,Z)]==1){mm[I3(X,Y,Z)]=2;st.push_back({X,Y,Z});}}}
      vector<Cell>K;for(auto&p:co){int a=S.A[S.id(p[0],p[1],p[2])],b=S.B[S.id(p[0],p[1],p[2])];int X=p[0]-co[0][0],Y=p[1]-co[0][1],Z=p[2]-co[0][2];if(a)K.push_back({0,X,Y,Z,a});if(b)K.push_back({1,X,Y,Z,b});}
      auto f=fate(S2,K,200,50);char b[80];if(f.k=='P'){sprintf(b,"P%d,n%d",f.t,(int)co.size());if(f.t==4&&co.size()==1){bool same=co[0][0]-60==x&&co[0][1]-60==y&&co[0][2]-60==z;(void)same;}}else if(f.k=='M'){ // direction by position sign
        sprintf(b,"M%d(%c%c%c)",f.t,co[0][0]>70?'+':co[0][0]<50?'-':'0',co[0][1]>70?'+':co[0][1]<50?'-':'0',co[0][2]>70?'+':co[0][2]<50?'-':'0');}else sprintf(b,"%c",f.k);cc[b]++;}
    for(auto&p:cc)r+=p.first+"x"+to_string(p.second)+" ";}
   cnt[r]++;char b[60];sprintf(b,"(%d,%d,%d)%+d",x,y,z,sg);if(!ex.count(r))ex[r]=b;}}
 printf("total %d\n",tot);for(auto&p:cnt)printf("%5d %s e.g. %s\n",p.second,p.first.c_str(),ex[p.first].c_str());}
