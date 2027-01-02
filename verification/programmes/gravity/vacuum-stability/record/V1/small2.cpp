#include "fate.h"
#include <array>
#include <map>
#include <set>
#include <string>
typedef array<int,5> K5; // s x y z v
static vector<array<int,6>> syms(){vector<array<int,6>>o;int p[3]={0,1,2};do{for(int m=0;m<8;m++)o.push_back({p[0],p[1],p[2],m&1?-1:1,m&2?-1:1,m&4?-1:1});}while(next_permutation(p,p+3));return o;}
int main(int n,char**v){int q=atoi(v[1]),c=atoi(v[2]);int k=atoi(v[3]);int L=atoi(v[4]);int w=n>5?atoi(v[5]):3;
 // sites: spacetime sites of one class in w^3 box
 vector<array<int,4>>P;for(int s=0;s<2;s++)for(int x=0;x<w;x++)for(int y=0;y<w;y++)for(int z=0;z<w;z++)if((x+y+z+s)%2==0)P.push_back({s,x,y,z});
 for(int s=0;s<2;s++)for(int x=0;x<w;x++)for(int y=0;y<w;y++)for(int z=0;z<w;z++)if(w%2==1&&(x+y+z+s)%2==1&&0)P.push_back({s,x,y,z});
 auto Y=syms();set<vector<K5>>seen;Sim S(150,q,c),S2(100,q,c);map<string,int>cnt;map<string,string>ex;
 vector<int>ix(k);for(int i=0;i<k;i++)ix[i]=i;long tot=0;
 while(1){for(int sg=0;sg<(1<<(k-1));sg++){vector<K5>C;for(int i=0;i<k;i++)C.push_back({P[ix[i]][0],P[ix[i]][1],P[ix[i]][2],P[ix[i]][3],i&&(sg>>(i-1)&1)?-1:1});
   // canonical
   vector<K5>best;bool first=true;for(auto&y:Y)for(int g=-1;g<=1;g+=2){vector<K5>D;int m[3]={99,99,99};for(auto&e:C){int p[3]={e[1],e[2],e[3]};K5 f={e[0],y[3]*p[y[0]],y[4]*p[y[1]],y[5]*p[y[2]],g*e[4]};D.push_back(f);for(int i=0;i<3;i++)m[i]=min(m[i],f[i+1]);}for(auto&f:D)for(int i=0;i<3;i++)f[i+1]-=m[i];sort(D.begin(),D.end());if(first||D<best){best=D;first=false;}}
   if(!seen.insert(best).second)continue;tot++;
   vector<Cell>I;string desc;for(auto&e:best){I.push_back({e[0],e[1],e[2],e[3],e[4]});char b[40];sprintf(b," %d %d %d %d %d",e[0],e[1],e[2],e[3],e[4]);desc+=b;}
   auto f=fate(S,I,400,L);char b[100];
   if(f.k=='P'||f.k=='M'){sprintf(b,"%c%d side%d mx%d",f.k,f.t,f.side,f.mx);}
   else if(f.k=='G'){ // resolve?
     // components
     int l[3],h[3];for(int i=0;i<3;i++){l[i]=S.lo[i];h[i]=S.hi[i];}int d[3]={h[0]-l[0]+1,h[1]-l[1]+1,h[2]-l[2]+1};vector<char>m((size_t)d[0]*d[1]*d[2]);auto I3=[&](int x,int y,int z){return((size_t)(x-l[0])*d[1]+(y-l[1]))*d[2]+z-l[2];};
     for(int x=l[0];x<=h[0];x++)for(int y=l[1];y<=h[1];y++)for(int z=l[2];z<=h[2];z++)m[I3(x,y,z)]=S.A[S.id(x,y,z)]||S.B[S.id(x,y,z)];
     bool ok=true;int np=0,nm=0;
     for(int x=l[0];x<=h[0]&&ok;x++)for(int y=l[1];y<=h[1]&&ok;y++)for(int z=l[2];z<=h[2]&&ok;z++)if(m[I3(x,y,z)]==1){vector<array<int,3>>st={array<int,3>{x,y,z}},comp;m[I3(x,y,z)]=2;while(st.size()&&comp.size()<150){auto p=st.back();st.pop_back();comp.push_back(p);for(int a=-3;a<=3;a++)for(int b2=-3;b2<=3;b2++)for(int e=-3;e<=3;e++)if(abs(a)+abs(b2)+abs(e)<=3){int X=p[0]+a,Yy=p[1]+b2,Z=p[2]+e;if(X<l[0]||X>h[0]||Yy<l[1]||Yy>h[1]||Z<l[2]||Z>h[2])continue;if(m[I3(X,Yy,Z)]==1){m[I3(X,Yy,Z)]=2;st.push_back({X,Yy,Z});}}}
      if(comp.size()>=150){ok=false;break;}vector<Cell>Kk;for(auto&p:comp){int a=S.A[S.id(p[0],p[1],p[2])],b1=S.B[S.id(p[0],p[1],p[2])];int X=p[0]-comp[0][0],Yy=p[1]-comp[0][1],Z=p[2]-comp[0][2];if(a)Kk.push_back({0,X,Yy,Z,a});if(b1)Kk.push_back({1,X,Yy,Z,b1});}auto hh=fate(S2,Kk,200,30);if(hh.k=='P')np++;else if(hh.k=='M')nm++;else ok=false;}
     if(ok)sprintf(b,"RESOLVED osc=%d gliders=%d",np,nm);else{ // continue: thin growth?
 int t2=f.t;bool ch=false;for(;t2<300;t2++){if(!S.step())break;if(t2%4==0&&S.count()>200){ch=true;break;}}if(ch)sprintf(b,"G");else{sprintf(b,"U thin");printf("THIN t=%d n=%ld ",t2,S.count());}}}
   else sprintf(b,"%c",f.k);
   cnt[b]++;if(!ex.count(b))ex[b]=desc;if(b[0]=='M'||b[0]=='R'||b[0]=='U'){printf("%s t=%d:%s\n",b,f.t,desc.c_str());fflush(stdout);}
  }
  int i=k-1;while(i>=0&&ix[i]==(int)P.size()-k+i)i--;if(i<0)break;ix[i]++;for(int j=i+1;j<k;j++)ix[j]=ix[j-1]+1;}
 printf("q=%d c=%d k=%d box %d classes %ld\n",q,c,k,w,tot);for(auto&p:cnt)printf("%s : %d  e.g.%s\n",p.first.c_str(),p.second,ex[p.first].c_str());}
