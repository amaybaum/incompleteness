#include "l4.h"
int main(){int O=500;St s;memset(&s,0,sizeof s);s.c[O]=2;addR(&s,O-4,1);
 for(int t=0;t<14;t++){printf("%2d ",t);for(int i=O-8;i<=O+16;i++)putchar(s.c[i]?'0'+s.c[i]:'.');puts("");step(&s,2,W-3);}}
