#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8;
#define W 1300
#define C 760
#define HW 24
static u8 T[4][4];
static u8 P[W],Q[W],N[W];
static void step(int k){for(;k--;){for(int i=1;i<W-1;i++)N[i]=(T[Q[i-1]][Q[i+1]]+4-P[i])&3;memcpy(P,Q,W);memcpy(Q,N,W);}}
#define BW 16
typedef struct{u8 c[BW],p[BW];}Body; /* canonical: starts at even offset 0 or 1 */
typedef struct{int ok;Body b;int shift;u8 R[90],L[90];}Res; /* outgoing patterns relative to light front */
static void setlaw(int id,int full){int g[6];for(int i=0;i<6;i++){g[i]=id&3;id>>=2;}memset(T,0,sizeof T);T[0][1]=T[1][0]=1;T[0][3]=T[3][0]=3;
 T[1][1]=g[0];T[1][3]=T[3][1]=g[1];T[3][3]=g[2];T[1][2]=T[2][1]=g[3];T[2][3]=T[3][2]=g[4];T[2][2]=g[5];}
static int settled(Res*r,int t,int D){ /* carriers launched at distance D at time 0, t elapsed */
 static u8 P0[W],Q0[W];memcpy(P0,P,W);memcpy(Q0,Q,W);
 /* outside +-HW: clean outgoing */
 for(int i=C+HW;i<W-2;i++)if(P0[i]!=Q0[i+1])return 0; for(int i=C-HW;i>1;i--)if(P0[i]!=Q0[i-1])return 0;
 /* slot parity: carriers only in-class (automatic) */
 int a=C-HW,b=C+HW; for(int i=0;i<3;i++)if(P0[a+i]||Q0[a+i]||P0[b-i]||Q0[b-i])return 0;
 step(12);int ok=1;for(int i=a+3;i<=b-3;i++)if(P[i]!=P0[i]||Q[i]!=Q0[i])ok=0;
 /* also nothing leaks: boundary region empty after 12 */
 memcpy(P,P0,W);memcpy(Q,Q0,W);if(!ok)return 0;
 /* outgoing must have zero-free moving structure: verify one more translation */
 int lo=-1,hi=-1;for(int i=a;i<=b;i++)if(P0[i]||Q0[i]){if(lo<0)lo=i;hi=i;}
 memset(&r->b,0,sizeof(Body));r->shift=0;if(lo>=0){int s=(lo-C)&~1;if(hi-(C+s)>=BW)return 0;for(int i=0;i<BW;i++){r->b.c[i]=Q0[C+s+i];r->b.p[i]=P0[C+s+i];}r->shift=s;}
 for(int i=0;i<90;i++){int j=C+(t-D)-i+44;r->R[i]=(j>C+HW&&j<W)?Q0[j]:0;j=C-(t-D)+i-44;r->L[i]=(j<C-HW&&j>=0)?Q0[j]:0;}
 return 1;}
static void place(const Body*b){memset(P,0,W);memset(Q,0,W);if(b)for(int i=0;i<BW;i++){Q[C+i]=b->c[i];P[C+i]=b->p[i];}}
static Res run(int D){Res r;memset(&r,0,sizeof r);static const int ts[]={72,120};int t=0;for(int k=0;k<2;k++){step(ts[k]-t);t=ts[k];if(settled(&r,t,D)){r.ok=1;break;}}return r;}
/* body occupies C..C+15; launch at distance 36 */
static Res op(const Body*b,int side,int v){place(b);if(side==0){Q[C-36]=v;P[C-37]=v;}else{Q[C+36]=v;P[C+37]=v;}return run(36);}
#define MB 40
static Body B[MB];static int nb;static int nx[MB][5];static Res rs[MB][5];
static int find(const Body*b){for(int i=0;i<nb;i++)if(!memcmp(&B[i],b,sizeof(Body)))return i;return -1;}
static int add(const Body*b){int i=find(b);if(i>=0)return i;if(nb>=MB)return -1;B[nb]=*b;return nb++;}
static int cnt(const Res*r,int*s){*s=0;int n=0;for(int i=0;i<90;i++){n+=(r->R[i]!=0)+(r->L[i]!=0);}return n;}
/* value/side/number signature, ignoring timing */
static void sig(const Res*r,char*o){int k=0;for(int i=0;i<90;i++)if(r->R[i])o[k++]='a'+r->R[i];o[k++]='|';for(int i=0;i<90;i++)if(r->L[i])o[k++]='a'+r->L[i];o[k++]=0;}
int full_out=0;
static int serve(int b,int maxw,int*wit){ /* returns 1 if found */
 static char S[MB][5][200];for(int i=0;i<nb;i++)for(int o=1;o<5;o++)if(nx[i][o]>=0)sig(&rs[i][o],S[i][o]);
 for(int e=0;e<5;e++)for(int f=e+1;f<5;f++){int x=e?nx[b][e]:b,y=f?nx[b][f]:b;if(x<0||y<0||x==y)continue;
  int n=1;for(int len=1;len<=maxw;len++){n*=4;for(int w=0;w<n;w++){int X=x,Y=y,d=0,ok=1,q=w;for(int i=0;i<len;i++){int o=(q&3)+1;q>>=2;if(nx[X][o]<0||nx[Y][o]<0){ok=0;break;}if(strcmp(S[X][o],S[Y][o]))d=1;X=nx[X][o];Y=nx[Y][o];}
    if(ok&&d&&X==b&&Y==b){wit[0]=e;wit[1]=f;wit[2]=len;wit[3]=w;return 1;}}}}
 return 0;}
int main_old(int ac,char**av){int a=atoi(av[1]),z=atoi(av[2]);long nF=0,nS=0,nO=0,inj=0,revb=0,nM=0;
 for(int id=a;id<z;id++){setlaw(id,1);nb=0;Body V;memset(&V,0,sizeof V);add(&V);
  /* vacuum collisions */
  int form=0,fw[4]={0};int val[2]={1,3};int nform=0;
  for(int c=0;c<36;c++){int rr=c%6,ll=c/6;int r1=val[rr&1],r2=rr<2?0:(rr<4?1:3),l1=val[ll&1],l2=ll<2?0:(ll<4?1:3);
   place(0);Q[C-36]=r1;P[C-37]=r1;if(r2){Q[C-38]=r2;P[C-39]=r2;}Q[C+36]=l1;P[C+37]=l1;if(l2){Q[C+38]=l2;P[C+39]=l2;}
   /* clean trains only: check they translate for 10 steps */
   {u8 a0[W],b0[W],q0[W];memcpy(a0,P,W);memcpy(b0,Q,W);step(10);int cl=1;for(int i=20;i<C;i++)if(Q[i]!=b0[i-10])cl=0;for(int i=C;i<W-20;i++)if(Q[i]!=b0[i+10])cl=0;memcpy(P,a0,W);memcpy(Q,b0,W);if(!cl)continue;}
   Res r=run(36);if(r.ok){Body z0;memset(&z0,0,sizeof z0);if(memcmp(&r.b,&z0,sizeof z0)){nform++;if(!form){form=1;fw[0]=r1;fw[1]=r2;fw[2]=l1;fw[3]=l2;}add(&r.b);}}}
  int nformb=nb; /* bodies 1..nformb-1 came from collisions; explore closure */
  int done=0;for(;done<nb;done++)for(int o=1;o<5;o++){rs[done][o]=op(&B[done],(o-1)>>1,((o-1)&1)?3:1);nx[done][o]=rs[done][o].ok?add(&rs[done][o].b):-1;}
  int obsN=nb;int wit[4];int obs=-1,ow[4];if(nformb>1)for(int b=0;b<obsN;b++)if(serve(b,3,wit)){obs=b;memcpy(ow,wit,sizeof ow);break;}
  /* add seeded bodies: up to 6 sites of the even/odd in-class pattern */
  if(nformb<=1){}
  for(int k=1;k<64&&nb<MB;k++){Body b;memset(&b,0,sizeof b);/* values 2 at bits */for(int j=0;j<6;j++)if(k>>j&1){if(j&1)b.p[j]=2;else b.c[j]=2;}
    int s=(k&3)?0:((k&15)?2:4);if(s){Body b2;memset(&b2,0,sizeof b2);for(int i=0;i+s<BW;i++){b2.c[i]=b.c[i+s];b2.p[i]=b.p[i+s];}b=b2;}
    place(&b);step(12);int ok=1;for(int i=0;i<BW;i++)if(Q[C+i]!=b.c[i]||P[C+i]!=b.p[i])ok=0;for(int i=C-12;i<C;i++)if(Q[i]||P[i])ok=0;for(int i=C+BW;i<C+BW+12;i++)if(Q[i]||P[i])ok=0;if(ok)add(&b);}
  for(;done<nb;done++)for(int o=1;o<5;o++){rs[done][o]=op(&B[done],(o-1)>>1,((o-1)&1)?3:1);nx[done][o]=rs[done][o].ok?add(&rs[done][o].b):-1;}
  int sv=-1,sw[4];for(int b=0;b<nb;b++)if(serve(b,3,wit)){sv=b;memcpy(sw,wit,sizeof sw);break;}
  /* controls */
  for(int i=0;i<nb;i++)for(int o=1;o<5;o++)if(nx[i][o]>=0)for(int j=0;j<=i;j++)for(int o2=1;o2<5;o2++)if((j<i||o2<o)&&nx[j][o2]>=0&&rs[i][o].shift==rs[j][o2].shift&&!memcmp(&rs[i][o].b,&rs[j][o2].b,sizeof(Body))&&!memcmp(rs[i][o].R,rs[j][o2].R,90)&&!memcmp(rs[i][o].L,rs[j][o2].L,90))inj++;
  if(id%16==0){int o=1+id/16%4;place(&B[nb-1]);if(o<3){Q[C-36]=P[C-37]=o==1?1:3;}else{Q[C+36]=P[C+37]=o==3?1:3;}u8 p0[W],q0[W];memcpy(p0,P,W);memcpy(q0,Q,W);step(96);u8 x[W];memcpy(x,P,W);memcpy(P,Q,W);memcpy(Q,x,W);step(96);if(memcmp(Q,p0,W)||memcmp(P,q0,W))revb++;}
  nF+=form;nS+=sv>=0;nO+=obs>=0;
  if(form||sv>=0)printf("law %d G11 %d G13 %d G33 %d G12 %d G23 %d G22 %d | form %d (%d of 36; R%d%d L%d%d) bodies %d | serve %d e%d f%d len%d w%d | obs %d e%d f%d len%d w%d\n",id,T[1][1],T[1][3],T[3][3],T[1][2],T[2][3],T[2][2],form,nform,fw[0],fw[1],fw[2],fw[3],nb,sv,sv>=0?sw[0]:-1,sv>=0?sw[1]:-1,sv>=0?sw[2]:-1,sv>=0?sw[3]:-1,obs,obs>=0?ow[0]:-1,obs>=0?ow[1]:-1,obs>=0?ow[2]:-1,obs>=0?ow[3]:-1);
 }
 printf("SUM %d..%d FORM %ld SERVE %ld OBS %ld | controls: injectivity violations %ld reversal failures %ld\n",a,z,nF,nS,nO,inj,revb);}
static int inS[MB];static int outv[MB][5];static int ns;
static int swapset(){ /* bodies 1..nb-1 closed; compute largest swap set */
 for(int i=0;i<nb;i++){inS[i]=i>0;for(int o=1;o<3;o++){outv[i][o]=0;if(nx[i][o]<0)continue;int c=0,v=0;for(int k=0;k<90;k++){if(rs[i][o].R[k]){c++;v=rs[i][o].R[k];}if(rs[i][o].L[k])c+=5;}outv[i][o]=c==1?v:0;}}
 for(int ch=1;ch;){ch=0;for(int i=1;i<nb;i++)if(inS[i]){int ok=1;for(int o=1;o<3;o++)if(nx[i][o]<0||!inS[nx[i][o]]||!outv[i][o])ok=0;
   if(ok){int a=nx[i][1],b=nx[i][2];for(int o=1;o<3;o++)for(int p=1;p<3;p++)if(outv[a][o]==outv[b][p])ok=0;}
   if(!ok){inS[i]=0;ch=1;}}}
 int c=0;for(int i=0;i<nb;i++)c+=inS[i];return c;}
static void build(){nb=0;Body V;memset(&V,0,sizeof V);add(&V);
 for(int k=1;k<256&&nb<MB;k++){Body b;memset(&b,0,sizeof b);for(int j=0;j<8;j++)if(k>>j&1){if(j&1)b.p[j]=2;else b.c[j]=2;}if((k&3)==0)continue;
    place(&b);step(12);int ok=1;for(int i=0;i<BW;i++)if(Q[C+i]!=b.c[i]||P[C+i]!=b.p[i])ok=0;for(int i=C-12;i<C;i++)if(Q[i]||P[i])ok=0;for(int i=C+BW;i<C+BW+12;i++)if(Q[i]||P[i])ok=0;if(ok)add(&b);}
 for(int d=0;d<nb;d++)for(int o=1;o<5;o++){rs[d][o]=op(&B[d],(o-1)>>1,((o-1)&1)?3:1);nx[d][o]=rs[d][o].ok?add(&rs[d][o].b):-1;}ns=swapset();}
static int formedq(){ /* window C-24..C+31 */static u8 P0[W],Q0[W];memcpy(P0,P,W);memcpy(Q0,Q,W);int a=C-24,b=C+31,lo=-1,hi=-1;for(int i=a;i<=b;i++)if(P0[i]||Q0[i]){if(lo<0)lo=i;hi=i;}if(lo<a+3||hi>b-3)return -1;
 step(12);int ok=1;for(int i=a+3;i<=b-3;i++)if(P[i]!=P0[i]||Q[i]!=Q0[i])ok=0;memcpy(P,P0,W);memcpy(Q,Q0,W);if(!ok)return -1;int s=(lo-C)&~1;if(hi-(C+s)>=BW)return -1;Body x;memset(&x,0,sizeof x);for(int i=0;i<BW;i++){x.c[i]=Q0[C+s+i];x.p[i]=P0[C+s+i];}return find(&x);}
/* returns read-out value */
static int assay(int ev,int cue,int*form,int left){ /* config already placed at time 0; event reaches C at t=110; cue 60 behind */
 if(ev){Q[C-110]=ev;P[C-111]=ev;}if(cue){Q[C-170]=cue;P[C-171]=cue;}
 step(72);if(form)*form=formedq();int D=C+40;int t=72;int rd=0;step(200-t);t=200;/* cue in vacuum reaches D at 210 */
 for(;t<260;t++){if(Q[D]&&P[D-1]==Q[D])rd=Q[D];step(1);}return rd;}
int main_cloud(int ac,char**av){int law=atoi(av[1]),n=atoi(av[2]);long lo=0,hi=1L<<(2*n);if(ac>4){lo=atol(av[3]);hi=atol(av[4]);}
 setlaw(law>=0?law:0,1);if(law==-1){for(int i=0;i<4;i++)for(int j=0;j<4;j++)T[i][j]=(i+j)&3;}if(law==-2){for(int i=0;i<4;i++)for(int j=0;j<4;j++)T[i][j]=((i+j)&1)?(i+j)&3:0;}
 build();
 int pre=0,preok=0;for(int i=1;i<nb;i++)if(inS[i]){pre++;place(&B[i]);int a=assay(1,1,0,0);place(&B[i]);int b=assay(3,1,0,0);place(&B[i]);int c=assay(1,0,0,0);place(&B[i]);int d=assay(3,0,0,0);preok+=a&&b&&a!=b&&!c&&!d;}
 place(0);int va=assay(1,1,0,0);place(0);int vb=assay(3,1,0,0);
 long nf=0,nw=0,nwu=0,nany=0,noL=0,sf=0,sw=0;
 for(long k=lo;k<hi;k++){int r[4],f;for(int q=0;q<4;q++){place(0);for(int j=0;j<n;j++){int v=(k>>(2*j))&3;if(j&1)P[C+j]=v;else Q[C+j]=v;}
    int ff;r[q]=assay((q&1)?3:1,(q&2)?0:1,&ff,0);if(q==0){f=ff;if(ff>0)nany++;if(!(ff>0&&inS[ff])){if(q==0&&!0){/* still score unconditional */}}}}
   int w=r[0]&&r[1]&&r[0]!=r[1]&&!r[2]&&!r[3];int F=f>0&&inS[f];nf+=F;nw+=F&&w;nwu+=w;int st=1;for(int j=0;j<n;j++)if((k>>(2*j))&1)st=0;if(st){sf+=F;sw+=F&&w;}}
 printf("law %d n %d clouds %ld: swap bodies %d of %d; prebuilt ok %d/%d; vacuum reads %d %d | any known rest body %ld formed SWAP %ld working&formed %ld (scored working without formed %ld) | of these already at rest at start: formed %ld working %ld\n",law,n,hi-lo,ns,nb,preok,pre,va,vb,nany,nf,nw,nwu-nw,sf,sw);}
#include <stdint.h>
static uint64_t X=88172645463325252ULL;static double U(void){X^=X<<13;X^=X>>7;X^=X<<17;return (X>>11)/9007199254740992.0;}
static u8 bp[W],bq[W];
static void setc(int j,int v){if(j&1)P[C+j]=v;else Q[C+j]=v;}
static int swapname(int f){return f>0&&inS[f];}
static void partA(int cen,double rho,int N){long F=0,Wk=0,FW=0;for(int s=0;s<N;s++){place(0);
  if(rho>0)for(int i=8;i<W-8;i++){int j=i-C;if(U()<rho){int v=1+(int)(U()*3);if(j&1)P[i]=v;else Q[i]=v;}}
  for(int j=-2;j<8;j++)setc(j,0);
  if(cen==0)for(int j=0;j<6;j++)setc(j,(int)(U()*4)); if(cen==1||cen==2)for(int j=0;j<6;j+=2){int v=(rho>0)?(int)(U()*4):(s>>j)&3;setc(j,v);setc(j+1,cen==1?v:(4-v)&3);} if(cen==3){setc(0,2);setc(1,2);}
  memcpy(bp,P,W);memcpy(bq,Q,W);int r[4],f=0;for(int q=0;q<4;q++){memcpy(P,bp,W);memcpy(Q,bq,W);if(1){Q[C-110]=0;P[C-111]=0;Q[C-170]=0;P[C-171]=0;}int ff;r[q]=assay((q&1)?3:1,(q&2)?0:1,&ff,0);if(!q)f=ff;}
  int w=r[0]&&r[1]&&r[0]!=r[1]&&!r[2]&&!r[3];F+=swapname(f);FW+=w&&swapname(f);Wk+=w;}
 printf("A centre %d rho %.3f samples %d formed %ld work&formed %ld scored-any %ld\n",cen,rho,N,F,FW,Wk);}
/* multi-epoch: N carriers from left with spacing sp, first reaches C at t=110 ; outputs collected as sequence of right-moving values crossing D */
#define NE 7
static int stream(const int*e,int n,int sp,int D,int*o,int T){for(int i=0;i<n;i++){int x=C-110-sp*i;Q[x]=e[i];P[x-1]=e[i];}int m=0;for(int t=0;t<T;t++){if(t>=72&&t+C-110-(D)>=-60&&Q[D]&&P[D-1]==Q[D]&&m<40)o[m++]=Q[D];step(1);}return m;}

static int fits(int n1,const int*e1,const int*o1,int n2,const int*e2,const int*o2,int*dd,int*cc){
 for(int c=0;c<2;c++)for(int d=0;d<=8;d++){int g=1;for(int i=0;i<12&&g;i++){ /* last output corresponds to carrier 19 (last arriving) */
   int a=e1[19-i-d],b=e2[19-i-d];if(19-i-d<0){g=0;break;}if(c){a=4-a;b=4-b;}g=o1[n1-1-i]==a&&o2[n2-1-i]==b;}if(g){*dd=d;*cc=c;return 1;}}return 0;}
static int longtest(int D,int*d,int*c){int e[2][20],o[2][80],m[2];for(int r=0;r<2;r++){for(int i=0;i<20;i++)e[r][i]=U()<.5?1:3;memcpy(P,bp,W);memcpy(Q,bq,W);m[r]=stream(e[r],20,24,D,o[r],110+24*19+(D-C)+40);if(m[r]<12)return 0;}
 return fits(m[0],e[0],o[0],m[1],e[1],o[1],d,c);}
int main_z(int ac,char**av){int law=atoi(av[1]);setlaw(law>=0?law:0,1);if(law==-1)for(int i=0;i<4;i++)for(int j=0;j<4;j++)T[i][j]=(i+j)&3;if(law==-2)for(int i=0;i<4;i++)for(int j=0;j<4;j++)T[i][j]=((i+j)&1)?(i+j)&3:0;
 build();char m=av[2][0];int d,c;

 if(m=='1'){for(int b=1;b<nb;b++)if(inS[b]){int lo=99,hi=-1;for(int i=0;i<BW;i++)if(B[b].c[i]||B[b].p[i]){if(lo==99)lo=i;hi=i;}int cl=0;for(int i=0;i<BW;i++)if((i&1)?B[b].c[i]:B[b].p[i])cl=1;if(hi>4||cl)continue;
   for(int v=1;v<4;v+=2){place(&B[b]);int x=C+lo-4;if((x-C)&1){Q[x-1]=v;P[x-2]=v;x--;}else{Q[x]=v;P[x-1]=v;}int t=0;for(;t<60;t+=2){int r=0;for(int i=W-2;i>0;i--)if(Q[i]||P[i]){r=i;break;}/* carrier at r: Q[r]==P[r-1] odd, gap */
      if((Q[r]&1)&&P[r-1]==Q[r]){int u=Q[r],q=0;Q[r]=0;P[r-1]=0;for(int i=r;i>0;i--)if(Q[i]||P[i]){q=i;break;}static u8 a[W],c2[W];memcpy(a,P,W);memcpy(c2,Q,W);step(4);int st=!memcmp(P,a,W)&&!memcmp(Q,c2,W);memcpy(P,a,W);memcpy(Q,c2,W);Q[r]=u;P[r-1]=u;
        if(st&&r-1-q>=3){int l=0;for(int i=1;i<W;i++)if(Q[i]||P[i]){l=i;break;}printf("body %d (span %d..%d) in %d: tau %d out %d new span %d..%d adj %d\n",b,lo,hi,v,t,u,l-C,q-C,(q-l)==1);break;}}
      step(2);}}}}
 if(m=='G'){long tot=0,ok=0,same=0;for(int b=3;b<nb;b++)if(inS[b]){int lo=99,hi=-1;for(int i=0;i<BW;i++)if(B[b].c[i]||B[b].p[i]){if(lo==99)lo=i;hi=i;}int cl=0;for(int i=0;i<BW;i++)if((i&1)?B[b].c[i]:B[b].p[i])cl=1;if(hi>4||cl)continue;
   for(int j=lo-4;j<=hi+4;j++)for(int q=1;q<4;q++){place(&B[b]);if(j&1)P[C+j]=(P[C+j]+q)&3;else Q[C+j]=(Q[C+j]+q)&3;memcpy(bp,P,W);memcpy(bq,Q,W);tot++;step(72);int f=swapname(formedq());same+=f;if(longtest(C+60,&d,&c)&&d>0)ok++;}}
   printf("law %d damage cases %ld: SWAP body at rest afterwards %ld, long service with stored value %ld\n",law,tot,same,ok);}
 if(m=='S'){int cen=atoi(av[3]);double rho=atof(av[4]);int N=atoi(av[5]);long F=0,LF=0,LA=0;for(int s=0;s<N;s++){place(0);if(rho>0)for(int i=8;i<W-8;i++){int j=i-C;if(U()<rho){int v=1+(int)(U()*3);if(j&1)P[i]=v;else Q[i]=v;}}
    for(int j=-2;j<8;j++)setc(j,0);if(cen==0)for(int j=0;j<6;j++)setc(j,(int)(U()*4));if(cen==1||cen==2)for(int j=0;j<6;j+=2){int v=(int)(U()*4);setc(j,v);setc(j+1,cen==1?v:(4-v)&3);}if(cen==3){setc(0,2);setc(1,2);}
    memcpy(bp,P,W);memcpy(bq,Q,W);step(72);int f=swapname(formedq());F+=f;if(longtest(C+60,&d,&c)&&d>0){LA++;LF+=f;}}
   printf("S law %d centre %d rho %.3f n %d formed %ld formed&long %ld long(d>0) %ld\n",law,cen,rho,N,F,LF,LA);}
 if(m=='2'){for(int off=-20;off<=20;off+=2){int ok=0,tot=0;for(int b=1;b<nb;b++)if(inS[b]&&b<9)for(int k=0;k<4;k++){place(&B[b]);int v=k&1?3:1,w=k&2?3:1;Q[C-30]=v;P[C-31]=v;Q[C+30+off]=w;P[C+31+off]=w;step(84);tot++;ok+=swapname(formedq());}printf("offset %d safe %d/%d\n",off,ok,tot);}}

 if(m=='n'){int n=atoi(av[3]),N=atoi(av[4]);long F=0,LF=0;for(int s=0;s<N;s++){place(0);for(int j=0;j<n;j++)setc(j-n/2+2-(n/2)%2,(int)(U()*4));memcpy(bp,P,W);memcpy(bq,Q,W);step(84);int f=swapname(formedq());F+=f;if(f&&longtest(C+60,&d,&c)&&d>0)LF++;}printf("size law %d n %d samples %d formed %ld formed&long %ld\n",law,n,N,F,LF);}
 if(m=='M'){int len=atoi(av[3]);double rho=atof(av[4]);int N=atoi(av[5]);long alive=0;for(int s=0;s<N;s++){place(0);for(int j=0;j<len;j++)setc(j,2);for(int i=0;i<60;i++)if(U()<rho){int v=U()<.5?1:3;int x=C-40-2*i;Q[x]=(Q[x]+v)&3;P[x-1]=(P[x-1]+v)&3;}
    step(300);static u8 a0[W],b0[W];memcpy(a0,P,W);memcpy(b0,Q,W);int f=0;for(int sh=0;sh<=60&&!f;sh+=20){memset(P,0,W);memset(Q,0,W);for(int i=sh;i<W;i++){P[i]=a0[i-sh];Q[i]=b0[i-sh];}f=swapname(formedq());}alive+=f;}printf("noise law %d body length %d rho %.2f samples %d alive after 60 slots %ld\n",law,len,rho,N,alive);}
 if(m=='O'){enum{L=60};for(int tr=0;tr<8;tr++){u8 p[L]={0},q[L]={0},n[L];q[30]=2;p[31]=2;int e[3];for(int i=0;i<3;i++){e[i]=tr>>i&1?3:1;q[20-10*i]=e[i];p[(19-10*i+L)%L]=e[i];}printf("ring values %d%d%d + stored 1: reads ",e[0],e[1],e[2]);
    /* read just before the seam that lies opposite to the body: carrier passing site body+10 .. use moving detector: first carrier found within 12 sites right of body's right end each passage */
    int last=-99,cnt=0;for(int t=0;t<1500&&cnt<20;t++){/* locate carriers as odd values with p behind equal */for(int i=0;i<L;i+=1){if((q[i]&1)&&p[(i+L-1)%L]==q[i]){int b=0;for(int k=7;k>=1;k--)if(q[(i+L-k)%L]==2||(k>1&&p[(i+L-k)%L]==2))b=k;int cl=1;for(int k=1;k<4;k++)if((q[(i+L-k)%L]&1))cl=0;if((b==4||b==5)&&cl&&t-last>6){printf("%d",q[i]);cnt++;last=t;}}}
      for(int i=0;i<L;i++)n[i]=(T[q[(i+L-1)%L]][q[(i+1)%L]]+4-p[i])&3;memcpy(p,q,L);memcpy(q,n,L);}puts("");}}
 if(m=='L'){long F=0,LF=0,LN=0,hF[2][9]={0},hN[2][9]={0};long a=atol(av[3]),z=atol(av[4]);place(0);memcpy(bp,P,W);memcpy(bq,Q,W);int v=longtest(C+60,&d,&c);printf("vacuum ok %d d %d c %d\n",v,v?d:-1,v?c:-1);
  for(int b=1,k=0;b<nb&&k<4;b++)if(inS[b]){place(&B[b]);memcpy(bp,P,W);memcpy(bq,Q,W);v=longtest(C+60,&d,&c);printf("prebuilt %d ok %d d %d c %d\n",b,v,v?d:-1,v?c:-1);k++;}
  for(long k=a;k<z;k++){place(0);for(int j=0;j<6;j++)setc(j,(k>>(2*j))&3);memcpy(bp,P,W);memcpy(bq,Q,W);step(72);int f=swapname(formedq());F+=f;if(longtest(C+60,&d,&c)){if(f){LF++;hF[c][d]++;}else{LN++;hN[c][d]++;}}}
  printf("law %d clouds %ld formed %ld formed&long %ld unformed&long %ld\n",law,z-a,F,LF,LN);for(int q=0;q<2;q++){printf(" c%d formed by d:",q);for(int i=0;i<9;i++)printf(" %ld",hF[q][i]);printf("  unformed by d:");for(int i=0;i<9;i++)printf(" %ld",hN[q][i]);puts("");}}
 if(m=='C'){int N=atoi(av[3]);X^=777;long F1=0,F2=0,FF=0,LF=0,h[2][9]={0};for(int s=0;s<N;s++){place(0);for(int j=0;j<6;j++){setc(j,(int)(U()*4));int v=(int)(U()*4);if(j&1)P[C+80+j]=v;else Q[C+80+j]=v;}memcpy(bp,P,W);memcpy(bq,Q,W);
   step(156);int f=swapname(formedq());memcpy(P,bp,W);memcpy(Q,bq,W);step(156);memmove(P,P+80,W-80);memmove(Q,Q+80,W-80);int g=swapname(formedq());F1+=f;F2+=g;FF+=f&&g;if(f&&g&&longtest(C+140,&d,&c)){LF++;h[c][d]++;}}
  printf("law %d cloud pairs %d: left formed %ld right formed %ld both %ld both&long %ld\n",law,N,F1,F2,FF,LF);for(int q=0;q<2;q++){printf(" c%d by d:",q);for(int i=0;i<9;i++)printf(" %ld",h[q][i]);puts("");}}
}
int main(){int base=482;for(int i=-1;i<6;i++)for(int v=0;v<4;v++){int id=base;if(i<0){if(v)continue;}else{if(((base>>(2*i))&3)==v)continue;id=(base&~(3<<(2*i)))|(v<<(2*i));}setlaw(id,1);build();printf("law %d swap bodies %d of %d\n",id,ns,nb);}}
