#include "drive.h"
int main(){ // one flat pulse against a lone blinker, two phases
 for(int kind=0;kind<2;kind++)for(int c=0;c<(kind?4:1);c++)for(int ph=0;ph<2;ph++){
  std::vector<Fr>F={{kind,1,1,1,c,6}};Run r(64,F);if(ph)r.s.flip(r.s.b,32,32,32);else r.flipnow(0,0,0);
  for(int k=0;k<24;k++)r.step();auto d=r.diff(8);auto e=r.diff(28);
  printf("kind %d z-offset %d phase %d: t=24 near cells that differ %zu, all %zu :",kind,c,ph,d.size(),e.size());for(size_t i=0;i<d.size()&&i<8;i++)printf(" (%d,%d,%d;%d)",d[i][0],d[i][1],d[i][2],d[i][3]);puts("");}
}
