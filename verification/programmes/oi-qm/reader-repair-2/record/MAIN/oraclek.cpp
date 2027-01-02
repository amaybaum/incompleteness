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
int two,K,full;
#define FK for(int x=-K;x<a[0]+K;x++)for(int y=-K;y<a[1]+K;y++)for(int z=-K;z<a[2]+K;z++)if(di(x,y,z)<=K)
int main(){if(scanf("%d%d%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,&rep,&R,&two,&K,&full)!=10)return 2;N=T*R;O=S/2-3;if(N>O-2)return 3;static St ref[2][40],s;static u w[2][16][16][16];int m;
 auto rd=[&](int q0,int q1,bool in){scanf("%d",&m);while(m--){int x,y,z;scanf("%d%d%d",&x,&y,&z);for(int q=q0;q<=q1;q++){dig(ref[q][0],0,x,y,z)=1;if(in)w[q][x][y][z]=1;}}};
 rd(0,1,0);rd(0,0,1);rd(1,1,1);int bad=0;
 auto ok=[&](St&s,int t,int q){FB if(dig(s,t,x,y,z)!=w[q][x][y][z])return false;return true;};
 for(int q=0;q<2;q++)for(int t=0;t<N;t++){ref[q][t+1]=ref[q][t];step(ref[q][t+1],N-1-t);}
 auto okf=[&](St&s,int t,int q){if(!full)return ok(s,t,q);FK if(di(x,y,z)<=N-t&&dig(s,t,x,y,z)!=dig(ref[q][t],t,x,y,z))return false;return true;};
 for(int q=0;q<2;q++)for(int r=1;r<=R;r++)if(!ok(ref[q][r*T],r*T,q)){printf("U %d %d\n",q,r);bad++;}
 if(rep)for(int q=0;q<2;q++)for(int r=1;r<R;r++){int c=0,L=N-r*T;for(int x=-L;x<a[0]+L;x++)for(int y=-L;y<a[1]+L;y++)for(int z=-L;z<a[2]+L;z++){int d=di(x,y,z);if(d>0&&d<=L&&dig(ref[q][r*T],r*T,x,y,z)!=dig(ref[q][0],0,x,y,z))c++;}if(c){printf("P %d %d\n",q,c);bad++;}}
 for(int q=0;q<2;q++)for(int t=0;t<N-T;t++)FK if(!((x+y+z+t+o)&1)){s=ref[q][t];s.now[x+O][y+O][z+O]^=1;int k,f=(t/T+2)*T;bool g=true;for(k=t;k<N&&g;k++){step(s,N-1-k);if((k+1)%T==0&&k+1>=f)g=okf(s,k+1,q);}if(!g){printf("F %d %d %d %d %d\n",q,t,x,y,z);bad++;}}
 for(int q=0;q<2;q++)for(int t=1;t<=N-T;t++){s=ref[1-q][t];FK if(t%T!=0||di(x,y,z)==0){s.now[x+O][y+O][z+O]=ref[q][t].now[x+O][y+O][z+O];s.old[x+O][y+O][z+O]=ref[q][t].old[x+O][y+O][z+O];}int f=((t-1)/T+2)*T;bool g=true;for(int k=t;k<N&&g;k++){step(s,N-1-k);if((k+1)%T==0&&k+1>=f)g=okf(s,k+1,q);}if(!g){printf("X %d %d\n",q,t);bad++;}}
 // two flips, the second between two and two+1 rounds later
 if(two&&!bad)for(int q=0;q<2;q++)for(int t=0;t<T;t++)FK if(!((x+y+z+t+o)&1)){static St b;b=ref[q][t];b.now[x+O][y+O][z+O]^=1;for(int k=t;k<N-T;k++){if(k>=t+two*T&&k<t+two*T+T){for(int X=-K;X<a[0]+K;X++)for(int Y=-K;Y<a[1]+K;Y++)for(int Z=-K;Z<a[2]+K;Z++)if(di(X,Y,Z)<=K&&!((X+Y+Z+k+o)&1)){s=b;s.now[X+O][Y+O][Z+O]^=1;int f=(k/T+2)*T;bool g=true;for(int m=k;m<N&&g;m++){step(s,N-1-m);if((m+1)%T==0&&m+1>=f)g=okf(s,m+1,q);}if(!g){printf("D %d %d %d %d %d %d %d %d %d\n",q,t,x,y,z,k,X,Y,Z);bad++;}}}step(b,N-1-k);}}
 if(!bad)puts("OK");}
