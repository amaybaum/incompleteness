#include "l4.h"
int main(int ac,char**av){int n=atoi(av[1]);int O=500;int lo=300,hi=760;
 for(long k=0;k<(1L<<(2*n));k+=atoi(av[2])){ St s;memset(&s,0,sizeof s);
   for(int j=0;j<n;j++){int v=(k>>(2*j))&3; if(j&1)s.p[O+j]=v;else s.c[O+j]=v;}
   for(int t=0;t<20;t++)step(&s,lo,hi);
   printf("%5ld: ",k);for(int j=0;j<n;j++)printf("%ld",(k>>(2*j))&3);printf("  ");
   for(int i=O-24;i<=O+n+22;i++){int v=((i-O)&1)?s.p[i]:s.c[i];putchar(v?'0'+v:'.');}puts("");}
}
