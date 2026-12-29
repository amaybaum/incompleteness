#include "l4.h"
int main(int ac,char**av){int O=500;int body[]={0,1,3,5};int L=atoi(av[1]);int P=1;for(int i=0;i<L;i++)P*=3;int val[]={0,1,3};
 for(int b=0;b<4;b++)for(int q=1;q<P;q++){if(q%3==0)continue;St s;memset(&s,0,sizeof s);for(int j=0;j<4;j++)if(body[b]>>j&1){if(j&1)s.p[O+j]=2;else s.c[O+j]=2;}
  int x=q;printf("body%d train(first..last) ",body[b]);for(int i=0;i<L;i++){int v=val[x%3];x/=3;printf("%d",v);if(v){s.c[O-6-2*i]=v;s.p[O-7-2*i]=(s.p[O-7-2*i]+v)&3;}}
  printf(" -> ");for(int t=0;t<28;t++)step(&s,2,W-3);for(int i=O-14;i<=O+26;i++){int v=((i-O)&1)?s.p[i]:s.c[i];putchar(v?'0'+v:'.');}puts("");}
}
