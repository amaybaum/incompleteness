#include "r.h"
int main(){S s={mk(0,0),mk(5,0),mk(0,0,0,1)};link(s,0,1,0);for(int t=0;t<24;t++){printf("t%d",t);for(auto&p:s)printf(" (%d,%d h%d x%d y%d)",p.z[0],p.z[1],p.h,p.out[0],p.out[1]);printf(" E2 %lld\n",E2(s));step(s);}}
