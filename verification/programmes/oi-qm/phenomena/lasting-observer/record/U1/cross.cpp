#include <array>
#include <fstream>
#include "net2.h"
int main(int c,char**v){std::ifstream f(v[1]);BG b;b.read(f);Net w;w.init(b,1,4,0,1);for(int i:w.noisy){auto[x,y,z]=w.pos[i];int a=(x*7+y*13+z*31+x*y*z*5)%11<4,e=(x*3+y*17+z*29+x*z*7)%13<5;w.A[i]^=a?~0ULL:0;w.B[i]^=e?~0ULL:0;}
 for(int t=2;t<=140;t++){w.step();if(t%10==0){int o[64];w.count(o);printf("%d ",o[0]);}}puts("");}
