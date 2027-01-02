#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
static uint64_t s[2]={88172645463325252ULL,1234567};
static inline uint64_t rn(){uint64_t a=s[0],b=s[1];s[0]=b;a^=a<<23;s[1]=a^b^(a>>17)^(b>>26);return s[1]+b;}
static inline double U(){return (rn()>>11)*(1.0/9007199254740992.0);}
static inline int R(int n){return rn()%n;}
enum{I,SR,SL,Z0,Z1,Z2};
static unsigned char T[1296][81]; 
/* level-n gadget on positions a.. , time t0: recursive substitution */
static int p6(int n){int r=1;while(n--)r*=6;return r;} static int p3(int n){int r=1;while(n--)r*=3;return r;}
static void G(char g,int n,int a,int t0){
 int w=p3(n);
 if(n==0){ if(g=='X')T[t0][a]=I; if(g=='Y'){T[t0][a]=SR;T[t0][a+1]=SL;} if(g=='Z'){T[t0][a]=Z0;T[t0][a+1]=Z1;T[t0][a+2]=Z2;} return;}
 int u=w/3,d=p6(n-1); int k=(g=='X')?1:(g=='Y')?2:3;
 for(int i=0;i<k;i++)G('Z',n-1,a+i*w,t0);
 if(g=='X'){for(int j=1;j<6;j++)for(int i=0;i<3;i++)G('X',n-1,a+i*u,t0+j*d);}
 if(g=='Y'){ /* swap two blocks of 3 : layers of neighbour swaps at 2;1,3;0,2,4;1,3;2 */
  int L[5][3]={{2,-1,-1},{1,3,-1},{0,2,4},{1,3,-1},{2,-1,-1}};
  for(int j=0;j<5;j++){char us[6]={0};for(int q=0;q<3;q++)if(L[j][q]>=0){G('Y',n-1,a+L[j][q]*u,t0+(j+1)*d);us[L[j][q]]=us[L[j][q]+1]=1;}
   for(int i=0;i<6;i++)if(!us[i])G('X',n-1,a+i*u,t0+(j+1)*d);}}
 if(g=='Z'){ /* transpose 3x3 : layers {2,5},{1,3?..} */
  int L[5][3]={{2,5,-1},{1,3,6},{4,-1,-1},{3,5,-1},{2,-1,-1}}; /* transposition of 3x3 in 5 layers */
  for(int j=0;j<5;j++){char us[9]={0};for(int q=0;q<3;q++)if(L[j][q]>=0){G('Y',n-1,a+L[j][q]*u,t0+(j+1)*d);us[L[j][q]]=us[L[j][q]+1]=1;}
   for(int i=0;i<9;i++)if(!us[i])G('X',n-1,a+i*u,t0+(j+1)*d);}}
}
static inline int maj3(int a,int b,int c){return (b==c)?b:a;}
#define W 27
static int rx[W][81],rt[W][81],nx[W][81],nt[W][81]; static unsigned char v[W][81],nv[W][81];
static int dec(unsigned char*b,int L){unsigned char c[81];memcpy(c,b,L);while(L>1){for(int i=0;i<L/3;i++)c[i]=(c[3*i]+c[3*i+1]+c[3*i+2]>=2);L/=3;}return c[0];}
static inline int act(int g,unsigned char*r,int x,int L){int l=(x+L-1)%L,rr=(x+1)%L;switch(g){case I:return r[x];case SR:return r[rr];case SL:return r[l];
 case Z0:return r[x]+r[rr]+r[(x+2)%L]>=2;case Z1:return r[l]+r[x]+r[rr]>=2;default:return r[(x+L-2)%L]+r[l]+r[x]>=2;}}
int main(int c,char**a){
 if(!strcmp(a[1],"geo")){ /* E1-E4 on registers alone: wrong=1 with random wrong words */
  int L=27,P=216;int bad=0,cases=0; 
  for(int mode=0;mode<2;mode++){int left=0,out=0,late=0,N=400;
   for(int k=0;k<N;k++){int S=1+R(8);static int w[60][60],q[60][60];memset(w,0,sizeof w);
    int hx=0,hy=0,hs=-1; if(mode==0||1)for(int i=0;i<S;i++)for(int j=0;j<S;j++)if(U()<0.8){w[20+i][20+j]=1;if(i+j>hs)hs=i+j;}
    int tt=0,alive=1;for(;tt<200&&alive;tt++){alive=0;for(int y=1;y<59;y++)for(int x=1;x<59;x++){int A=w[y][x],B=mode?w[y][x-1]:w[y+1][x],C=w[y][x+1];q[y][x]=A+B+C>=2;}
      for(int y=1;y<59;y++)for(int x=1;x<59;x++){w[y][x]=q[y][x];if(q[y][x]){alive=1;if(mode==0&&(x<20||y<20||(x-20)+(y-20)>hs-tt-1))out++;}}}
    if(alive)left++;if(mode==0&&tt>hs+2)late++;}
   printf("%s: %d blobs, survive 200 ticks %d, leave shrinking triangle %d, later than size+1 %d\n",mode?"control self/W/E":"Toom self/N/E",N,left,out,late);}
  /* E1 real words, all sites, 40 wrong words each */
  for(int y0=0;y0<W;y0++)for(int x0=0;x0<L;x0++)for(int z=0;z<40;z++){for(int y=0;y<W;y++)for(int x=0;x<L;x++){rx[y][x]=x;rt[y][x]=5;}
    rx[y0][x0]=R(L);rt[y0][x0]=R(P);cases++;int w=0;
    for(int y=0;y<W;y++)for(int x=0;x<L;x++){int n=(y+1)%W,e=(x+1)%L;int X=maj3(rx[y][x],rx[n][x],(rx[y][e]+L-1)%L),TT=(maj3(rt[y][x],rt[n][x],rt[y][e])+1)%P;if(X!=x||TT!=6)w++;}
    bad+=w>0;}
  printf("E1 one wrong word: %d cases, not repaired after one tick: %d\n",cases,bad);
  for(int s0=3;s0<=9;s0+=3){char w[40]={0},q[40];for(int i=0;i<s0;i++)w[i]=1;long wrong=0;int faults=s0;for(int t=0;t<100;t++){for(int i=0;i<39;i++){int A=w[i],E=w[i+1];q[i]=A+E>=2;}q[39]=0;q[s0-1]=1;faults++;memcpy(w,q,40);for(int i=0;i<40;i++)wrong+=w[i];}printf("E3 row %d: faults %d, wrong places %ld\n",s0,faults,wrong);}
  {static int w[W][27],q[W][27];for(int st=0;st<2;st++){for(int y=0;y<W;y++)for(int x=0;x<27;x++)w[y][x]=x>=5&&x<9&&(st==0||y<20);int t,n=1;for(t=0;t<500&&n;t++){n=0;for(int y=0;y<W;y++)for(int x=0;x<27;x++)q[y][x]=w[y][x]+w[(y+1)%W][x]+w[y][(x+1)%27]>=2;memcpy(w,q,sizeof w);for(int y=0;y<W;y++)for(int x=0;x<27;x++)n+=w[y][x];}printf("E4 strip %s: wrong left %d after %d ticks\n",st?"with a gap (control)":"winding",n,t);}}
  return 0;}
 if(!strcmp(a[1],"blk")){int n=atoi(a[2]),j=atoi(a[3]),adv=atoi(a[4]),N=atoi(a[5]);int L=p3(n),P=p6(n);G('X',n,0,0);int B=p3(j),D=p6(j),lost=0,res=0;
  for(int k=0;k<N;k++){unsigned char b[81]={0},d[81];int x0=R(L),t0=R(P);for(int t=0;t<3*P;t++){for(int x=0;x<L;x++){int in=((x-x0+L)%L<B)&&t>=t0&&t<t0+D;d[x]=act(in?T[R(P)][R(L)]:T[t%P][x],b,x,L);if(in)d[x]=adv?1:R(2);}memcpy(b,d,L);}
   int m=0;for(int x=0;x<L;x++)m+=b[x];lost+=dec(b,L);res+=m>0;}
  printf("L=%d block 3^%d x 6^%d %s: %d places, record lost %d, any error left %d\n",L,j,j,adv?"all set to 1":"random",N,lost,res);return 0;}
 int n=atoi(a[1]),mode=atoi(a[2]);double ed=atof(a[3]),es=atof(a[4]),et=atof(a[5]);int per=atoi(a[6]);s[0]^=atoi(a[7])*2654435761ULL;for(int i=0;i<20;i++)rn();
 int L=p3(n),P=p6(n);G('X',n,0,0);
 /* self check: clean circuit repairs every single and keeps 0/1 ; instruction pairs consistent */
 {int bd=0;for(int t=0;t<P;t++)for(int x=0;x<L;x++){if(T[t][x]==SR&&T[t][x+1]!=SL)bd++;if(T[t][x]==Z0&&T[t][x+2]!=Z2)bd++;}
  int f=0;for(int x0=0;x0<L;x0++)for(int x1=x0;x1<L;x1++){unsigned char b[81]={0},d[81];b[x0]=1;b[x1]=1;for(int t=0;t<P;t++){for(int x=0;x<L;x++)d[x]=act(T[t][x],b,x,L);memcpy(b,d,L);}int m=0;for(int x=0;x<L;x++)m+=b[x];f+=m>0;}
  if(a[7][0]=='1'&&a[7][1]==0)printf("selfcheck L=%d: bad pairs %d, one/two starting errors left over %d\n",L,bd,f);}
 for(int y=0;y<W;y++)for(int x=0;x<L;x++){rx[y][x]=x;rt[y][x]=0;v[y][x]=0;}
 long fail=0,wr=0,wi=0,pairs=0;double q=es; 
 for(int k=0;k<per;k++){for(int t=0;t<P;t++){
   for(int y=0;y<W;y++)for(int x=0;x<L;x++){
     int X,Q; if(mode==0||mode==2){X=x;Q=t;if(mode==2&&U()<q){X=R(L);Q=R(P);}}else{X=rx[y][x];Q=rt[y][x];}
     int w=(X!=x||Q!=t);wr+=w; if(w&&(mode==1)){int e=(x+1)%L;if(rx[y][e]!=e||rt[y][e]!=t)pairs++;}
     wi+=T[Q][X]!=T[t][x];
     int b=act(T[Q][X],v[y],x,L);if(U()<ed)b^=1;nv[y][x]=b;
     if(mode==1||mode==3){int yn=(y+1)%W,e=(x+1)%L;
       if(mode==1){nx[y][x]=maj3(rx[y][x],rx[yn][x],(rx[y][e]+L-1)%L);nt[y][x]=(maj3(rt[y][x],rt[yn][x],rt[y][e])+1)%P;}
       else{nx[y][x]=rx[y][x];nt[y][x]=(rt[y][x]+1)%P;}
       if(es>0&&U()<es){nx[y][x]=R(L);nt[y][x]=R(P);} if(et>0&&U()<et)nt[y][x]=(nt[y][x]+P-1)%P;}}
   memcpy(v,nv,sizeof v);if(mode==1||mode==3){memcpy(rx,nx,sizeof rx);memcpy(rt,nt,sizeof rt);}}
  for(int y=0;y<W;y++)if(dec(v[y],L)){fail++;memset(v[y],0,L);}}
 double N=(double)per*P*W*L,rp=fail/(double)per/W;
 printf("L=%d mode=%d ed=%.4f es=%.4f et=%.4f: wrong word %.5f, wrong instr %.5f, neighbour-pairs/density^2 %.1f; losses %ld in %ld row-periods = %.2e per period, %.2e per tick\n",L,mode,ed,es,et,wr/N,wi/N,wr?pairs/N/(wr/N*wr/N):0,fail,(long)per*W,rp,rp/P);
}
