// stored bit on the stripes: "off" = stripes, "on" = some lasting activity near z=0. For random starts in 2x2 columns: how many single flips switch it off?
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
const int A=10,L=460; typedef unsigned char u8; typedef u8 G[A][A][L];
static G p,c,n,p2,c2,P0,C0;
void step(G&p,G&c,int R){ // new into p, swap by caller
  for(int x=1;x<A-1;x++)for(int y=1;y<A-1;y++)for(int z=L/2-R;z<=L/2+R;z++){
    int v=c[x][y][z-1]+c[x][y][z+1],k=c[x-1][y][z]+c[x+1][y][z]+c[x][y-1][z]+c[x][y+1][z];
    n[x][y][z]=p[x][y][z]^(v>k||k>=v+3);}
  memcpy(p,c,sizeof(G));memcpy(c,n,sizeof(G));}
int act(G&p,G&c){int s=0;for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=L/2-6;z<=L/2+6;z++)s+=c[x][y][z]+p[x][y][z];return s;}
int main(int ac,char**av){std::mt19937 g(atoi(av[1]));int N=atoi(av[2]);int S=atoi(av[3]);
 for(int tr=0;tr<N;tr++){memset(p,0,sizeof(G));memset(c,0,sizeof(G));memset(n,0,sizeof(G));int cnt=0;
  for(int x=4;x<4+S;x++)for(int y=4;y<4+S;y++)for(int z=-1;z<=1;z++)for(int s=0;s<2;s++)if((x+y+z+s)%2==0&&g()%2){(s?c:p)[x][y][L/2+z]=1;cnt++;}
  int t=0;for(;t<70;t++)step(p,c,220-1);
  if(!act(p,c)){printf("%d start %d cells: leaves\n",tr,cnt);continue;}
  memcpy(P0,p,sizeof(G));memcpy(C0,c,sizeof(G));int tot=0,off=0;
  for(int ph=0;ph<4;ph++){
   for(int x=2;x<A-2;x++)for(int y=2;y<A-2;y++)for(int z=-3;z<=3;z++){if((x+y+z+1+t+ph+1000)%2)continue; // sublattice of slice c at tick t+1+ph
     memcpy(p2,P0,sizeof(G));memcpy(c2,C0,sizeof(G));c2[x][y][L/2+z]^=1;for(int k=0;k<110;k++)step(p2,c2,210-k);tot++;if(!act(p2,c2))off++;}
   step(P0,C0,219);}
  int a0=act(P0,C0);printf("%d start %d cells: on, activity %d, single flips %d, switched off %d\n",tr,cnt,a0,tot,off);fflush(stdout);}
}
