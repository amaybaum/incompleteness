#include "l4.h"
/* right train slots first..last, left train slots first..last ; first carriers of both start at distance so they meet near O. */
static int val[]={0,1,3};
int main(int ac,char**av){int O=500;int Lr=atoi(av[1]),Ll=atoi(av[2]);int off=ac>3?atoi(av[3]):0;int PR=1,PL=1;for(int i=0;i<Lr;i++)PR*=3;for(int i=0;i<Ll;i++)PL*=3;long nd=0,tot=0;
 for(int a=1;a<PR;a++)for(int b=1;b<PL;b++){if(a%3==0||b%3==0)continue;int r[8],l[8];int x=a,ok=1;for(int i=0;i<Lr;i++){r[i]=val[x%3];x/=3;}x=b;for(int i=0;i<Ll;i++){l[i]=val[x%3];x/=3;}
  for(int i=0;i+1<Lr;i++)if(r[i]&&r[i]==r[i+1])ok=0;for(int i=0;i+1<Ll;i++)if(l[i]&&l[i]==l[i+1])ok=0;if(!ok)continue;tot++;
  St s;memset(&s,0,sizeof s);int D=20;
  for(int i=0;i<Lr;i++)if(r[i]){s.c[O-D-2*i]=r[i];s.p[O-D-2*i-1]=(s.p[O-D-2*i-1]+r[i])&3;}
  for(int i=0;i<Ll;i++)if(l[i]){s.c[O+off+D+2*i]=l[i];s.p[O+off+D+2*i+1]=(s.p[O+off+D+2*i+1]+l[i])&3;}
  for(int t=0;t<40;t++)step(&s,2,W-3);int z=0;for(int i=O-9;i<=O+9;i++)z|=((i-O)&1)?s.p[i]:s.c[i];if(!z)continue;nd++;
  printf("R");for(int i=0;i<Lr;i++)printf("%d",r[i]);printf(" L");for(int i=0;i<Ll;i++)printf("%d",l[i]);printf("  ");
  for(int i=O-24;i<=O+26;i++){int v=((i-O)&1)?s.p[i]:s.c[i];putchar(v?'0'+v:'.');}puts("");}
 printf("deposits %ld of %ld\n",nd,tot);}
