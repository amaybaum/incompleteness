// separate checker: plain 3D arrays, two full slices, direct neighbour count. stdin: a b c T n K; incoming count + cells; 2 words
#include <cstdio>
#include <vector>
#include <cstring>
#include <cstdlib>
const int S=48,O=20;typedef unsigned char u;struct St{u now[S][S][S],old[S][S][S];};
int A[3],T,n,K,N;int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=A[i])r+=p[i]-A[i]+1;}return r;}
void step(St&s){static u nx[S][S][S];memset(nx,0,sizeof nx);for(int x=1;x<S-1;x++)for(int y=1;y<S-1;y++)for(int z=1;z<S-1;z++){int c=s.now[x-1][y][z]+s.now[x+1][y][z]+s.now[x][y-1][z]+s.now[x][y+1][z]+s.now[x][y][z-1]+s.now[x][y][z+1];nx[x][y][z]=s.old[x][y][z]^(c>=2&&c<=4);}memcpy(s.old,s.now,sizeof nx);memcpy(s.now,nx,sizeof nx);}
// even cells of time 0 are "now", odd cells are "old"
int val(St&s,int t,int x,int y,int z){return ((x+y+z+t)&1)?s.old[x+O][y+O][z+O]:s.now[x+O][y+O][z+O];}
int main(){scanf("%d%d%d%d%d%d",A,A+1,A+2,&T,&n,&K);N=T*n;static St ref[2][40],s;int m;static u w[2][8][8][8];scanf("%d",&m);while(m--){int x,y,z;scanf("%d%d%d",&x,&y,&z);for(int q=0;q<2;q++)(((x+y+z)&1)?ref[q][0].old:ref[q][0].now)[x+O][y+O][z+O]=1;}
 for(int q=0;q<2;q++){scanf("%d",&m);while(m--){int x,y,z;scanf("%d%d%d",&x,&y,&z);(((x+y+z)&1)?ref[q][0].old:ref[q][0].now)[x+O][y+O][z+O]=1;w[q][x][y][z]=1;}for(int t=0;t<N;t++){ref[q][t+1]=ref[q][t];step(ref[q][t+1]);}}
 auto ok=[&](St&s,int t,int q){for(int x=0;x<A[0];x++)for(int y=0;y<A[1];y++)for(int z=0;z<A[2];z++)if(val(s,t,x,y,z)!=w[q][x][y][z])return 0;return 1;};
 int good=1;for(int q=0;q<2;q++)for(int r=0;r<=n;r++)good&=ok(ref[q][r*T],r*T,q);printf("undisturbed: both values right at every round end: %s\n",good?"yes":"NO");
 printf("cells outside the store that differ between the two values, tick by tick:");for(int t=0;t<=N;t++){int c=0,far=0;for(int x=-N;x<N+4;x++)for(int y=-N;y<N+4;y++)for(int z=-N;z<N+4;z++){int d=di(x,y,z);if(d>0&&d<=N-t&&val(ref[0][t],t,x,y,z)!=val(ref[1][t],t,x,y,z)){c++;if(d>far)far=d;}}printf(" %d(%d)",c,far);}puts("   [in brackets: greatest distance]");
 for(int R=0;R<n-1;R++)for(int d=0;d<=K;d++){int tot=0,b2=0,b1=0;for(int q=0;q<2;q++)for(int t0=R*T;t0<R*T+T;t0++)for(int x=-d;x<A[0]+d;x++)for(int y=-d;y<A[1]+d;y++)for(int z=-d;z<A[2]+d;z++)if(di(x,y,z)==d&&!((x+y+z+t0)&1)&&d<=N-t0){s=ref[q][t0];s.now[x+O][y+O][z+O]^=1;tot++;for(int t=t0;t<N;t++){step(s);if((t+1)%T==0){int k=ok(s,t+1,q);if(t+1-t0>=T)b2+=!k;else b1+=!k;}}}
  printf("faults in round %d at distance %d from the store: %d; stored value wrong at an end at least %d ticks later: %d; wrong at an earlier end: %d\n",R+1,d,tot,T,b2,b1);}}
