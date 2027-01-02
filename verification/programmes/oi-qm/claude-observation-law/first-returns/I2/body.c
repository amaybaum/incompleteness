#include "l4.h"
/* bodies (6 bits) hit simultaneously by steady R and L trains; does outgoing payload or compact residue depend on the body / its displacement? */
static int val[]={0,1,3};
static void put(St*s,int*r,int Lr,int*l,int Ll,int O,int D){for(int i=0;i<Lr;i++)if(r[i]){s->c[O-D-2*i]=r[i];s->p[O-D-2*i-1]=(s->p[O-D-2*i-1]+r[i])&3;}
  for(int i=0;i<Ll;i++)if(l[i]){s->c[O+D+2*i]=l[i];s->p[O+D+2*i+1]=(s->p[O+D+2*i+1]+l[i])&3;}}
int main(int ac,char**av){int O=500,Lr=atoi(av[1]),Ll=atoi(av[2]),show=atoi(av[3]);int PR=1,PL=1;for(int i=0;i<Lr;i++)PR*=3;for(int i=0;i<Ll;i++)PL*=3;
 long comp=0,dep=0,disp=0,tot=0,resdep=0;
 for(int a=1;a<PR;a++)for(int b=1;b<PL;b++){if(a%3==0||b%3==0)continue;int r[8],l[8];int x=a,ok=1;for(int i=0;i<Lr;i++){r[i]=val[x%3];x/=3;}x=b;for(int i=0;i<Ll;i++){l[i]=val[x%3];x/=3;}
  for(int i=0;i+1<Lr;i++)if(r[i]&&r[i]==r[i+1])ok=0;for(int i=0;i+1<Ll;i++)if(l[i]&&l[i]==l[i+1])ok=0;if(!ok)continue;
  static u8 out[256][60];int cmp[256];
  for(int k=0;k<256;k++){St s;memset(&s,0,sizeof s);put(&s,r,Lr,l,Ll,O,24);for(int j=0;j<8;j++)if(k>>j&1){if(j&1)s.p[O-4+j]=2;else s.c[O-4+j]=2;}
   for(int t=0;t<56;t++)step(&s,2,W-3);
   cmp[k]=1;for(int i=O-24;i<=O-20;i++){int v=((i-O)&1)?s.p[i]:s.c[i];if(v)cmp[k]=0;}for(int i=O+20;i<=O+22;i++){int v=((i-O)&1)?s.p[i]:s.c[i];if(v)cmp[k]=0;}
   for(int i=0;i<28;i++){int u=O+16+i+1;out[k][i]=((u-O)&1)?s.p[u]:s.c[u];u=O-16-i-1;out[k][28+i]=((u-O)&1)?s.p[u]:s.c[u];}
   if(show&&k<8){printf("R");for(int i=0;i<Lr;i++)printf("%d",r[i]);printf(" L");for(int i=0;i<Ll;i++)printf("%d",l[i]);printf(" b%d ",k);for(int i=O-40;i<=O+42;i++){int v=((i-O)&1)?s.p[i]:s.c[i];putchar(v?'0'+v:'.');}puts("");}
  }
  for(int k=1;k<256;k++){tot++;comp+=cmp[k];if(cmp[k]&&cmp[0]&&memcmp(out[k],out[0],56))dep++; if(k%4==0&&cmp[k]&&cmp[k>>2]&&memcmp(out[k],out[k>>2],56))disp++;}
 }
 printf("%d %d tot %ld compact %ld outdep-on-body %ld outdep-on-displacement %ld\n",Lr,Ll,tot,comp,dep,disp);}
