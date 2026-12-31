#include <array>
#include <fstream>
#include "net2.h"
int main(int c,char**v){std::ifstream f(v[1]);double d=atof(v[2]);BG b;b.read(f);Net w;w.init(b,1,4,d/2,3);w.fill(77);
 for(double T:{0.2,2.,5.,8.,10.}){long lim=(long)(T/d);while(w.t<lim)w.step();std::vector<double>p(8,0);for(int k=0;k<200;k++){w.step();for(int i:w.noisy)p[w.pos[i][2]*8/b.h]+=__builtin_popcountll(w.mark(i));}
  printf("t*d=%.1f density by eighths of height:",T);for(double x:p)printf(" %.2f",x/200/64/(w.noisy.size()/8.));int on=0;int o[64];w.count(o);for(int i=0;i<64;i++)on+=o[i]*10>=2*(int)w.noisy.size();printf("  on %d/64\n",on);}}
