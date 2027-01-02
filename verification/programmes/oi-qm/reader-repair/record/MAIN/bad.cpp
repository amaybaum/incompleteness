#include "bench.h"
#include <ctime>
int main(){ for(auto mt:{std::pair<int,int>{5,12},{6,12},{7,12},{5,16},{6,16}}){int m=mt.first,tau=mt.second,P=m*tau;std::vector<Fam>F;for(int j=0;j<m;j++)for(int q=0;q<2;q++)F.push_back({j,m,1,j*tau+q+4});
  Bench B(128,P,F);for(int z=0;z<m;z++)for(int ph=0;ph<2;ph++){Sim s=B.start();s.flip(ph?s.b:s.a,B.H,B.H,B.H+z);std::string g[3];int L=std::min(3*P,180);for(int t=1;t<=L;t++){B.step(s,t);if(t%P==0)g[t/P-1]=B.sig(s,t,10);}
   if(g[0].size()||g[1].size())printf("m %d tau %d z %d ph %d | %.150s | %.150s | %.90s\n",m,tau,z,ph,g[0].c_str(),g[1].c_str(),g[2].c_str());}}
 printf("cpu %.1f\n",clock()/1e6);}
