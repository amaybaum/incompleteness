// REUSE card 3: repair device with a stream, rebuilt from BUILD/REPORT-2,3 (text only). Errors only (frames), mod 3.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <random>
#include <set>
using namespace std; typedef vector<int> V;
int A[4][5],B[4][5]; // check k reads sum A x + B p
int md(int a){return ((a%3)+3)%3;}
struct E{int x[5],p[5];};
int sgn(const E&e){int r=0;for(int k=3;k>=0;k--){int s=0;for(int j=0;j<5;j++)s+=A[k][j]*e.x[j]+B[k][j]*e.p[j];r=3*r+md(s);}return r;}
void kick(E&e,int k,int j,int d){e.x[j]=md(e.x[j]+d*B[k][j]);e.p[j]=md(e.p[j]-d*A[k][j]);}
E zero(){E e;memset(&e,0,sizeof e);return e;}
E sub(E a,const E&b){for(int j=0;j<5;j++)a.x[j]=md(a.x[j]-b.x[j]),a.p[j]=md(a.p[j]-b.p[j]);return a;}
bool logical(const E&e){int X=0,P=0;for(int j=0;j<5;j++)X+=e.x[j],P+=e.p[j];return X%3||P%3;} // for sign 0: 0 iff a harmless kick
struct Dev{int ord[4][4];bool has[81];E tab[81];int m;bool agree;};
int singles(Dev&d){int c=0;memset(d.has,0,sizeof d.has);d.has[0]=1;d.tab[0]=zero();
 for(int j=0;j<5;j++)for(int a=1;a<9;a++){E e=zero();e.x[j]=a/3;e.p[j]=a%3;int s=sgn(e);if(!d.has[s])c++;d.has[s]=1;d.tab[s]=e;}return c;}
int own(Dev&d,bool put){int c=0;set<int>S;for(int k=0;k<4;k++)for(int a=1;a<3;a++){E e=zero();kick(e,k,d.ord[k][2],a);kick(e,k,d.ord[k][3],a);int s=sgn(e);
  if(!d.has[s]&&!S.count(s)){c++;S.insert(s);if(put)d.tab[s]=e;}} if(put)for(int s:S)d.has[s]=1;return c;}
void rest(Dev&d){for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int a=1;a<9;a++)for(int b=1;b<9;b++){E e=zero();e.x[i]=a/3;e.p[i]=a%3;e.x[j]=b/3;e.p[j]=b%3;int s=sgn(e);if(!d.has[s])d.has[s]=1,d.tab[s]=e;}}
struct St{E b;int r[2][4][3];int par;int sx,sp;};
St fresh(){St s;memset(&s,0,sizeof s);return s;}
int maj(const int*r,int m){if(m==1)return r[0];int c[3]={0,0,0};for(int i=0;i<m;i++)c[r[i]]++;for(int v=0;v<3;v++)if(2*c[v]>m)return v;return 0;}
bool lost(const Dev&d,const St&s){int g=sgn(s.b);return !d.has[g]||logical(sub(s.b,d.tab[g]));}
bool clean(const Dev&d,const St&s){if(sgn(s.b)||logical(s.b))return 0;for(int a=0;a<2;a++)for(int k=0;k<4;k++)for(int i=0;i<d.m;i++)if(s.r[a][k][i])return 0;return 1;}
// noise: N(tick,place 0-4 block,5 stream,6.. register) returns 0..8 (cells) or 0..2 (register)
template<class F> void cycle(const Dev&d,St&s,F N,double spoil,mt19937_64&g){int t=0;uniform_real_distribution<double>u(0,1);
 for(int i=0;i<d.m;i++)for(int k=0;k<4;k++){s.sx=s.sp=0;if(spoil>0&&u(g)<spoil)s.sx=g()%3;
  for(int c=0;c<5;c++,t++){
   if(c<4){int j=d.ord[k][c];s.sx=md(s.sx+A[k][j]*s.b.x[j]+B[k][j]*s.b.p[j]);kick(s.b,k,j,s.sp);}
   else s.r[s.par][k][i]=s.sx;
   N(t,c,s);}}
 int v[2]={0,0};for(int a=0;a<2;a++)for(int k=3;k>=0;k--)v[a]=3*v[a]+maj(s.r[a][k],d.m);
 int w=v[s.par];if(w&&(v[0]==v[1]||!d.agree)&&d.has[w])s.b=sub(s.b,d.tab[w]);
 s.par^=1;}
void hit(St&s,int pl,int a,int m){if(pl<5)s.b.x[pl]=md(s.b.x[pl]+a/3),s.b.p[pl]=md(s.b.p[pl]+a%3);else if(pl==5)s.sx=md(s.sx+a/3),s.sp=md(s.sp+a%3);
 else{int q=pl-6;int&r=s.r[q/(4*m)][(q/m)%4][q%m];r=md(r+a);}}
void single(const char*n,const Dev&d){mt19937_64 g(1);int tot=0,bad=0,notclean=0,kind=0;int T=20*d.m;
 for(int t=0;t<T;t++)for(int pl=0;pl<6+8*d.m;pl++){if(pl==5&&t%5==4)continue;for(int a=1;a<(pl<6?9:3);a++)for(int par=0;par<2;par++){
  St s=fresh();s.par=par;int f=0;auto no=[](int,int,St&){};
  cycle(d,s,[&](int tt,int,St&q){if(tt==t)hit(q,pl,a,d.m);},0,g);for(int i=0;i<4;i++)cycle(d,s,no,0,g);
  if(par==0)tot++;f=lost(d,s);if(par==0)bad+=f,notclean+=!clean(d,s);else if(f)bad+=0;
  if(par==0&&!clean(d,s)&&pl==5&&t%5==1&&a%3)kind++;}}
 printf("%-46s m=%d single faults %d: lost %d, not clean after 4 cycles %d (of these p of the stream cell after contact 2: %d)\n",n,d.m,tot,bad,notclean,kind);}
void life(const char*n,const Dev&d,double e,int L,double sp){mt19937_64 g(77);double tot=0;long cyc=0;int pls=6+8*d.m;
 geometric_distribution<long> G(e);long next=G(g);int losses=0;double sq=0;
 while(losses<L){St s=fresh();long c=0;for(;;){cycle(d,s,[&](int,int cc,St&q){while(next<pls){int a=next<6?1+g()%8:1+g()%2;if(!(next==5&&cc==4))hit(q,next,a,d.m);next+=1+G(g);}next-=pls;},sp,g);c++;if(lost(d,s))break;}
  double x=c*20.0*d.m;tot+=x;sq+=x*x;losses++;}
 double M=tot/L;printf("%-34s e=%.4f spoilt %.1f life %.0f +-%.0f  life*e^2 %.5f\n",n,e,sp,M,sqrt((sq/L-M*M)/L),M*e*e);fflush(stdout);}
int main(int c,char**v){for(int k=0;k<4;k++){A[k][k]=1;B[k][(k+1)%5]=1;B[k][(k+2)%5]=2;A[k][(k+3)%5]=2;}
 Dev o;o.m=1;o.agree=1;for(int k=0;k<4;k++)for(int i=0;i<4;i++)o.ord[k][i]=(k+i)%5;printf("single shifts, different signs: %d\n",singles(o));
 // all splits first two / last two
 int good=0,h[9]={0};int pr[6][4]={{0,1,2,3},{0,2,1,3},{0,3,1,2},{1,2,0,3},{1,3,0,2},{2,3,0,1}};
 for(int w=0;w<1296;w++){Dev d=o;int z=w;for(int k=0;k<4;k++,z/=6)for(int i=0;i<4;i++)d.ord[k][i]=(k+pr[z%6][i])%5;int q=own(d,0);h[q]++;if(q==8){good++;if(good<=1){for(int k=0;k<4;k++)printf(" check %d: %d %d | %d %d",k+1,d.ord[k][0],d.ord[k][1],d.ord[k][2],d.ord[k][3]);puts("");}}}
 printf("orders with 8 own signs: %d of 1296; histogram of own signs:",good);for(int i=0;i<9;i++)printf(" %d",h[i]);puts("");
 Dev n=o;int O[4][4]={{0,3,1,2},{1,4,2,3},{0,2,3,4},{0,4,1,3}};memcpy(n.ord,O,sizeof O);printf("own signs in BUILD's order: %d\n",own(n,1));rest(n);int f=0;for(int i=0;i<81;i++)f+=n.has[i];printf("signs in the new table %d\n",f);
 Dev o2=o;memcpy(o2.ord,O,sizeof O);Dev bo=o;own(bo,1);rest(bo);Dev na=n;na.agree=0;Dev n3=n;n3.m=3;Dev o3=o;o3.m=3;
 single("old look-up, order as written",o);single("old look-up, new order",o2);single("NEW",n);single("NEW",n3);single("old",o3);single("new look-up, order as written",bo);single("NEW without agreement",na);
 for(double e:{.003,.001,.0003,.0001})life("NEW",n,e,e<.0002?400:1000,0);
 for(double e:{.003,.001,.0003,.0001})life("CONTROL old look-up",o,e,e<.0002?400:1000,0);
 for(double e:{.001,.0003})life("NEW, 3 readings",n3,e,400,.1);
}
