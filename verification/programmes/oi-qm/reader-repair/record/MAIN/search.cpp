#include "bench.h"
#include <ctime>
#include <set>
// one half of space-time only (x+y+z+t even). random periodic supplies; random seeds; look for lasting local structures
static void addseed(Sim&s,int H,int t,int a,int dens){for(int z=0;z<a;z++)for(int y=0;y<a;y++)for(int x=0;x<a;x++)if((int)(rnd()%100)<dens){bool ev=((x+y+z+t)%2==0);s.flip(ev?s.a:s.b,H+x-a/2,H+y-a/2,H+z-a/2);}}
int main(int c,char**v){double T=atof(v[1]);uint64_t k=atoi(v[2]);for(uint64_t i=0;i<k*1000+7;i++)rnd();int nd=0,ne=0;std::map<std::string,int> seen;
 while(clock()/1e6<T){int m=5+rnd()%5,L=2+rnd()%5,tau=8+2*(rnd()%4),P=L*tau;std::vector<Fam>F;std::vector<int>dir(m);for(auto&d:dir)d=rnd()%3?1:-1;
  std::string ds;for(int j=0;j<L;j++){int r=rnd()%m,two=rnd()%3==0;for(int q=0;q<1+two;q++){int c0=q?(r+4)%m:r;int u=j*tau+4;if((u+c0)%2)u++; // parity: c-u even
     if(m%2){ /* odd m: planes c0 and c0+m differ in parity: use two families of period 2m */ int u2=u%2?u-1:u+1;F.push_back({c0,2*m,dir[c0],u});F.push_back({c0+m,2*m,dir[c0],u2});}else F.push_back({c0,m,dir[c0],u});
     char b[40];sprintf(b,"%s%d%c",q?"&":" ",c0,dir[c0]>0?'+':'-');ds+=b;}}
  nd++;Bench B(64,P,F);if(!B.exact)continue;ne++;std::map<std::string,int>fin;int gone=0,mess=0,S=24;
  for(int i=0;i<S;i++){Sim s=B.start();addseed(s,32,0,3+i%2,i%3==0?12:i%3==1?25:50);std::string g1,g2;int R=std::max(2,(140+P-1)/P);for(int t=1;t<=R*P;t++){B.step(s,t);if(t==(R-1)*P)g1=B.sig(s,t,8);}g2=B.sig(s,0,8);
   if(g2.empty())gone++;else if(g1==g2&&g2.size()<900)fin[g2]++;else mess++;}
  if(gone>=6&&fin.size()>0){printf("m %d tau %d P %d supply%s | blank %d mess %d lasting kinds %zu:",m,tau,P,ds.c_str(),gone,mess,fin.size());int k=0;for(auto&f:fin)if(k++<2)printf(" [%d x %.70s]",f.second,f.first.c_str());puts("");}
 }
 printf("supplies %d exact %d cpu %.1f\n",nd,ne,clock()/1e6);}
