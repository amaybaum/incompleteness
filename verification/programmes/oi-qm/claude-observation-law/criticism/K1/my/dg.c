// own DG: usage dg mode L R T ticks seed [par]
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define M 256
static int L; static int a[4][M*M],b[4][M*M]; static unsigned char n[M*M]; static unsigned long long X=1;
static double U(){X^=X<<13;X^=X>>7;X^=X<<17;return (X>>11)/9007199254740992.0;}
#define I(x,y) ((((x)+L)%L)*L+((y)+L)%L)
static int isq[4096]; static int BOND=2; static long acc=0,zero=0;
static int newq(int q,int D){ if(D==0)return q; int t=q*q-4*D; if(t<0||t>=4096||isq[t]<0)return 1<<20; int r=isq[t];
  if(q&1){ if(((r-q)&3)==0)return r; return -r;} if(((r-q)&3)!=0)return 1<<20; if(r==0||q==0){zero++;return 1<<20;} return q>0?r:-r;}
static int nbn(int x,int y){return n[I(x+1,y)]+n[I(x-1,y)]+n[I(x,y+1)]+n[I(x,y-1)];}
static void gate(int x,int y,int o){int x2=x+(o==0),y2=y+(o==1);int i=I(x,y),j=I(x2,y2);if(n[i]==n[j])return; // moved particle loses/gains outer bonds
  int from=n[i]?nbn(x,y):nbn(x2,y2),to=n[i]?nbn(x2,y2)-1:nbn(x,y)-1; int D=-BOND*(to-from);
  int q=a[0][i]+a[1][i]-a[2][i]-a[3][i];int r=newq(q,D);if(r==(1<<20))return;int m=(r-q)/4;a[0][i]+=m;a[1][i]+=m;a[2][i]-=m;a[3][i]-=m;n[i]^=1;n[j]^=1;acc++;}
static void sub(int s){int o=s>>3,p=s&7,A=p&3,B=p>>2; if(o==0){for(int x=A;x<L;x+=4)for(int y=B;y<L;y+=2)gate(x,y,0);}else for(int y=A;y<L;y+=4)for(int x=B;x<L;x+=2)gate(x,y,1);}
static void node(){for(int i=0;i<L*L;i++){int S=a[0][i]+a[1][i]+a[2][i]+a[3][i];if(S&1)continue;S/=2;int t=a[0][i];a[0][i]=S-a[1][i];a[1][i]=S-t;t=a[2][i];a[2][i]=S-a[3][i];a[3][i]=S-t;}}
static void shift(int s){for(int x=0;x<L;x++)for(int y=0;y<L;y++){int i=I(x,y);b[0][I(x+s,y)]=a[0][i];b[1][I(x-s,y)]=a[1][i];b[2][I(x,y+s)]=a[2][i];b[3][I(x,y-s)]=a[3][i];}memcpy(a,b,sizeof a);}
static int ORD=0; static void tick(){if(ORD==1){int p[16];for(int i=0;i<16;i++)p[i]=i;for(int i=15;i>0;i--){int j=U()*(i+1);int t=p[i];p[i]=p[j];p[j]=t;}for(int s=0;s<16;s++)sub(p[s]);}else for(int s=0;s<16;s++)sub(s);node();shift(1);}
static void back(){shift(-1);node();for(int s=15;s>=0;s--)sub(s);}
static int samp(double m,double T){double w[41],z=0;int c=lround(m);for(int i=0;i<21;i++){double v=c+i-10-m;w[i]=exp(-v*v/T);z+=w[i];}double u=U()*z;for(int i=0;i<21;i++){u-=w[i];if(u<0)return c+i-10;}return c;}
static void inv(long*o){o[0]=o[1]=o[2]=o[3]=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++){int i=I(x,y);for(int c=0;c<4;c++){o[0]+=a[c][i]*a[c][i];o[1]+=a[c][i];}o[0]-=BOND*n[i]*(n[I(x+1,y)]+n[I(x,y+1)]);o[2]+=a[0][i]-a[1][i];o[3]+=a[2][i]-a[3][i];}}
static int st[M*M],lab[M*M]; static double CX,CY; static int big(double*cx,double*cy){memset(lab,0,sizeof lab);int best=0;*cx=*cy=-1;for(int s=0;s<L*L;s++)if(n[s]&&!lab[s]){int h=0,t=0;st[t++]=s;lab[s]=1;double sx=0,cxx=0,sy=0,cyy=0;while(h<t){int i=st[h++],x=i/L,y=i%L;sx+=sin(2*M_PI*x/L);cxx+=cos(2*M_PI*x/L);sy+=sin(2*M_PI*y/L);cyy+=cos(2*M_PI*y/L);int k[4]={I(x+1,y),I(x-1,y),I(x,y+1),I(x,y-1)};for(int c=0;c<4;c++)if(n[k[c]]&&!lab[k[c]]){lab[k[c]]=1;st[t++]=k[c];}}if(t>best){best=t;*cx=atan2(sx,cxx)*L/2/M_PI;*cy=atan2(sy,cyy)*L/2/M_PI;}}return best;}
int main(int c,char**v){char m=v[1][0];L=atoi(v[2]);int R=atoi(v[3]);double T=atof(v[4]);int tk=atoi(v[5]);X=atoi(v[6])*7919+13;double par=c>7?atof(v[7]):0;double vap=c>8?atof(v[8]):.0216;for(int i=0;i<30;i++)U();
 for(int i=0;i<4096;i++)isq[i]=-1;for(int i=0;i<64;i++)isq[i*i]=i; if(m=='o')ORD=1; if(m=='z')BOND=0;
 double k=2*M_PI*(m=='s'||m=='S'?1:0)*(m=='S'?2:1)/L;
 for(int x=0;x<L;x++)for(int y=0;y<L;y++){int i=I(x,y);double dx=x-L/2,dy=y-L/2;int in=dx*dx+dy*dy<R*R;n[i]=U()<(in?.978:vap);double f=(m=='s'||m=='S')?par*cos(k*x):0;for(int d=0;d<4;d++)a[d][i]=samp(f+(m=='f'?(d==0?par:d==1?-par:0):0),T);}
 long o0[4],o1[4];inv(o0);long N=0;for(int i=0;i<L*L;i++)N+=n[i];double cx,cy,px,py,ux=0,uy=0;int s0=big(&px,&py);
 if(m=='r'){static int a0[4][M*M];static unsigned char n0[M*M];memcpy(a0,a,sizeof a);memcpy(n0,n,sizeof n);for(int t=0;t<tk;t++)tick();inv(o1);printf("invariants before %ld %ld %ld %ld after %ld %ld %ld %ld swaps/tick/cell %.4f refused at q=0 %ld;",o0[0],o0[1],o0[2],o0[3],o1[0],o1[1],o1[2],o1[3],(double)acc/tk/L/L,zero);for(int t=0;t<tk;t++)back();printf(" back to start %d\n",!memcmp(a,a0,sizeof a)&&!memcmp(n,n0,sizeof n));return 0;}
 if(m=='s'||m=='S'){ // mode of S, all rows / rows through the drop core / far rows
  double pr[3]={0},pt[3]={0};int nz[3]={0};double first[3]={0},last[3]={0};double A0[3];
  for(int t=0;t<=tk;t++){double r[3]={0};for(int x=0;x<L;x++){double cc=cos(k*x);for(int y=0;y<L;y++){int i=I(x,y);double S=(a[0][i]+a[1][i]+a[2][i]+a[3][i])*cc;r[0]+=S;if(abs(y-L/2)<=10)r[1]+=S;if(abs(y-L/2)>L/2-12)r[2]+=S;}}
   for(int g=0;g<3;g++){if(t==0)A0[g]=r[g];else if((pr[g]>0)!=(r[g]>0)&&fabs(pr[g]-r[g])>0){double z=t-1+pr[g]/(pr[g]-r[g]);if(nz[g]==0||z-last[g]>.6*M_PI/(k*.7071)){if(!nz[g])first[g]=z;last[g]=z;nz[g]++;}}pr[g]=r[g];}
   tick();}
  printf("L %d wavelength %.0f drop size %d ->%d |",L,2*M_PI/k,s0,big(&cx,&cy));for(int g=0;g<3;g++)printf(" %s zeros %d speed %.4f start %.0f end %.0f |",g==0?"all":g==1?"core rows":"far rows",nz[g],nz[g]>1?M_PI*(nz[g]-1)/(last[g]-first[g])/k:0,A0[g]/L/L,pr[g]/L/L*1000);puts("");return 0;}
 printf("mode %c L %d R %d T %.2f par %.2f N %ld start %d:",m,L,R,T,par,N,s0);int P=tk/10;double msd=0;for(int t=1;t<=tk;t++){tick();if(t%50==0||t%P==0){int s=big(&cx,&cy);double dx=remainder(cx-px,L),dy=remainder(cy-py,L);ux+=dx;uy+=dy;px=cx;py=cy;if(t%P==0)printf(" %d",s);if(s<(m=='l'?par:0)){printf(" gone at %d",t);break;}}}
 inv(o1);printf(" | moved %.1f %.1f | energy ok %d J ok %d\n",ux,uy,o0[0]==o1[0],o0[2]==o1[2]&&o0[3]==o1[3]);}
