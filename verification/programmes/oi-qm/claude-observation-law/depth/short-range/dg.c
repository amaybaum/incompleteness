#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define LM 256
static int L,J;static int a[4][LM][LM],b[4][LM][LM];static signed char n[LM][LM];static double AMP=0,FLOW=0;
static unsigned long long s;static double U(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)*(1.0/9007199254740992.0);}
static inline int w(int x){return x<0?x+L:x>=L?x-L:x;}
static long acc=0,tryd=0,paid=0;
static inline void gate(int x,int y,int X,int Y){ if(n[x][y]==n[X][Y])return; int dn=n[X][Y]-n[x][y];
 int e1=n[w(x+1)][y]+n[w(x-1)][y]+n[x][w(y+1)]+n[x][w(y-1)]-n[X][Y],e2=n[w(X+1)][Y]+n[w(X-1)][Y]+n[X][w(Y+1)]+n[X][w(Y-1)]-n[x][y];
 int D=-J*(dn*e1-dn*e2); tryd++;
 if(D){int q=a[0][x][y]+a[1][x][y]-a[2][x][y]-a[3][x][y];int q2=q*q-4*D;if(q==0||q2<=0)return;int r=(int)(sqrt((double)q2)+.5);if(r*r!=q2)return;int Q;
  if(q&1){Q=((r-q)&3)==0?r:-r;if((Q-q)&3)return;}else{Q=q>0?r:-r;if((Q-q)&3)return;}
  int u=(Q-q)/4;a[0][x][y]+=u;a[1][x][y]+=u;a[2][x][y]-=u;a[3][x][y]-=u;paid++;}
 int t=n[x][y];n[x][y]=n[X][Y];n[X][Y]=t;acc++;}
static void gates(int k){int dir=k&1,ox=(k>>1)&3,oy=k>>3;for(int i=ox;i<L;i+=4)for(int j=oy;j<L;j+=2)if(!dir)gate(i,j,w(i+1),j);else gate(j,i,j,w(i+1));}
static void coll(){for(int x=0;x<L;x++)for(int y=0;y<L;y++){int S=a[0][x][y]+a[1][x][y]+a[2][x][y]+a[3][x][y];if(!(S&1)){int K=S/2;int p=a[0][x][y],q=a[2][x][y];a[0][x][y]=K-a[1][x][y];a[1][x][y]=K-p;a[2][x][y]=K-a[3][x][y];a[3][x][y]=K-q;}}}
static void drift(int g){for(int x=0;x<L;x++)for(int y=0;y<L;y++){b[0][w(x+g)][y]=a[0][x][y];b[1][w(x-g)][y]=a[1][x][y];b[2][x][w(y+g)]=a[2][x][y];b[3][x][w(y-g)]=a[3][x][y];}memcpy(a,b,sizeof a);}
static int PAL=0,DG=0;static void step(){for(int k=0;k<16;k++)gates(PAL==1?(5*k+3)%16:PAL==2?15-k:k);coll();drift(1);}
static void back(){drift(-1);coll();for(int k=15;k>=0;k--)gates(k);}
static void sums(long*o){memset(o,0,6*sizeof(long));for(int x=0;x<L;x++)for(int y=0;y<L;y++){for(int c=0;c<4;c++){o[0]+=(long)a[c][x][y]*a[c][x][y];o[2]+=a[c][x][y];}o[0]-=J*n[x][y]*(n[w(x+1)][y]+n[x][w(y+1)]);o[1]+=n[x][y];o[3]+=a[0][x][y]-a[1][x][y];o[4]+=a[2][x][y]-a[3][x][y];}}
static int stk[LM*LM][2];static double cx,cy;static int largest(){static char v[LM][LM];memset(v,0,sizeof v);int best=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(n[x][y]&&!v[x][y]){int sp=0,c=0;double sx=0,cxx=0,sy=0,cyy=0;stk[sp][0]=x;stk[sp++][1]=y;v[x][y]=1;while(sp){sp--;int X=stk[sp][0],Y=stk[sp][1];c++;sx+=sin(2*M_PI*X/L);cxx+=cos(2*M_PI*X/L);sy+=sin(2*M_PI*Y/L);cyy+=cos(2*M_PI*Y/L);int N[4][2]={{w(X+1),Y},{w(X-1),Y},{X,w(Y+1)},{X,w(Y-1)}};for(int q=0;q<4;q++)if(n[N[q][0]][N[q][1]]&&!v[N[q][0]][N[q][1]]){v[N[q][0]][N[q][1]]=1;stk[sp][0]=N[q][0];stk[sp++][1]=N[q][1];}}if(c>best){best=c;cx=atan2(sx,cxx)*L/2/M_PI;cy=atan2(sy,cyy)*L/2/M_PI;}}return best;}
static void init(double T,double R,double rho,int seed){s=88172645463325252ULL^(seed*0x9E3779B97F4A7C15ULL);for(int i=0;i<20;i++)U();double ww[13];
 for(int x=0;x<L;x++)for(int y=0;y<L;y++){for(int c=0;c<4;c++){double m=AMP*(cos(2*M_PI*x/64)+cos(2*M_PI*y/256))+(c==0?FLOW:c==1?-FLOW:0),z=0;for(int k=0;k<13;k++){ww[k]=exp(-(k-6-m)*(k-6-m)/T);z+=ww[k];}double r=U()*z;int k=0;while(k<12&&(r-=ww[k])>0)k++;a[c][x][y]=k-6;}double dx=x-L/2,dy=y-L/2;n[x][y]=dx*dx+dy*dy<R*R?1:U()<rho;}}
int main(int ac,char**v){char m=v[1][0];L=atoi(v[2]);J=atoi(v[3]);if(getenv("PAL"))PAL=atoi(getenv("PAL"));if(getenv("DIAG"))DG=1;double T=atof(v[4]),R=atof(v[5]),rho=atof(v[6]);int Tm=atoi(v[7]),ns=atoi(v[8]);
 if(m=='c'){init(T,R,rho,1);long o[6],p[6];sums(o);static int A[4][LM][LM];static signed char N0[LM][LM];memcpy(A,a,sizeof a);memcpy(N0,n,sizeof n);for(int t=0;t<Tm;t++)step();sums(p);int moved=memcmp(N0,n,sizeof n)!=0;long ac1=acc,tr=tryd,pd=paid;for(int t=0;t<Tm;t++)back();printf("control: before E %ld N %ld S %ld p %ld %ld after %ld %ld %ld %ld %ld ; matter moved %d ; reversed exactly %d; swaps %ld of %ld, with bond payment %ld\n",o[0],o[1],o[2],o[3],o[4],p[0],p[1],p[2],p[3],p[4],moved,!memcmp(A,a,sizeof a)&&!memcmp(N0,n,sizeof n),ac1,tr,pd);}
 if(m=='l'){if(ac>9)FLOW=atof(v[9]);printf("L %d bonds %d T %.2f R %.0f vapour %.3f flow %.2f:",L,J,T,R,rho,FLOW);for(int q=1;q<=ns;q++){init(T,R,rho,q);int l0=largest(),l=l0,t=0;double x0=cx,y0=cy,sx=0,sy=0;long av=0;int na=0;while(t<Tm){for(int k=0;k<25;k++)step();t+=25;l=largest();double dx=cx-x0,dy=cy-y0;dx-=L*rint(dx/L);dy-=L*rint(dy/L);x0=cx;y0=cy;sx+=dx;sy+=dy;if(t>Tm/2){av+=l;na++;}if(l*2<l0)break;}printf(" [%d->%d t=%d%s d=%.1f,%.1f]",l0,t<Tm?l:(int)(av/(na?na:1)),t,l*2<l0?"":" ALIVE",sx,sy);}printf("\n");}
 if(m=='s'||m=='o'){double B=atof(v[9]);AMP=m=='s'?B:0;init(T,R,rho,ns);printf("# drop %d\n",largest());if(m=='o'){for(int t=0;t<20000;t++)step();for(int x=0;x<L;x++)for(int y=0;y<L;y++){int p=DG?x+y:x,q=DG?x-y:y;double h=4*B*(cos(2*M_PI*p/64)+cos(2*M_PI*q/256));for(int c=0;c<4;c++)if(U()<fabs(h)/4)a[c][x][y]+=h>0?1:-1;}printf("# drop %d\n",largest());}static double cs[2][LM];for(int i=0;i<L;i++){cs[0][i]=cos(2*M_PI*i/64);cs[1][i]=cos(2*M_PI*i/256);}
  for(int t=0;t<Tm;t++){double A=0,B=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++){int S=a[0][x][y]+a[1][x][y]+a[2][x][y]+a[3][x][y];A+=S*cs[0][w((DG?x+y:x)%L)];B+=S*cs[1][w((DG?x-y:y)%L)];}printf("%d %g %g\n",t,A*2/L/L,B*2/L/L);step();}printf("# drop %d\n",largest());}
}
