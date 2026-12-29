#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define L 64
typedef unsigned char B; B n[5][L][L]; B h[5][L][L]; /* kind 0 rest,1:+x,2:+y,3:-x,4:-y */ int J=2,nocheck=0,cap=15;
static const int dx[5]={0,1,0,-1,0},dy[5]={0,0,1,0,-1};
#define W(a) ((a)&(L-1))
static inline int nb(int k,int x,int y){return n[k][W(x+1)][y]+n[k][W(x-1)][y]+n[k][x][W(y+1)]+n[k][x][W(y-1)];}
static int el(int x,int y,int X,int Y,int two){int e=0;for(int k=0;k<5;k++){int u=0;if(n[k][x][y]){u+=nb(k,x,y);e+=k>0;}if(two&&n[k][X][Y]){u+=nb(k,X,Y)-n[k][x][y];e+=k>0;}e-=J*u;}return e;}
long acc=0;
static inline void pay(int f,int x,int y,int X,int Y,int two,int nf,B**fl){int e=el(x,y,X,Y,two);for(int i=0;i<nf;i++)*fl[i]^=1;int d=el(x,y,X,Y,two)-e;int q=h[f][x][y]-d;if((q<0||q>cap)&&!nocheck){for(int i=0;i<nf;i++)*fl[i]^=1;return;}h[f][x][y]=q;acc++;}
static void opA(int x,int y){B a=n[1][x][y],b=n[3][x][y],c=n[2][x][y],d=n[4][x][y];if(a==b&&c==d&&a!=c){B*f[4]={&n[1][x][y],&n[3][x][y],&n[2][x][y],&n[4][x][y]};pay(0,x,y,0,0,0,4,f);}}
static void opB(int x,int y,int X,int Y,int p,int m,int f){ /* p at x, m at X <-> rest,rest */B a=n[p][x][y],b=n[m][X][Y],c=n[0][x][y],d=n[0][X][Y];if(a==b&&c==d&&a!=c){B*g[4]={&n[p][x][y],&n[m][X][Y],&n[0][x][y],&n[0][X][Y]};pay(f,x,y,X,Y,1,4,g);}}
static void opC(int x,int y,int X,int Y,int k,int f){B a=n[0][x][y],b=n[0][X][Y],c=n[k][x][y],d=n[k][X][Y];if(a!=b&&c!=d&&a!=c){B*g[4]={&n[0][x][y],&n[0][X][Y],&n[k][x][y],&n[k][X][Y]};pay(f,x,y,X,Y,1,4,g);}}
static void one(int o,int c){ /* op o, colour c */
 if(o==0){for(int x=0;x<L;x++)for(int y=(x+c)&1;y<L;y+=2)opA(x,y);return;}
 int ax=(o-1)&1,t=(o-1)>>1;for(int u=c&3;u<L;u+=4)for(int v=c>>2;v<L;v+=2){int x=ax?v:u,y=ax?u:v,X=ax?x:W(x+1),Y=ax?W(y+1):y;int p=ax?2:1,m=ax?4:3;
  if(t==0)opB(x,y,X,Y,p,m,1);else if(t==1)opB(x,y,X,Y,m,p,2);else opC(x,y,X,Y,t-1,3+(t&1));}}
static int NC(int o){return o?8:2;}
static void coll(int r){if(!r){for(int o=0;o<13;o++)for(int c=0;c<NC(o);c++)one(o,c);}else for(int o=12;o>=0;o--)for(int c=NC(o)-1;c>=0;c--)one(o,c);}
static void sh(B a[L][L],int X,int Y){static B b[L][L];for(int x=0;x<L;x++)for(int y=0;y<L;y++)b[W(x+X)][W(y+Y)]=a[x][y];memcpy(a,b,sizeof b);}
static void stream(int s){for(int k=1;k<5;k++)sh(n[k],s*dx[k],s*dy[k]);for(int k=0;k<5;k++){int d=1+k%4;sh(h[k],s*dx[d],s*dy[d]);}}
static long E(){long e=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int k=0;k<5;k++){e+=h[k][x][y];if(n[k][x][y])e+=(k>0)-J*(n[k][W(x+1)][y]+n[k][x][W(y+1)]);}return e;}
static void PN(long*q){q[0]=q[1]=q[2]=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int k=0;k<5;k++)if(n[k][x][y]){q[0]++;q[1]+=dx[k];q[2]+=dy[k];}}
static unsigned long long Z=88172645463325252ULL;static double u(){Z^=Z<<13;Z^=Z>>7;Z^=Z<<17;return (Z>>11)*(1./9007199254740992.);}
static int bk=0;static int st[L*L];static int big(double*cx,double*cy){static int lb[L][L];memset(lb,0,sizeof lb);int best=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(n[bk][x][y]&&!lb[x][y]){int s=0,t=0;double X=0,Y=0,S=0,C=0,S2=0,C2=0;st[t++]=x*L+y;lb[x][y]=1;while(t){int p=st[--t],a=p/L,b=p%L;s++;S+=sin(2*M_PI*a/L);C+=cos(2*M_PI*a/L);S2+=sin(2*M_PI*b/L);C2+=cos(2*M_PI*b/L);for(int k=1;k<5;k++){int c=W(a+dx[k]),d=W(b+dy[k]);if(n[bk][c][d]&&!lb[c][d]){lb[c][d]=1;st[t++]=c*L+d;}}}if(s>best){best=s;*cx=atan2(S,C)*L/2/M_PI;*cy=atan2(S2,C2)*L/2/M_PI;}}return best;}
static double vap=0;static int scat=0;static void init(double R,double T){memset(n,0,sizeof n);memset(h,0,sizeof h);for(int x=0;x<L;x++)for(int y=0;y<L;y++){int a=x-L/2,b=y-L/2;if(a*a+b*b<=R*R&&!scat)n[0][x][y]=1;else for(int k=0;k<5;k++)if(u()<vap+(scat&&!k?0.16:0))n[k][x][y]=1;if(T>0)for(int k=0;k<5;k++){int q=(int)(-T*log(1-u()));h[k][x][y]=q>cap?cap:q;}}}
int main(int c,char**v){int mode=atoi(v[1]);static B sn[5][L][L],shh[5][L][L];
 if(mode==0){ /* all states of two places x,x+1 (10 bits) times heat 0..15 in random frozen surroundings, every op */ long tot=0,bad[2]={0,0},ebad=0;for(nocheck=0;nocheck<2;nocheck++){int s=0;for(int r=0;r<6;r++){memset(h,0,sizeof h);for(int k=0;k<5;k++)for(int x=8;x<14;x++)for(int y=8;y<14;y++)n[k][x][y]=u()<.5;
   for(int o=0;o<13;o++)for(int w=0;w<1024;w++)for(int q=0;q<16;q++){int ax=o?(o-1)&1:0,X=ax?10:11,Y=ax?11:10;for(int k=0;k<5;k++){n[k][10][10]=w>>k&1;n[k][X][Y]=w>>(5+k)&1;h[k][10][10]=q;}
     long e0=0;e0=el(10,10,X,Y,1);int hs=0;for(int k=0;k<5;k++)hs+=h[k][10][10];int p=1,m=3;if(ax){p=2;m=4;}int t=(o-1)>>1;
     #define OP if(o==0)opA(10,10);else if(t==0)opB(10,10,X,Y,p,m,1);else if(t==1)opB(10,10,X,Y,m,p,2);else opC(10,10,X,Y,t-1,3+(t&1));
     OP int h2=0;for(int k=0;k<5;k++)h2+=h[k][10][10];if(!nocheck&&el(10,10,X,Y,1)+h2!=e0+hs)ebad++;int neg=0;for(int k=0;k<5;k++)neg|=h[k][10][10]>cap;OP int B2=neg;for(int k=0;k<5;k++)B2|=n[k][10][10]!=(w>>k&1)||n[k][X][Y]!=(w>>(5+k)&1)||h[k][10][10]!=q;bad[nocheck]+=B2;tot+=!nocheck;}}}
   printf("two places, all 1024 x 16 states, 13 ops, 6 surroundings: %ld; not undone or out of range %ld, energy wrong %ld; control (no range test) %ld\n",tot,bad[0],ebad,bad[1]);return 0;}
 if(mode==1){vap=.06;double Ts[]={.7,.9,1.1,1.4,2.,.9,.7,.9};int T=atoi(v[2]);for(int i=0;i<8;i++){J=i==5?0:2;scat=i>5;Z=88172645463325252ULL;init(14,Ts[i]);memcpy(sn,n,sizeof n);memcpy(shh,h,sizeof h);long e=E(),p[3],q[3];PN(p);double cx,cy;printf("%s J %d T %.1f: N %ld energy %ld; largest resting cluster at",scat?"scattered start":"disc+vapour",J,Ts[i],p[0],e);acc=0;int bad=0;
   for(int t=0;t<=T;t++){if(t==0||t==T/20||t==T/4||t==T){int b=big(&cx,&cy);printf("  %d:%d",t,b);bad+=E()!=e;PN(q);bad+=memcmp(p,q,sizeof p)!=0;}if(t<T){coll(0);stream(1);}}
   long mv=0,rs=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++){rs+=n[0][x][y];for(int k=1;k<5;k++)mv+=n[k][x][y];}int rb=-1;if(i<1){for(int t=0;t<T;t++){stream(-1);coll(1);}rb=memcmp(sn,n,sizeof n)||memcmp(shh,h,sizeof h);}
   printf("; resting %ld movers %ld, ops per step %.0f, E/N/P faults %d, run back wrong %d\n",rs,mv,acc/(double)T,bad,rb);fflush(stdout);}}
 if(mode==2){vap=.03;for(int i=0;i<3;i++){double Tt=(double[]){0,.7,.9}[i];double sh0=0,sh1=0,ps=0;int K=6;double b1=0;long M0=0;for(int push=0;push<2;push++)for(int r=0;r<K;r++){Z=88172645463325252ULL+r*7919;for(int k=0;k<10;k++)u();init(12,Tt);if(push)for(int x=4;x<16;x++)for(int y=22;y<43;y++)n[1][x][y]=1;long p[3];PN(p);double cx,cy,X,Y;big(&cx,&cy);for(int t=0;t<2000;t++){coll(0);stream(1);}int b=big(&X,&Y);double d=X-cx;d-=L*rint(d/L);if(push){sh1+=d/K;ps+=d*d/K;b1+=b/(double)K;M0=p[1];}else sh0+=d/K;}
   printf("push T %.1f: momentum given %ld to %d resting; cluster after 2000 steps %.0f; centre shift %.2f (spread %.2f), without push %.2f; shift if P/N held: %.0f\n",Tt,M0,441,b1,sh1,sqrt(ps-sh1*sh1),sh0,2000.*M0/(441+M0));}}
 if(mode==3){double cx,cy;J=2;vap=.06;init(14,.9);long e=E();printf("long hold T 0.9:");for(int t=0;t<=50000;t++){if(t%10000==0)printf(" %d:%d",t,big(&cx,&cy));coll(0);stream(1);}printf(" energy same %d\n",E()==e);
  for(J=2;J>=0;J-=2){vap=0;init(-1,.7);for(int x=0;x<L;x++)for(int y=0;y<L;y++){n[0][x][y]=u()<.25;n[1][x][y]=u()<.25;}long p[3],q[3];PN(p);e=E();printf("two kinds J %d N %ld P %ld largest cluster rest/+x (others):",J,p[0],p[1]);for(int t=0;t<=15000;t++){if(t%5000==0){printf("  %d:",t);for(bk=0;bk<5;bk++)printf("%d ",big(&cx,&cy));bk=0;}coll(0);stream(1);}PN(q);printf(" exact %d\n",E()==e&&!memcmp(p,q,sizeof p));}}
}
