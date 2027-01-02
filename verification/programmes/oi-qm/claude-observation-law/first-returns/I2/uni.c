#include "l4.h"
#include <stdint.h>
static uint64_t X=88172645463325252ULL;static uint64_t R(void){X^=X<<13;X^=X>>7;X^=X<<17;return X;}
int main(){static u8 T[4][4]={{0,1,0,3},{1,2,1,2},{0,1,0,1},{3,2,1,2}};enum{L=1000};static u8 p[L],c[L],n[L];long h[3]={0},tot=0;
 for(int r=0;r<2000;r++){for(int i=0;i<L;i++){uint64_t x=R()>>30;p[i]=x&3;c[i]=(x>>2)&3;}
  for(int t=0;t<=50;t++){if(t==0||t==50)for(int i=0;i<L;i++){/* class sites: c at even, p at odd relative to i */int a=c[i],b=p[(i+1)%L],d=c[(i+2)%L],e=p[(i+3)%L],f=p[(i+L-1)%L];if(!f&&a==2&&b==2&&!d&&!e)h[t?1:0]++;}
   if(t==50)break;for(int i=0;i<L;i++)n[i]=(T[c[(i+L-1)%L]][c[(i+1)%L]]+4-p[i])&3;memcpy(p,c,L);memcpy(c,n,L);}tot+=L;}
 double m=tot/1024.0;printf("uniform: counts t=0 %ld t=50 %ld expected %.1f sqrt %.1f\n",h[0],h[1],m,__builtin_sqrt(m));}
