#define NOMAIN
#include "../hit.c"
#include <time.h>
typedef struct{int n;int t[200],x[200],y[200],z[200],v[200];}Q;
static unsigned long long rs=88172645463325252ULL;static unsigned R(int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (unsigned)((rs>>20)%n);}
static int C=L/2;
static void ini(){hi[0]=hi[1]=hi[2]=L-4;lo[0]=lo[1]=lo[2]=3;clr();}
static int count(int cap){int c=0;if(hi[0]<0)return 0;for(int i=lo[0];i<=hi[0]&&c<=cap;i++)for(int j=lo[1];j<=hi[1]&&c<=cap;j++)for(int k=lo[2];k<=hi[2];k++)c+=(a[I(i,j,k)]!=0)+(b[I(i,j,k)]!=0);return c;}
static int grab(Q*p,int cap){p->n=0;if(hi[0]<0)return 1;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)for(int t=0;t<2;t++){int v=(t?b:a)[I(i,j,k)];if(v){if(p->n>=cap)return 0;int g=p->n++;p->t[g]=t;p->x[g]=i-C;p->y[g]=j-C;p->z[g]=k-C;p->v[g]=v;}}return 1;}
static void addq(Q*p,int x,int y,int z){for(int g=0;g<p->n;g++)put(p->t[g],C+x+p->x[g],C+y+p->y[g],C+z+p->z[g],p->v[g]);}
static unsigned long long mixh(unsigned long long h){h^=h>>31;h*=0x9E3779B97F4A7C15ULL;h^=h>>29;h*=0xBF58476D1CE4E5B9ULL;h^=h>>32;return h;}
/* invariant hash over 96 images: sum hash per image with coordinates relative to min corner, take minimum */
static unsigned long long canon(Q*p){static const int pm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};unsigned long long best=~0ULL;for(int f=0;f<6;f++)for(int s=0;s<8;s++){int m[3]={999,999,999};static int e[200][3];for(int g=0;g<p->n;g++){int c[3]={p->x[g],p->y[g],p->z[g]};for(int q=0;q<3;q++){e[g][q]=c[pm[f][q]]*((s>>q&1)?-1:1);if(e[g][q]<m[q])m[q]=e[g][q];}}
  for(int sg=-1;sg<=1;sg+=2){unsigned long long h=0;for(int g=0;g<p->n;g++)h+=mixh(1+p->t[g]+2*(unsigned long long)(e[g][0]-m[0])+200ULL*(e[g][1]-m[1])+20000ULL*(e[g][2]-m[2])+2000000ULL*(sg*p->v[g]+50));if(h<best)best=h;}}return best;}
typedef struct{unsigned long long h;int T,d[3],n,nmin,mx,w[3];double e0,e1;long cnt;Q p;int src;}M;static M mv[5000];static int nm=0;
static long nsti=0,nmo=0,nun=0;static unsigned long long rest[200000];static int nrest=0;static Q pool[4000];static int npool=0;
static int cmpq(Q*p,Q*q,int*d){if(p->n!=q->n||!p->n)return 0;d[0]=q->x[0]-p->x[0];d[1]=q->y[0]-p->y[0];d[2]=q->z[0]-p->z[0];for(int g=0;g<p->n;g++)if(p->t[g]!=q->t[g]||p->v[g]!=q->v[g]||q->x[g]-p->x[g]!=d[0]||q->y[g]-p->y[g]!=d[1]||q->z[g]-p->z[g]!=d[2])return 0;return 1;}
/* run a piece alone, look for repetition. uses the shared lattice */
static int test(Q*p0,int src){static Q p,q;p=*p0;if(!p.n)return 0;clr();addq(&p,0,0,0);grab(&p,200);unsigned long long h=canon(&p);int mx=0,nmin=999,nmax=0;int w[3]={0,0,0};double e0=1e9,e1=0;
 for(int t=1;t<=60;t++){double E=Etot(0);if(E<e0)e0=E;if(E>e1)e1=E;int c=count(200);if(c<nmin)nmin=c;if(c>nmax)nmax=c;for(int z=0;z<3;z++)if(hi[z]-lo[z]+1>w[z])w[z]=hi[z]-lo[z]+1;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++){int v=abs(b[I(i,j,k)]);if(v>mx)mx=v;}
  step();shrink();if(edge||!grab(&q,150)){nun++;return 0;}int d[3];if(cmpq(&p,&q,d)){if(!d[0]&&!d[1]&&!d[2]){nsti++;if(npool<4000&&mx>=1&&R(4)==0)pool[npool++]=p;return 1;}
    nmo++;for(int i=0;i<nm;i++)if(mv[i].h==h){mv[i].cnt++;return 2;}
    if(nm<5000){M*m=&mv[nm++];m->h=h;m->T=t;for(int z=0;z<3;z++){m->d[z]=d[z];m->w[z]=w[z];}m->n=nmax;m->nmin=nmin;m->mx=mx;m->e0=e0;m->e1=e1;m->cnt=1;m->p=p;m->src=src;}return 2;}
  unsigned long long h2=canon(&q);if(h2<h)h=h2;}
 nun++;return 0;}
static int cx[20000][3],lab[20000],st[20000];
static void pieces(int src,int hot){ /* split current state */ static Q big;static int id[3];(void)id;(void)big;int n=0;if(hi[0]<0)return;static int ct[20000],cv[20000];for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)for(int t=0;t<2;t++){int v=(t?b:a)[I(i,j,k)];if(v){if(n>=(hot?2500:600))return;cx[n][0]=i-C;cx[n][1]=j-C;cx[n][2]=k-C;ct[n]=t;cv[n]=v;lab[n++]=-1;}}
 static Q ps[64];int np=0;for(int s=0;s<n;s++)if(lab[s]<0){int top=0,sz=0;st[top++]=s;lab[s]=s;static int mem[20000];while(top){int g=st[--top];mem[sz++]=g;for(int u=0;u<n;u++)if(lab[u]<0&&abs(cx[u][0]-cx[g][0])+abs(cx[u][1]-cx[g][1])+abs(cx[u][2]-cx[g][2])<=2){lab[u]=s;st[top++]=u;}}
   if(sz>=3&&sz<=60&&np<64){Q*p=&ps[np++];p->n=sz;for(int g=0;g<sz;g++){p->t[g]=ct[mem[g]];p->x[g]=cx[mem[g]][0];p->y[g]=cx[mem[g]][1];p->z[g]=cx[mem[g]][2];p->v[g]=cv[mem[g]];}int m[3]={999,999,999};for(int g=0;g<sz;g++){if(p->x[g]<m[0])m[0]=p->x[g];if(p->y[g]<m[1])m[1]=p->y[g];if(p->z[g]<m[2])m[2]=p->z[g];}for(int g=0;g<sz;g++){p->x[g]-=m[0];p->y[g]-=m[1];p->z[g]-=m[2];}}}
 for(int i=0;i<np;i++)test(&ps[i],src);}
int main(int ac,char**av){double lim=atof(av[1]);rs^=strtoull(av[2],0,10)*0x9E3779B97F4A7C15ULL;ini();
 /* controls */
 Q c;c.n=3;int v0[3][5]={{0,0,0,0,-1},{0,0,0,2,1},{1,0,0,1,-2}};for(int g=0;g<3;g++){c.t[g]=v0[g][0];c.x[g]=v0[g][1];c.y[g]=v0[g][2];c.z[g]=v0[g][3];c.v[g]=v0[g][4];}printf("critic's mover: result %d (2=mover)",test(&c,9));if(nm)printf(" T %d d %d %d %d",mv[0].T,mv[0].d[0],mv[0].d[1],mv[0].d[2]);printf("\n");
 const char*fn[4]={"../pat/diag.txt","../pat/h0_1.txt","../pat/h0_2.txt","../pat/h1_1.txt"};for(int f=0;f<4;f++){static P p;load(fn[f],&p);c.n=p.n;for(int g=0;g<p.n;g++){c.t[g]=p.t[g];c.x[g]=p.x[g];c.y[g]=p.y[g];c.z[g]=p.z[g];c.v[g]=p.v[g];}printf("%s: result %d, distinct so far %d\n",fn[f],test(&c,9),nm);}
 long ns[4]={0},hot[4]={0};
 while((double)clock()/CLOCKS_PER_SEC<lim)for(int rep=0;rep<50;rep++){int src=R(8)<6?0:1;clr();
  if(src==0){int B[3]={1+R(6),1+R(6),1+R(6)};if(R(2))for(int q=0;q<3;q++)if(B[q]>4)B[q]-=3;int A=1+R(4);if(R(2))A=1+R(2);int vol=B[0]*B[1]*B[2];int n=1+R(vol<30?vol:30);int sym=R(4)==0?1+R(7):0;if(sym){src=2;n=1+n/3;}
   for(int g=0;g<n;g++){int t=R(2),i=R(B[0]),j=R(B[1]),k=R(B[2]);if((i+j+k+t)&1)t^=1;int v=1+R(A);if(R(2))v=1;if(R(2))v=-v;
     static int img[8][3];int ni=0;for(int s=0;s<8;s++)if((s&~sym)==0){int e[3]={(s&1)?-i:i,(s&2)?-j:j,(s&4)?-k:k};int dup=0;for(int u=0;u<ni;u++)if(img[u][0]==e[0]&&img[u][1]==e[1]&&img[u][2]==e[2])dup=1;if(!dup){memcpy(img[ni++],e,sizeof e);}}
     for(int u=0;u<ni;u++)put(t,C+img[u][0],C+img[u][1],C+img[u][2],v);}}
  else {if(!nm)continue;Q*m=&mv[R(nm)].p;addq(m,0,0,0);Q*o=(R(2)&&npool)?&pool[R(npool)]:&mv[R(nm)].p;Q r=*o;int f=R(48),s=f&7,pq=f>>3;static const int pm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};for(int g=0;g<r.n;g++){int e[3]={o->x[g],o->y[g],o->z[g]};r.x[g]=e[pm[pq][0]]*((s&1)?-1:1);r.y[g]=e[pm[pq][1]]*((s&2)?-1:1);r.z[g]=e[pm[pq][2]]*((s&4)?-1:1);}int o3[3]={(int)R(11)-5,(int)R(11)-5,(int)R(11)-5};int p1=(m->x[0]+m->y[0]+m->z[0]+m->t[0])&1,p2=(r.x[0]+r.y[0]+r.z[0]+r.t[0]+o3[0]+o3[1]+o3[2])&1;if(p1!=p2)o3[0]++;addq(&r,o3[0],o3[1],o3[2]);}
  ns[src]++;int h=0;int follow=R(12)==0;for(int t=0;t<40;t++){step();shrink();if(!h&&(t&1)&&count(150)>150){h=1;if(!follow)break;} if(h&&t>=34)break;}
  hot[src]+=h;if(!h)pieces(src,0);else if(follow)pieces(3,1);}
 printf("starts: random %ld (hot %ld), symmetric %ld (hot %ld), pairs %ld (hot %ld); pieces: at rest %ld, movers %ld, other %ld; DISTINCT movers %d\n",ns[0],hot[0],ns[2],hot[2],ns[1],hot[1],nsti,nmo,nun,nm);
 FILE*f=fopen(av[3],"w");for(int i=0;i<nm;i++){M*m=&mv[i];int d[3]={abs(m->d[0]),abs(m->d[1]),abs(m->d[2])};for(int u=0;u<2;u++)for(int q=0;q<2;q++)if(d[q]<d[q+1]){int k=d[q];d[q]=d[q+1];d[q+1]=k;}
   fprintf(f,"%d %d %d %d %d %d %d %.3f %.3f %ld %d %d %d %d |",m->T,d[0],d[1],d[2],m->nmin,m->n,m->mx,m->e0,m->e1,m->cnt,m->src,m->d[0],m->d[1],m->d[2]);for(int g=0;g<m->p.n;g++)fprintf(f," %d %d %d %d %d",m->p.t[g],m->p.x[g],m->p.y[g],m->p.z[g],m->p.v[g]);fprintf(f,"\n");}fclose(f);}
