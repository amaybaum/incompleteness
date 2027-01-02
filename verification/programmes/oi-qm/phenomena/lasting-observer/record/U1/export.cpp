#include <array>
#include <fstream>
#include "net2.h"
int main(int c,char**v){std::ifstream f(v[1]);double d=atof(v[2]);BG b;b.read(f);for(int s=0;s<2;s++){Net w;w.init(b,1,4,d/2,3+s);if(s)w.fill(77);double x=0;long k=0;for(long t=1;t<=40000;t++){w.step();if(t>2000){k++;for(auto&l:w.load)x+=__builtin_popcountll(w.mark(l[1]));}}printf("%s d=%g bit %d: marks leaving per tick over all %zu lanes %.4f\n",v[1],d,s,w.load.size(),x/k/64);}}
