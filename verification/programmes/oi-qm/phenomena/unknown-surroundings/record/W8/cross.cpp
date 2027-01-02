// reads s (bytes, z y x order) from stdin, makes T half steps from tick t0 = 0, writes s.  usage: cross NX NY NZ T
#include <cstdio>
#include <cstdlib>
#include "half.h"
int main(int c,char**v){int X=atoi(v[1]),Y=atoi(v[2]),Z=atoi(v[3]);long T=atol(v[4]);int W=X/64;size_t P=(size_t)W*Y;std::vector<u>s(P*(Z+2),0);
 for(size_t i=0;i<(size_t)X*Y*Z;i++)if(getchar()&1)s[P+i/64]|=(u)1<<(i%64);
 for(long t=0;t<T;t++)half_step(s,W,Y,Z,t);
 for(size_t i=0;i<(size_t)X*Y*Z;i++)putchar(s[P+i/64]>>(i%64)&1);}
