#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define G 72
static int a[4][G][G],b[4][G][G],r[G][G];static int dx[4]={1,-1,0,0},dy[4]={0,0,1,-1};
static unsigned long long s=88172645463325252ULL;static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
static long absE;static int m,theta;static long ev;static double cx,cy;static int lx,hx,ly,hy;
static void step(){int T=4+m;memset(b,0,sizeof b);for(int i=1;i<G-1;i++)for(int j=1;j<G-1;j++){int v[4],o[4],nz=0;for(int c=0;c<4;c++){v[c]=a[c][i][j];if(v[c])nz=1;} int R=r[i][j];if(!nz&&!R)continue;
  int S=v[0]+v[1]+v[2]+v[3],e=v[0]*v[0]+v[1]*v[1]+v[2]*v[2]+v[3]*v[3]+m*R*R;int ch=0;
  if(2*(S+m*R)%T==0){int K=2*(S+m*R)/T;for(int c=0;c<4;c++)o[c]=K-v[c^1];if(m){int q=K-R;if(q!=R)ch=1;r[i][j]=q;}}
  else if(e<=theta)for(int c=0;c<4;c++)o[c]=-v[c^1];
  else for(int c=0;c<4;c++)o[c]=v[c];
  for(int c=0;c<4;c++)if(o[c]!=v[c])ch=1;
  if(ch){ev++;cx+=i;cy+=j;if(i<lx)lx=i;if(i>hx)hx=i;if(j<ly)ly=j;if(j>hy)hy=j;}
  for(int c=0;c<4;c++)if(o[c])b[c][i+dx[c]][j+dy[c]]=o[c];}
 for(int c=0;c<4;c++)for(int i=0;i<G;i++)for(int j=0;j<G;j+=(i==0||i==G-1)?1:G-1)if(b[c][i][j]){absE+=(long)b[c][i][j]*b[c][i][j];b[c][i][j]=0;}
 memcpy(a,b,sizeof a);}
static long en(){long e=0;for(int i=0;i<G;i++)for(int j=0;j<G;j++){for(int c=0;c<4;c++)e+=a[c][i][j]*a[c][i][j];e+=m*r[i][j]*r[i][j];}return e;}
static void win(int T){ev=0;cx=cy=0;lx=ly=G;hx=hy=-1;for(int t=0;t<T;t++)step();}
int main(int ac,char**av){m=atoi(av[1]);theta=atoi(av[2]);int A=atoi(av[3]);long N=atol(av[4]);int dens=atoi(av[5]);int M=G/2;
 /* control: square */ for(int L=1;L<=3;L++){memset(a,0,sizeof a);memset(r,0,sizeof r);a[0][M+L][M+L]=1;a[3][M][M]=-1;a[2][M+L][M+L]=-1;a[1][M][M]=1;win(200);printf("square L=%d events/200 %ld box %d..%d %d..%d energy %ld absorbed %ld\n",L,ev,lx-M,hx-M,ly-M,hy-M,en(),absE);absE=0;}
 long bound=0,mov=0,bad=0;int hist[40]={0};int shown=0;
 for(long q=0;q<N;q++){memset(a,0,sizeof a);memset(r,0,sizeof r);absE=0;int sd[45],n=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if((i+j)%2==0||m)for(int c=0;c<5;c++){int v=(int)(rnd()%100)<dens?(int)(rnd()%(2*A+1))-A:0;if(c<4)a[c][M+i][M+j]=v;else{if(!m)v=0;r[M+i][M+j]=v;}sd[n++]=v;}
  long e0=en();win(200);win(40);double x1=ev?cx/ev:-1,y1=ev?cy/ev:-1;long e1=ev;win(120);win(40);if(en()+absE!=e0)bad++;
  if(ev){bound++;double x2=cx/ev,y2=cy/ev;double d=abs((int)(x2-x1))>abs((int)(y2-y1))?abs((int)(x2-x1)):abs((int)(y2-y1));int w=hx-lx>hy-ly?hx-lx:hy-ly;if(w>39)w=39;hist[w]++;
   if(e1&&d>=3){mov++;if(shown++<4){printf("MOVER shift %.0f,%.0f in 160 width %d E %ld in %ld seed",x2-x1,y2-y1,w,en(),e0);for(int i=0;i<n;i++)printf(" %d",sd[i]);printf("\n");}}}}
 printf("m=%d theta=%d A=%d seeds %ld density %d%%: bound at 360-400: %ld movers %ld energy errors %ld widths of late activity:",m,theta,A,N,dens,bound,mov,bad);for(int i=0;i<40;i++)if(hist[i])printf(" %d:%ld",i,(long)hist[i]);printf("\n");}
