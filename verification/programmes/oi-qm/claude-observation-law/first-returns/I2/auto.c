#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8;
#define W 420
#define C 210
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
static void pb(const Body*b){int l=BW;while(l>0&&!b->c[l-1]&&!b->p[l-1])l--;for(int i=0;i<l;i++)printf("%d",b->c[i]);printf("/");for(int i=0;i<l;i++)printf("%d",b->p[i]);}
int main(int ac,char**av){setlaw(atoi(av[1]),1);int lim=atoi(av[2]);nb=0;Body V;memset(&V,0,sizeof V);add(&V);int val[2]={1,3};
 for(int c=0;c<36;c++){int rr=c%6,ll=c/6;int r1=val[rr&1],r2=rr<2?0:(rr<4?1:3),l1=val[ll&1],l2=ll<2?0:(ll<4?1:3);
   place(0);Q[C-36]=r1;P[C-37]=r1;if(r2){Q[C-38]=r2;P[C-39]=r2;}Q[C+36]=l1;P[C+37]=l1;if(l2){Q[C+38]=l2;P[C+39]=l2;}
   {u8 a0[W],b0[W];memcpy(a0,P,W);memcpy(b0,Q,W);step(10);int cl=1;for(int i=20;i<C;i++)if(Q[i]!=b0[i-10])cl=0;for(int i=C;i<W-20;i++)if(Q[i]!=b0[i+10])cl=0;memcpy(P,a0,W);memcpy(Q,b0,W);if(!cl)continue;}
   Res r=run(36);char s[200];if(r.ok){sig(&r,s);int k=add(&r.b);printf("vac R%d%d L%d%d -> body %d out %s\n",r1,r2,l1,l2,k,s);}else printf("vac R%d%d L%d%d -> lost\n",r1,r2,l1,l2);}
 for(int i=0;i<nb&&i<lim;i++){printf("body %d ",i);pb(&B[i]);for(int o=1;o<5;o++){Res r=op(&B[i],(o-1)>>1,((o-1)&1)?3:1);char s[200];if(r.ok){sig(&r,s);printf("  %c%d->%d(%+d) %s",o<3?'R':'L',(o&1)?1:3,add(&r.b),r.shift,s);}else printf("  %c%d->lost",o<3?'R':'L',(o&1)?1:3);}puts("");}
}
