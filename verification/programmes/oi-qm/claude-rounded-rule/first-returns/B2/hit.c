/* engine. modes:
 hit m2 pat.txt ticks r        exhaustive single-cell disturbances
 hit ctl pat.txt ticks r       controls
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define L 160
#define N (L*L*L)
#define I(x,y,z) (((x)*L+(y))*L+(z))
typedef short T;
static T B0[N],B1[N],B2_[N];static T*a=B0,*b=B1,*o=B2_;
static int lo[3],hi[3],edge;
static int lin=0;static float *fa,*fb,*fo;
typedef struct{int n;int t[60000],x[60000],y[60000],z[60000],v[60000];int T,d[3],sg;}P;
static void load(const char*f,P*p){FILE*g=fopen(f,"r");int q,c;if(!g||fscanf(g,"%d %d %d %d %d %d %d",&p->T,&p->d[0],&p->d[1],&p->d[2],&p->sg,&q,&c)!=7){printf("load? %s\n",f);exit(1);}p->n=0;while(fscanf(g,"%d %d %d %d %d",&p->t[p->n],&p->x[p->n],&p->y[p->n],&p->z[p->n],&p->v[p->n])==5)p->n++;fclose(g);}
static void clr(){ /* clear last used region */ int l[3],h[3];for(int q=0;q<3;q++){l[q]=lo[q]-3<0?0:lo[q]-3;h[q]=hi[q]+3>L-1?L-1:hi[q]+3;}for(int i=l[0];i<=h[0];i++)for(int j=l[1];j<=h[1];j++){memset(a+I(i,j,l[2]),0,(h[2]-l[2]+1)*sizeof(T));memset(b+I(i,j,l[2]),0,(h[2]-l[2]+1)*sizeof(T));memset(o+I(i,j,l[2]),0,(h[2]-l[2]+1)*sizeof(T));}for(int q=0;q<3;q++){lo[q]=L;hi[q]=-1;}edge=0;}
static void put(int t,int x,int y,int z,int v){T*u=t?b:a;u[I(x,y,z)]+=v;int p[3]={x,y,z};for(int q=0;q<3;q++){if(p[q]<lo[q])lo[q]=p[q];if(p[q]>hi[q])hi[q]=p[q];}}
static void step(){ if(hi[0]<0)return;for(int q=0;q<3;q++)if(lo[q]<3||hi[q]>L-4){edge=1;return;}
 int nl[3]={L,L,L},nh[3]={-1,-1,-1};
 for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++){T*A=a+I(i,j,0),*B=b+I(i,j,0),*O=o+I(i,j,0);int k0=lo[2]-1,k1=hi[2]+1;int any=0;
  for(int k=k0;k<=k1;k++){T S=B[k+1]+B[k-1]+B[k+L]+B[k-L]+B[k+L*L]+B[k-L*L];int s=S+1+30000;O[k]=(T)((int)(((unsigned)s*43691u)>>17)-10000-A[k]);any|=O[k];}
  if(any){if(i<nl[0])nl[0]=i;if(i>nh[0])nh[0]=i;if(j<nl[1])nl[1]=j;if(j>nh[1])nh[1]=j;int k=k0;while(!O[k])k++;if(k<nl[2])nl[2]=k;k=k1;while(!O[k])k--;if(k>nh[2])nh[2]=k;}}
 T*h=a;a=b;b=o;o=h; /* box = union with previous box so that slice t-1 stays inside */
 static int pl[3],ph[3];static int have=0;(void)have;
 for(int q=0;q<3;q++){int L0=lo[q],H0=hi[q];pl[q]=L0;ph[q]=H0;}
 for(int q=0;q<3;q++){if(nl[q]<lo[q])lo[q]=nl[q];if(nh[q]>hi[q])hi[q]=nh[q];}
 /* shrink exactly */
 }
static void shrink(){int nl[3]={L,L,L},nh[3]={-1,-1,-1};for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)if(a[I(i,j,k)]||b[I(i,j,k)]){int p[3]={i,j,k};for(int q=0;q<3;q++){if(p[q]<nl[q])nl[q]=p[q];if(p[q]>nh[q])nh[q]=p[q];}}
 /* wipe o in old box to keep it clean */
 for(int i=lo[0]-2;i<=hi[0]+2;i++)for(int j=lo[1]-2;j<=hi[1]+2;j++)memset(o+I(i,j,lo[2]-2),0,(hi[2]-lo[2]+5)*sizeof(T));
 for(int q=0;q<3;q++){lo[q]=nl[q];hi[q]=nh[q];}}
static double ce(int c){double S=a[c+1]+a[c-1]+a[c+L]+a[c-L]+a[c+L*L]+a[c-L*L];double u=b[c],v=a[c];return u*u+v*v-u*S/3;}
static double Etot(double*m){double E=0;if(m)m[0]=m[1]=m[2]=0;if(hi[0]<0)return 0;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++){double e=ce(I(i,j,k));E+=e;if(m){m[0]+=e*i;m[1]+=e*j;m[2]+=e*k;}}if(m&&E>0)for(int q=0;q<3;q++)m[q]/=E;return E;}
static double Eball(double x,double y,double z,double r){double E=0;for(int i=ceil(x-r);i<=x+r;i++)for(int j=ceil(y-r);j<=y+r;j++)for(int k=ceil(z-r);k<=z+r;k++)if(i>0&&j>0&&k>0&&i<L-1&&j<L-1&&k<L-1&&(i-x)*(i-x)+(j-y)*(j-y)+(k-z)*(k-z)<=r*r+1e-9)E+=ce(I(i,j,k));return E;}
static double best(double x,double y,double z,double r,int s){double m=-1e9;for(int i=-s;i<=s;i++)for(int j=-s;j<=s;j++)for(int k=-s;k<=s;k++){double e=Eball(x+i,y+j,z+k,r);if(e>m)m=e;}return m;}
static int intact(P*p,int nper,int X,int Y,int Z,int mg){ /* original pattern at the displaced place, box+mg margin */
 int l[3]={99,99,99},h[3]={-99,-99,-99};for(int i=0;i<p->n;i++){int c[3]={p->x[i],p->y[i],p->z[i]};for(int q=0;q<3;q++){if(c[q]<l[q])l[q]=c[q];if(c[q]>h[q])h[q]=c[q];}}
 int s=(nper&1)?p->sg:1;static T A[40][40][40],B[40][40][40];memset(A,0,sizeof A);memset(B,0,sizeof B);for(int i=0;i<p->n;i++)(p->t[i]?B:A)[p->x[i]+10][p->y[i]+10][p->z[i]+10]=s*p->v[i];
 for(int i=l[0]-mg;i<=h[0]+mg;i++)for(int j=l[1]-mg;j<=h[1]+mg;j++)for(int k=l[2]-mg;k<=h[2]+mg;k++){int c=I(X+i+nper*p->d[0],Y+j+nper*p->d[1],Z+k+nper*p->d[2]);if(a[c]!=A[i+10][j+10][k+10]||b[c]!=B[i+10][j+10][k+10])return 0;}return 1;}
#ifndef NOMAIN
int main(int ac,char**av){P p;load(av[2],&p);int tk=atoi(av[3]);double r=atof(av[4]);int C=L/2-10;hi[0]=hi[1]=hi[2]=L-4;lo[0]=lo[1]=lo[2]=3;clr();
 int l[3]={99,99,99},h[3]={-99,-99,-99};for(int i=0;i<p.n;i++){int c[3]={p.x[i],p.y[i],p.z[i]};for(int q=0;q<3;q++){if(c[q]<l[q])l[q]=c[q];if(c[q]>h[q])h[q]=c[q];}}
 int np=tk/p.T;tk=np*p.T;double cx=C+(l[0]+h[0])/2.,cy=C+(l[1]+h[1])/2.,cz=C+(l[2]+h[2])/2.;
 int own=ac>5;int n=0,pass=0,inta=0,comp=0,nin=0,pin=0,edg=0;double E0=0,mw=0,mE=0;
 for(int t=0;t<2;t++)for(int sg=-1;sg<=1;sg+=2)for(int i=l[0]-1;i<=h[0]+1;i++)for(int j=l[1]-1;j<=h[1]+1;j++)for(int k=l[2]-1;k<=h[2]+1;k++){
  if(!strcmp(av[1],"ctl")&&n>=2)goto end;
  clr();for(int g=0;g<p.n;g++)put(p.t[g],C+p.x[g],C+p.y[g],C+p.z[g],p.v[g]);
  if(!strcmp(av[1],"ctl")){ if(n==1){clr();srand(5);int m=0;for(int g=0;g<p.n;g++){put(p.t[g],C+l[0]+rand()%(h[0]-l[0]+1),C+l[1]+rand()%(h[1]-l[1]+1),C+l[2]+rand()%(h[2]-l[2]+1),p.v[g]);m++;}}}
  else {if(own&&((i+j+k+t-p.x[0]-p.y[0]-p.z[0]-p.t[0])&1))continue;put(t,C+i,C+j,C+k,sg);}
  E0=Etot(0);int in=i>=l[0]&&i<=h[0]&&j>=l[1]&&j<=h[1]&&k>=l[2]&&k<=h[2];
  for(int s=0;s<tk&&!edge;s++){step();if(!edge)shrink();}
  double E=Etot(0),e=best(cx+np*p.d[0],cy+np*p.d[1],cz+np*p.d[2],r,2);int w=0;for(int q=0;q<3;q++)if(hi[q]-lo[q]+1>w)w=hi[q]-lo[q]+1;
  int ok=!edge&&e>=E0/2&&e>=E/2, it=!edge&&intact(&p,np,C,C,C,0), cm=!edge&&w<=(h[0]-l[0]+1)+2+np*abs(p.d[0]);
  if(edge)edg++;
  if(!strcmp(av[1],"ctl"))printf("control %s: E0 %.2f E %.2f ball %.2f width %d pass %d intact %d\n",n?"shuffled":"undisturbed",E0,E,e,w,ok,it);
  n++;pass+=ok;inta+=it;comp+=cm;if(in){nin++;pin+=ok;}mw+=w;mE+=E/E0;}
 end: if(strcmp(av[1],"ctl"))printf("%s: E0 %.1f n %d pass %d (%.1f%%) [inside box %d of %d] intact %d compact %d edge %d meanwidth %.1f meanE/E0 %.2f\n",av[2],E0,n,pass,100.*pass/n,pin,nin,inta,comp,edg,mw/n,mE/n);
}
#endif
