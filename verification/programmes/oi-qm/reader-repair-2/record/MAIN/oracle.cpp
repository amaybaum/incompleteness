// separate simulator: two full slices, direct count. stdin: a b c T o rep R ; E ; A ; B (counts + cells). lists every broken case, or OK.
// R = number of rounds to follow in fault cases (default 2 rounds in all)
#include <cstdio>
#include <vector>
#include <cstring>
#include <string>
#include <algorithm>
typedef unsigned char u;const int S=64;static int O;struct St{u now[S][S][S],old[S][S][S];};
int a[3],T,o,rep,R,N;int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=a[i])r+=p[i]-a[i]+1;}return r;}
void step(St&s,int left){ // cells farther than left from the box no longer matter
 static u nx[S][S][S];int lo[3],hi[3];for(int i=0;i<3;i++){lo[i]=std::max(1,O-left);hi[i]=std::min(S-1,O+a[i]+left);}
 for(int x=lo[0];x<hi[0];x++)for(int y=lo[1];y<hi[1];y++)for(int z=lo[2];z<hi[2];z++){int c=s.now[x-1][y][z]+s.now[x+1][y][z]+s.now[x][y-1][z]+s.now[x][y+1][z]+s.now[x][y][z-1]+s.now[x][y][z+1];nx[x][y][z]=s.old[x][y][z]^(c>=2&&c<=4);}
 for(int x=lo[0];x<hi[0];x++)for(int y=lo[1];y<hi[1];y++)for(int z=lo[2];z<hi[2];z++){s.old[x][y][z]=s.now[x][y][z];s.now[x][y][z]=nx[x][y][z];}}
#define FB for(int x=0;x<a[0];x++)for(int y=0;y<a[1];y++)for(int z=0;z<a[2];z++)
u&dig(St&s,int t,int x,int y,int z){return ((x+y+z+t+o)&1)?s.old[x+O][y+O][z+O]:s.now[x+O][y+O][z+O];}
int main(){if(scanf("%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,&rep,&R)!=7)return 2;N=T*2;O=S/2-3;if(N>O-2)return 3;static St ref[2][40],s;static u w[2][16][16][16];int m;
 auto rd=[&](int q0,int q1,bool in){scanf("%d",&m);while(m--){int x,y,z;scanf("%d%d%d",&x,&y,&z);for(int q=q0;q<=q1;q++){dig(ref[q][0],0,x,y,z)=1;if(in)w[q][x][y][z]=1;}}};
 rd(0,1,0);rd(0,0,1);rd(1,1,1);int bad=0;
 auto ok=[&](St&s,int t,int q){FB if(dig(s,t,x,y,z)!=w[q][x][y][z])return false;return true;};
 for(int q=0;q<2;q++)for(int t=0;t<N;t++){ref[q][t+1]=ref[q][t];step(ref[q][t+1],N-1-t);}
 for(int q=0;q<2;q++)for(int r=1;r<=2;r++)if(!ok(ref[q][r*T],r*T,q)){printf("U %d %d\n",q,r);bad++;}
 if(rep)for(int q=0;q<2;q++){int c=0;for(int x=-T;x<a[0]+T;x++)for(int y=-T;y<a[1]+T;y++)for(int z=-T;z<a[2]+T;z++){int d=di(x,y,z);if(d>0&&d<=T&&dig(ref[q][T],T,x,y,z)!=dig(ref[q][0],0,x,y,z))c++;}if(c){printf("P %d %d\n",q,c);bad++;}}
 for(int q=0;q<2;q++)for(int t=0;t<T;t++)FB if(!((x+y+z+t+o)&1)){s=ref[q][t];s.now[x+O][y+O][z+O]^=1;for(int k=t;k<N;k++)step(s,N-1-k);if(!ok(s,N,q)){printf("F %d %d %d %d %d\n",q,t,x,y,z);bad++;}}
 for(int q=0;q<2;q++)for(int t=1;t<=T;t++){s=ref[1-q][t];FB{s.now[x+O][y+O][z+O]=ref[q][t].now[x+O][y+O][z+O];s.old[x+O][y+O][z+O]=ref[q][t].old[x+O][y+O][z+O];}for(int k=t;k<N;k++)step(s,N-1-k);if(!ok(s,N,q)){printf("X %d %d\n",q,t);bad++;}}
 if(!bad)puts("OK");}
