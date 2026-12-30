// all one-colour seeds of k cells (+-1) in a 3x3x3 box; evolve T ticks in the flat vacuum (unwrapped); print those that stay small and send something away
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
using namespace std; const int H=30,N=2*H+4; typedef signed char C; static C A[N][N][N],B[N][N][N];
static inline int R(int m){return (m+1+300)/3-100;}
struct E{C (*a)[N][N],(*b)[N][N]; int lo[3],hi[3],n,mxv;
 void clear(){for(int x=lo[0]-2;x<=hi[0]+2;x++)for(int y=lo[1]-2;y<=hi[1]+2;y++){memset(&a[x][y][lo[2]-2],0,hi[2]-lo[2]+5);memset(&b[x][y][lo[2]-2],0,hi[2]-lo[2]+5);}}
 void step(){int m[3]={N,N,N},M[3]={0,0,0};n=0;for(int x=lo[0]-1;x<=hi[0]+1;x++)for(int y=lo[1]-1;y<=hi[1]+1;y++){C*o=a[x][y];const C*c=b[x][y],*p1=b[x+1][y],*p2=b[x-1][y],*p3=b[x][y+1],*p4=b[x][y-1];
   int z0=lo[2]-1,z1=hi[2]+1;int any=0;
   for(int z=z0;z<=z1;z++){short s=p1[z]+p2[z]+p3[z]+p4[z]+c[z-1]+c[z+1]+301;o[z]=(C)(((unsigned short)s*21846u>>16)-100-o[z]);}
   for(int z=z0;z<=z1;z++)any|=o[z]|c[z];
   if(any){if(x<m[0])m[0]=x;M[0]=x;if(y<m[1])m[1]=y;if(y>M[1])M[1]=y;for(int z=z0;z<=z1;z++)if(o[z]|c[z]){n+=(o[z]!=0)+(c[z]!=0);if(z<m[2])m[2]=z;if(z>M[2])M[2]=z;}}}
  // keep clear region covering old box
  for(int d=0;d<3;d++){glo[d]=min_(glo[d],m[d]);ghi[d]=max_(ghi[d],M[d]);lo[d]=m[d];hi[d]=M[d];} swap(a,b);}
 int glo[3],ghi[3]; static int min_(int a,int b){return a<b?a:b;} static int max_(int a,int b){return a>b?a:b;}
};

#include <algorithm>
#include <map>
#include <string>
typedef vector<array<int,4>> S4;
static int perm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
S4 canon(const S4&s){S4 best;for(int p=0;p<6;p++)for(int f=0;f<8;f++)for(int g=1;g>=-1;g-=2){S4 t;int m[3]={99,99,99};for(auto&c:s){array<int,4>d;for(int i=0;i<3;i++){d[i]=(f>>i&1?-1:1)*c[perm[p][i]];if(d[i]<m[i])m[i]=d[i];}d[3]=g*c[3];t.push_back(d);}
  // colour matters: keep parity of the shift even by recording colour separately
  int par=(m[0]+m[1]+m[2])&1; for(auto&d:t)for(int i=0;i<3;i++)d[i]-=m[i]; t.push_back({par,0,0,9}); sort(t.begin(),t.end()); if(best.empty()||t<best)best=t;}return best;}
int main(int ac,char**v){int k0=atoi(v[1]),k1=atoi(v[2]),T=64,mar=atoi(v[3]),minheal=atoi(v[4]);
 int cs[27][3];for(int i=0;i<27;i++){cs[i][0]=i/9;cs[i][1]=i/3%3;cs[i][2]=i%3;}
 for(int k=k0;k<=k1;k++){long ns=0,tot=0,th=0,tf=0,tp=0,tc=0;map<int,long> hist;map<S4,int> seen;vector<int> c(k);for(int i=0;i<k;i++)c[i]=i;
  while(1){int mi[3]={9,9,9};for(int i:c)for(int d=0;d<3;d++)if(cs[i][d]<mi[d])mi[d]=cs[i][d];
   if(k==0||(!mi[0]&&!mi[1]&&!mi[2]))for(int col=0;col<2;col++)for(int s=0;s<(1<<(k?k-1:0));s++){
     static int f[9][9][9];memset(f,0,sizeof f);S4 cells;for(int i=0;i<k;i++){int*p=cs[c[i]];int w=(s>>i&1)?-1:1;f[p[0]+2][p[1]+2][p[2]+2]=w;cells.push_back({p[0],p[1],p[2],w});}
     bool rest=true;for(int x=1;x<8;x++)for(int y=1;y<8;y++)for(int z=1;z<8;z++){int q=f[x+1][y][z]+f[x-1][y][z]+f[x][y+1][z]+f[x][y-1][z]+f[x][y][z+1]+f[x][y][z-1];if(abs(q)>1)rest=false;}
     if(!rest)continue; S4 key=cells;for(auto&d:key){} // colour in canon via absolute parity
     S4 kk;{S4 t=cells;for(auto&d:t)d[0]+=0;kk=canon(t);kk.push_back({col^0,0,0,99});}
     // simple dedupe: parity-aware (col of corner + par)
     {int par=0;for(auto&d:kk)if(d[3]==9)par=d[0];S4 k2;for(auto&d:kk)if(d[3]!=9&&d[3]!=99)k2.push_back(d);k2.push_back({(par+col)&1,0,0,9});if(seen.count(k2))continue;seen[k2]=1;}
     ns++;int h=0,fa=0,pe=0,ch=0;string hl;
     for(int x=-mar;x<=2+mar;x++)for(int y=-mar;y<=2+mar;y++)for(int z=-mar;z<=2+mar;z++)for(int w=1;w>=-1;w-=2){
       E e;e.a=A;e.b=B;for(int d=0;d<3;d++){e.lo[d]=e.glo[d]=H-mar;e.hi[d]=e.ghi[d]=H+2+mar;}
       auto at=[&](int x,int y,int z)->C&{return (((x+y+z+col+64)&1)?e.a:e.b)[H+x][H+y][H+z];};
       for(auto&d:cells)at(d[0],d[1],d[2])=d[3]; at(x,y,z)+=w;
       bool g=false;for(int t=0;t<T;t++){e.step();if(e.n>80){g=true;break;}bool ed=false;for(int d=0;d<3;d++)ed|=e.lo[d]<4||e.hi[d]>N-5;if(ed){g=true;break;}}
       if(g)fa++;else{ // compare inner box
         for(auto&d:cells)at(d[0],d[1],d[2])-=d[3]; int in=0,out=0;for(int X=e.lo[0];X<=e.hi[0];X++)for(int Y=e.lo[1];Y<=e.hi[1];Y++)for(int Z=e.lo[2];Z<=e.hi[2];Z++){int n=(e.a[X][Y][Z]!=0)+(e.b[X][Y][Z]!=0);if(!n)continue;if(max(max(abs(X-H-1),abs(Y-H-1)),abs(Z-H-1))<=5)in+=n;else out+=n;}
         if(in==0&&out>0){h++;char b[40];sprintf(b,"%d,%d,%d,%d;",x,y,z,w);hl+=b;}else if(in==1&&out==0&&at(x,y,z)==w)pe++;else ch++;}
       for(int d=0;d<3;d++){e.lo[d]=min(e.glo[d],H-mar);e.hi[d]=max(e.ghi[d],H+2+mar);}e.clear();}
     tot+=h+fa+pe+ch;th+=h;tf+=fa;tp+=pe;tc+=ch;hist[h]++;
     if(h>=minheal){printf("H %d fatal %d persist %d changed %d col %d S ",h,fa,pe,ch,col);for(auto&d:cells)printf("%d,%d,%d,%d;",d[0],d[1],d[2],d[3]);printf(" E %s\n",hl.c_str());}
   }
   int i=k-1;while(i>=0&&c[i]==27-k+i)i--;if(i<0)break;c[i]++;for(int j=i+1;j<k;j++)c[j]=c[j-1]+1;}
  fprintf(stderr,"k=%d resting classes %ld errors %ld healed %ld fatal %ld persist %ld changed %ld | ",k,ns,tot,th,tf,tp,tc);for(auto&p:hist)fprintf(stderr,"%d:%ld ",p.first,p.second);fprintf(stderr,"\n");}
}
