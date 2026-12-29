#include "l4.h"
int main(){LAW=1;int bad=0,O=500;for(int k=0;k<4096;k++)for(int v=1;v<4;v+=2){St s;memset(&s,0,sizeof s);
 int m=O-20;for(int j=0;j<12;j++)if(k>>j&1){if((j)&1)s.p[O+j]=2;else s.c[O+j]=2;}
 addR(&s,m,v);for(int t=0;t<50;t++)step(&s,2,W-3);/* t even: c at even sites */
 int P=0;for(int n=O-3;n<O+20;n++){P=0;for(int j=0;j<12;j++)if(j+O<=n+1&&(k>>j&1))P^=1;int x=((n-O)&1)?s.p[n]:s.c[n];if(x!=2*P)bad++;}
 int B=__builtin_popcount(k)&1;if(s.c[m+50]!=((v+2*B)&3))bad++;}
 printf("P5 mismatches %d\n",bad);}
