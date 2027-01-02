#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define N 64
typedef long long L; typedef __int128 LL;
int n,ntp=1,form=1,var=0; L a=100,w=30; L x[N][2],y[N][2],H[N]; char b[N][N][2]; int chg;
static inline L ab(L v){return v<0?-v:v;}
static int in(L*e,L r){return ab(e[0])<=r&&ab(e[1])<=r;}
static void er(L X[N][2],int i,int j,int t,L*e){e[0]=X[j][0]-X[i][0]-(t==0?a:0);e[1]=X[j][1]-X[i][1]-(t==1?a:0);}
void T(){static int ci[N*N],cj[N*N],ct[N*N];static L V[N*N];int m=0,cnt[N]={0},deg[N]={0};
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j)for(int t=0;t<ntp;t++){ if(b[i][j][t]){deg[i]++;deg[j]++;}
  L e[2],f[2];er(x,i,j,t,e);if(var&&!in(e,3*w))continue; er(y,i,j,t,f);if(var&&!in(f,3*w))continue; int p=in(e,w),q=in(f,w); int c=var?!(p&&q):(p!=q);
  if(c){ci[m]=i;cj[m]=j;ct[m]=t;V[m]=e[0]*f[0]+e[1]*f[1]-w*w;m++;cnt[i]++;cnt[j]++;}}
 if(0)abort();
 for(int k=0;k<m;k++){int i=ci[k],j=cj[k],t=ct[k];if(cnt[i]>1||cnt[j]>1)continue;
  if(b[i][j][t]){if(H[i]+V[k]>=0){b[i][j][t]=0;H[i]+=V[k];chg++;}}
  else if(form&&deg[i]<2&&deg[j]<2&&H[i]-V[k]>=0){b[i][j][t]=1;H[i]-=V[k];chg++;}}}
void kick(L X[N][2],L F[N][2]){memset(F,0,sizeof(L)*2*N);for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int t=0;t<ntp;t++)if(b[i][j][t]){L e[2];er(X,i,j,t,e);for(int k=0;k<2;k++){F[i][k]+=e[k];F[j][k]-=e[k];}}}
void M(L u[N][2],L v[N][2]){L F[N][2];kick(v,F);for(int i=0;i<n;i++)for(int k=0;k<2;k++){L z=2*v[i][k]-u[i][k]+F[i][k];u[i][k]=v[i][k];v[i][k]=z;}}
void step(){T();M(x,y);} void back(){M(y,x);T();}
L E2(){L E=0;for(int i=0;i<n;i++){E+=H[i];for(int k=0;k<2;k++)E+=(y[i][k]-x[i][k])*(y[i][k]-x[i][k]);}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int t=0;t<ntp;t++)if(b[i][j][t]){L e[2],f[2];er(x,i,j,t,e);er(y,i,j,t,f);E+=e[0]*f[0]+e[1]*f[1]-w*w;}return E;}
L P(int lo,int hi,int k){L s=0;for(int i=lo;i<hi;i++)s+=y[i][k]-x[i][k];return s;}
int lab[N];void comp(){for(int i=0;i<n;i++)lab[i]=i;for(int c=1;c;){c=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int t=0;t<ntp;t++)if(b[i][j][t]&&lab[i]!=lab[j]){int m=lab[i]<lab[j]?lab[i]:lab[j];lab[i]=lab[j]=m;c=1;}}}
int whole(int lo,int hi){comp();for(int i=0;i<n;i++)if((lab[i]==lab[lo])!=(i>=lo&&i<hi))return 0;return 1;}
void clr(){memset(x,0,sizeof x);memset(y,0,sizeof y);memset(H,0,sizeof H);memset(b,0,sizeof b);chg=0;}
void chain(int lo,int m,L x0){for(int i=0;i<m;i++){x[lo+i][0]=y[lo+i][0]=x0+a*i;if(i)b[lo+i-1][lo+i][0]=1;}}
int bad=0,nback=0;L qx[N][2],qy[N][2],qH[N];char qb[N][N][2];void keep(){memcpy(qx,x,sizeof x);memcpy(qy,y,sizeof y);memcpy(qH,H,sizeof H);memcpy(qb,b,sizeof b);}int diff(){return memcmp(qx,x,sizeof x)||memcmp(qy,y,sizeof y)||memcmp(qH,H,sizeof H)||memcmp(qb,b,sizeof b);}
void T_(){T();}
int main(int c,char**v){int mode=atoi(v[1]);
 if(mode==2)for(var=0;var<2;var++){for(int m=1;m<=3;m++){printf("rule %s push %d steps, smallest breaking d for N=2..8:",var?"Q'":"Q",m);
   for(int nb=2;nb<=8;nb++){int got=0;for(L d=1;d<=3*w&&!got;d++)for(int s=-1;s<2;s+=2){n=nb;clr();chain(0,n,0);for(int t=0;t<4*n+4;t++){if(t<m)y[0][0]+=s*d;step();if(!whole(0,n)){got=s*d;break;}}if(got)break;}printf(" %d",got);}printf("\n");}}
 if(mode==3||mode==4)for(var=0;var<2;var++)for(form=1;form>=0;form--)for(int nb=1;nb<=4;nb++){int M0=12,sh=0,ok=0,med=0,fus=0,wav=0,oth=0,zero=0,okw=0;L exD=0,exg=0,exP=0;L smin=999;
   for(L D=3;D<=60;D+=3)for(L g=w+1;g<=w+(mode==3?30:D);g+=mode==3?3:(D+5)/6){n=M0+nb;clr();chain(0,M0,0);chain(M0,nb,(M0-1)*a+a+g);
     if(mode==3){y[0][0]+=D;}else for(int i=M0;i<n;i++)y[i][0]-=D;
     L E=E2(),P0=P(0,n,0);L sx[N][2],sy[N][2];memcpy(sx,x,sizeof x);memcpy(sy,y,sizeof y);
     for(int t=0;t<400;t++)step(); if(E2()!=E||P(0,n,0)!=P0)bad++; for(int i=0;i<n;i++)if(H[i]<0)bad++;
     sh++;int W=whole(M0,n),Me=whole(0,M0);L PB=P(M0,n,0);
     L kin=0;if(Me){L Pm=P(0,M0,0);L Ei=0;for(int i=0;i<M0;i++){Ei+=(y[i][0]-x[i][0])*(y[i][0]-x[i][0]);if(i+1<M0)Ei+=(x[i+1][0]-x[i][0]-a)*(y[i+1][0]-y[i][0]-a);}kin=Ei*M0-Pm*Pm;}
     if(W&&(mode==3?PB!=0:PB!=-nb*D)){ok++;if(Me)okw+=kin>0;if(D<smin)smin=D;if(!exD){exD=D;exg=g;exP=PB;}}
     else if(W)zero++; else if(whole(0,n))fus++; else oth++;
     if(sh%7==0){for(int t=0;t<400;t++)back();if(memcmp(sx,x,sizeof x)||memcmp(sy,y,sizeof y)){int d=0;for(int i=0;i<n;i++)d|=x[i][0]!=sx[i][0]||y[i][0]!=sy[i][0];bad+=d;}}}
   printf("%s rule %s bonding %d body %d: shots %d | body whole, apart, momentum changed %d (medium whole and waving too %d) | untouched %d | all one %d | other %d | first case D=%lld gap=%lld P=%lld | bad %d\n",mode==3?"wave->body":"body->medium",var?"Q'":"Q",form,nb,sh,ok,okw,zero,fus,oth,exD,exg,exP,bad);}
 if(mode==5)for(var=0;var<2;var++)for(int dim=1;dim<=2;dim++)for(form=1;form>=0;form--){int hist[N]={0},big=0;L Hs=0;int early=0;
   for(int r=0;r<10;r++){srand(r+1);n=60;ntp=dim;clr();L Lx=dim==1?6000:900;for(int i=0;i<n;i++){x[i][0]=rand()%Lx;x[i][1]=dim==2?rand()%Lx:0;y[i][0]=x[i][0]+rand()%41-20;y[i][1]=dim==2?x[i][1]+rand()%41-20:0;}
     L E=E2(),P0=P(0,n,0),P1=P(0,n,1);L sx[N][2];memcpy(sx,x,sizeof x);
     for(int t=0;t<2000;t++){step();if(t==100){for(int i=0;i<n;i++)for(int j=0;j<n;j++)early+=b[i][j][0]+b[i][j][1];}}
     if(E2()!=E||P(0,n,0)!=P0||P(0,n,1)!=P1)bad++;for(int i=0;i<n;i++){if(H[i]<0)bad++;Hs+=H[i];}
     comp();int sz[N]={0};for(int i=0;i<n;i++)sz[lab[i]]++;for(int i=0;i<n;i++)if(sz[i])hist[sz[i]]++;
     if(r<2){for(int t=0;t<2000;t++)back();for(int i=0;i<n;i++)if(x[i][0]!=sx[i][0]||x[i][1]!=sx[i][1]){bad++;break;}}}
   printf("gas rule %s dim %d bonding %d: bonds at step 100: %d ; bodies by size after 2000 steps (10 gases of 60):",var?"Q'":"Q",dim,form,early);for(int s=1;s<N;s++)if(hist[s])printf(" %d:%d",s,hist[s]);printf(" | mean heat %.1f | bad %d\n",Hs/600.,bad);}

 if(mode==6)for(var=0;var<2;var++)for(form=1;form>=0;form--)for(int nb=1;nb<=4;nb++)for(int h=0;h<=900;h+=h?600:300){int M0=12,sh=0,ok=0,un=0,fus=0,oth=0,stir=0;int bym[7]={0};L exD=0,exg=0,exP=0,exm=0;
   for(int m=0;m<=6;m++)for(L D=3;D<=30;D+=3)for(L g=w+1;g<=w+30;g+=4){if(!m&&D>3)break;n=M0+nb;clr();chain(0,M0,0);chain(M0,nb,(M0-1)*a+a+g);for(int i=0;i<n;i++)H[i]=h;
     L E=0,P0=m*D;int tch=0;for(int t=0;t<400;t++){if(t<m)y[0][0]+=D;if(t==m){E=E2();keep();}step();}
     if(E2()!=E||P(0,n,0)!=P0)bad++;for(int i=0;i<n;i++)if(H[i]<0)bad++;
     int W=whole(M0,n);L PB=P(M0,n,0);int full=whole(0,n);if(m&&(D+g)%5==0){for(int t=m;t<400;t++)back();bad+=diff();nback++;}if(!m){if(!W||PB)stir++;continue;}
     sh++;if(W&&PB){ok++;bym[m]++;if(!exD){exD=D;exg=g;exP=PB;exm=m;}}else if(W)un++;else if(full)fus++;else oth++;}
   printf("[run back %d] ",nback);printf("wave train rule %s bonding %d body %d H0 %d: shots %d | whole,apart,moving %d (by m:%d %d %d %d %d %d) | whole, no momentum %d | joined %d | other %d | first m=%lld D=%lld g=%lld P=%lld | no-wave control moved %d | bad %d\n",var?"Q'":"Q",form,nb,h,sh,ok,bym[1],bym[2],bym[3],bym[4],bym[5],bym[6],un,fus,oth,exm,exD,exg,exP,stir,bad);}
 if(mode==7)for(var=0;var<2;var++)for(int dim=1;dim<=2;dim++)for(int vv=2;vv<=20;vv=vv==2?5:vv*4)for(int h=0;h<=300;h+=300){int hs[3][N]={{0}};int T1[3]={100,2000,6000};
   for(int r=0;r<5;r++){srand(r+1);n=60;ntp=dim;clr();L Lx=dim==1?6000:900;for(int i=0;i<n;i++){H[i]=h;x[i][0]=rand()%Lx;x[i][1]=dim==2?rand()%Lx:0;y[i][0]=x[i][0]+rand()%(2*vv+1)-vv;y[i][1]=dim==2?x[i][1]+rand()%(2*vv+1)-vv:0;}
     L E=E2(),P0=P(0,n,0);int t=0;for(int q=0;q<3;q++){for(;t<T1[q];t++)step();comp();int sz[N]={0};for(int i=0;i<n;i++)sz[lab[i]]++;for(int i=0;i<n;i++)if(sz[i])hs[q][sz[i]]++;}
     if(E2()!=E||P(0,n,0)!=P0)bad++;}
   printf("gas %s dim %d vmax %d H0 %d bodies >=2 / >=3 / largest at 100,2000,6000 (5 gases):",var?"Q'":"Q",dim,vv,h);for(int q=0;q<3;q++){int A=0,B=0,m=0;for(int s=2;s<N;s++)if(hs[q][s]){A+=hs[q][s];if(s>2)B+=hs[q][s];m=s;}printf("  %d/%d/%d",A,B,m);}printf(" bad %d\n",bad);}

 #define NB ({int z=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)z+=b[i][j][0]+b[i][j][1];z;})
 if(mode==8)for(var=0;var<2;var++)for(int nb=2;nb<=4;nb++){int sh=0,br=0,all=0,viol=0;L dmin=0,fd=0,fg=0;int coldout=0,done=0;
  for(L d=1;d<=200;d++)for(L g=0;g<d;g+=5){n=nb+1;clr();x[0][0]=-a-3*w-1-g;y[0][0]=x[0][0]+d;chain(1,nb,0);int B0=nb-1;int TT=(nb+4)*a*2/d+60;keep();for(int t=0;t<TT;t++)step();if((d+g)%7==0){static L wx[N][2],wy[N][2],wH[N];static char wb[N][N][2];memcpy(wx,x,sizeof x);memcpy(wy,y,sizeof y);memcpy(wH,H,sizeof H);memcpy(wb,b,sizeof b);for(int t=0;t<TT;t++)back();bad+=diff();nback++;memcpy(x,wx,sizeof x);memcpy(y,wy,sizeof y);memcpy(H,wH,sizeof H);memcpy(b,wb,sizeof b);}sh++;int B=NB;
    if(B<B0){br++;if(!dmin)dmin=d;if(d*d*nb<w*w*(nb+1))viol++;}
    if(B==0){all++;int hh=0;for(int i=0;i<n;i++)hh+=H[i]!=0;coldout+=!hh;
      if(!done){done=1;fd=d;fg=g;L u[N][2];memcpy(u,x,sizeof x);memcpy(x,y,sizeof x);memcpy(y,u,sizeof x);/* turned round; law is M after T so apply M first */
        printf("  turned round: loose start x=%lld %lld %lld p=%lld %lld %lld H=%lld %lld %lld ;",x[0][0],x[1][0],x[2][0],y[0][0]-x[0][0],y[1][0]-x[1][0],y[2][0]-x[2][0],H[0],H[1],H[2]);
        for(int t=0;t<(nb+4)*a*2/d+60;t++)step();int w1=0;w1=NB;for(int t=0;t<10000;t++)step();printf(" bonds after: %d, after 10000 more: %d, pair whole %d, p=%lld %lld %lld H=%lld %lld %lld\n",w1,NB,whole(1,nb+1),y[0][0]-x[0][0],y[1][0]-x[1][0],y[2][0]-x[2][0],H[0],H[1],H[2]);}}}
  printf("projectile rule %s body %d: shots %d, fewer bonds %d (smallest d %lld, below bound %d), all loose %d (of which with no heat left %d; first d=%lld g=%lld) run back %d bad %d\n",var?"Q'":"Q",nb,sh,br,dmin,viol,all,coldout,fd,fg,nback,bad);}
 if(mode==9){long chk=0,v1=0,v2=0;for(var=0;var<2;var++)for(int dim=1;dim<=2;dim++){printf("inner motion rule %s dim %d smallest v that lost a bond, N=2..8:",var?"Q'":"Q",dim);ntp=dim;for(int nb=2;nb<=8;nb++){int got=0;for(int v=2;v<=120&&!got;v+=2)for(int r=0;r<30;r++){srand(r*1000+v);n=nb;clr();for(int i=0;i<n;i++){if(i){int t=dim==2?rand()%2:0;b[i-1][i][t]=1;for(int k=0;k<2;k++)x[i][k]=x[i-1][k]+(k==t?a:0);}for(int k=0;k<dim;k++)y[i][k]=x[i][k]+rand()%(2*v+1)-v;}
     for(int t=0;t<60;t++){step();L Hs=0;for(int i=0;i<n;i++)Hs+=H[i];L A=(E2()-Hs+w*w*NB)*n,p=P(0,n,0),q=P(0,n,1);chk++;v1+=A<p*p+q*q;v2+=A<2*(p*p+q*q);}
     if(NB<nb-1){got=v;break;}}printf(" %d",got);}printf("\n");}printf("bound checked on %ld states: violated %ld ; control with 2P^2/N violated %ld\n",chk,v1,v2);}
 if(mode==10){var=0;int cnt=0,dist=0,pers=0;static L S[200][64];for(L D=31;D<=90;D++){n=13;clr();chain(0,12,0);chain(12,1,12*a+31);y[12][0]-=D;for(int t=0;t<400;t++)step();if(!whole(0,12)||!whole(12,13))continue;L z[24];for(int i=0;i<12;i++){z[2*i]=x[i][0]-x[0][0];z[2*i+1]=y[i][0]-x[i][0];}L Pm=P(0,12,0);if(Pm==0)continue;for(int t=0;t<24;t++)step();int same=1;for(int i=0;i<12;i++)same&=z[2*i]==x[i][0]-x[0][0]&&z[2*i+1]==y[i][0]-x[i][0];pers+=same;int nw=1;for(int k=0;k<cnt;k++)nw&=memcmp(S[k],z,sizeof z)!=0;memcpy(S[cnt++],z,sizeof z);dist+=nw;}
   printf("trace: speeds 31..90 with medium and hitter whole, apart, and medium pushed: %d ; different inner states %d ; unchanged one period later %d\n",cnt,dist,pers);}

 if(mode==11){for(var=0;var<2;var++){int nb=3,done=0;for(L d=30;d<=200&&!done;d++)for(L g=0;g<d&&!done;g+=5){n=nb+1;clr();x[0][0]=-a-3*w-1-g;y[0][0]=x[0][0]+d;chain(1,nb,0);int T=(nb+4)*a*2/d+60;for(int t=0;t<T;t++)step();if(NB<nb-1){done=1;L u[N][2];
   printf("rule %s d=%lld g=%lld pieces (turned round): ",var?"Q'":"Q",d,g);memcpy(u,x,sizeof x);memcpy(x,y,sizeof x);memcpy(y,u,sizeof x);comp();for(int i=0;i<n;i++)printf("[x %lld p %lld H %lld group %d] ",x[i][0],y[i][0]-x[i][0],H[i],lab[i]);
   L E=E2();for(int t=0;t<T;t++){M(x,y);T_();}printf("-> bonds %d triple whole %d H %lld %lld %lld %lld p %lld %lld %lld %lld",NB,whole(1,4),H[0],H[1],H[2],H[3],y[0][0]-x[0][0],y[1][0]-x[1][0],y[2][0]-x[2][0],y[3][0]-x[3][0]);
   for(int t=0;t<10000;t++){M(x,y);T_();}printf(" ; 10000 later whole %d, energy same %d\n",whole(1,4),E2()==E);}}}}
 if(mode==12)for(var=0;var<1;var++)for(int h=0;h<=300;h+=300){int last=0,late=0;L Hl=0;for(int r=0;r<10;r++){srand(100+r);n=60;clr();for(int i=0;i<n;i++){H[i]=h;x[i][0]=rand()%6000;y[i][0]=x[i][0]+rand()%11-5;}static char al[N][N];for(int t=0;t<20000;t++){step();if(t==12000){for(int i=0;i<n;i++)for(int j=0;j<n;j++){al[i][j]=b[i][j][0];late+=al[i][j];}}else if(t>12000)for(int i=0;i<n;i++)for(int j=0;j<n;j++)al[i][j]&=b[i][j][0];}for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(al[i][j]){last++;Hl+=H[i];}}
   printf("lasting pairs rule %s H0 %d: bonds at 12000: %d, unbroken to 20000: %d (mean heat of owner %.0f)\n",var?"Q'":"Q",h,late,last,last?Hl/(double)last:0);}

 if(mode==13)for(var=0;var<2;var++)for(int sq=0;sq<2;sq++){int mv=0,both=0,wh=0,joined=0,part=0;int S=20000;ntp=2;srand(7);for(int r=0;r<S;r++){n=5;clr();
   L p[4][2]={{0,0},{a,0},{a,a},{sq?0:2*a,sq?a:a}};for(int i=0;i<4;i++)for(int k=0;k<2;k++)x[i][k]=y[i][k]=p[i][k];
   b[0][1][0]=1;b[1][2][1]=1;if(sq){b[3][2][0]=1;b[0][3][1]=1;}else b[2][3][0]=1;
   L vx=rand()%121-60,vy=rand()%121-60;if(vx*vx+vy*vy<400)continue;L tx=rand()%600-200,ty=rand()%600-200;x[4][0]=tx-12*vx;x[4][1]=ty-12*vy;y[4][0]=x[4][0]+vx;y[4][1]=x[4][1]+vy;keep();
   for(int t=0;t<150;t++)step();int W=whole(0,4);L px=P(0,4,0),py=P(0,4,1);part++;if(W){wh++;mv+=px||py;both+=px&&py;}else joined++;if(r%20==0){for(int t=0;t<150;t++)back();bad+=diff();}}
  printf("plane rule %s %s: shots %d, whole and pushed %d (in both directions %d), body changed or joined %d, bad %d\n",var?"Q'":"Q",sq?"closed square":"L of 4",part,mv,both,joined,bad);}

 if(mode==14)for(var=0;var<2;var++)for(int ctl=0;ctl<3;ctl+=2){form=ctl!=1;int sh=0,ok=0,bm=0,okA=0,first=0,still=0;for(int m=0;m<=5;m++)for(L D=9;D<=30;D+=3)for(L g=w+1;g<=w+25;g+=6){if(m==0&&D>9)break;int nb=ctl==2?0:2;n=24+nb;clr();chain(0,12,0);chain(12,12,11*a+a+31+(2)*a+2000);if(nb)chain(24,2,11*a+a+g);
   int bmov=0,near=0,tt=900;L E=0;for(int t=0;t<900;t++){{L mx=x[0][0],mn=x[12][0];for(int i=1;i<12;i++){if(x[i][0]>mx)mx=x[i][0];if(x[12+i][0]<mn)mn=x[12+i][0];}near|=mn-mx<=a+3*w;if(near&&t>m){tt=t;break;}}if(t<m)y[0][0]+=D;if(t==m){E=E2();keep();}step();if(nb&&t%20==0&&P(24,26,0)&&whole(24,26))bmov=1;}
   if(E2()!=E||P(0,n,0)!=m*D)bad++;L pB=P(12,24,0),pb=nb?P(24,26,0):0,pA=P(0,12,0);L Ei=0;for(int i=12;i<24;i++){Ei+=(y[i][0]-x[i][0])*(y[i][0]-x[i][0]);if(i<23)Ei+=(x[i+1][0]-x[i][0]-a)*(y[i+1][0]-y[i][0]-a);}int wv=Ei*12-pB*pB>0;int WA=whole(0,12),WB=whole(12,24),Wb=nb?whole(24,26):0;
   if(m==0){still+=WA&&WB&&!pB&&!pA&&!pb;continue;}sh++;bm+=bmov;if(WB&&pB&&wv&&Wb&&bmov){ok++;okA+=WA;if(WA&&!first){first=1;printf("  example m=%d D=%lld g=%lld: end momenta A %lld body %lld B %lld, wave energy(2E units) in B %.1f, heat total %lld\n",m,D,g,pA,pb,pB,Ei-pB*pB/12.,({L z=0;for(int i=0;i<n;i++)z+=H[i];z;}));}}
   if(ctl==2)first+=pB!=0;
   if((D+g)%5==0){for(int t=m;t<tt;t++)back();bad+=diff();}}
  printf("relay rule %s %s: shots %d, body set moving whole %d, B whole with wave and body whole %d, and A whole too %d | no-train runs still %d of 5 | B touched without body %d | bad %d\n",var?"Q'":"Q",ctl==0?"full":ctl==1?"bonding off":"no body",sh,bm,ok,okA,still,ctl==2?first:0,bad);}
 return 0;}
