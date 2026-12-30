// all one-colour seeds of k cells (+-1) in a 3x3x3 box; evolve T ticks in the flat vacuum (unwrapped); print those that stay small and send something away
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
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
int main(int ac,char**v){int k0=atoi(v[1]),k1=atoi(v[2]),T=atoi(v[3]),lim=atoi(v[4]);int col0=ac>5?atoi(v[5]):0,col1=ac>6?atoi(v[6]):1;
 int cs[27][3];for(int i=0;i<27;i++){cs[i][0]=i/9;cs[i][1]=i/3%3;cs[i][2]=i%3;}
 for(int k=k0;k<=k1;k++){long tot=0,grow=0,still=0,esc=0;vector<int> c(k);for(int i=0;i<k;i++)c[i]=i;
  while(1){
   int mi[3]={9,9,9};for(int i:c)for(int d=0;d<3;d++)if(cs[i][d]<mi[d])mi[d]=cs[i][d];
   if(!mi[0]&&!mi[1]&&!mi[2])for(int col=col0;col<=col1;col++)for(int s=0;s<(1<<(k-1));s++){ // global sign fixed
     tot++;E e;e.a=A;e.b=B;for(int d=0;d<3;d++){e.lo[d]=e.glo[d]=H;e.hi[d]=e.ghi[d]=H+2;}
     for(int i=0;i<k;i++){int*p=cs[c[i]];int w=(s>>i&1)?-1:1;(((p[0]+p[1]+p[2]+col)&1)?e.a:e.b)[H+p[0]][H+p[1]][H+p[2]]=w;}
     bool g=false;for(int t=0;t<T;t++){e.step();if(e.n>lim||e.n==0){g=true;break;}bool ed=false;for(int d=0;d<3;d++)ed|=e.lo[d]<4||e.hi[d]>N-5;if(ed){g=true;break;}}
     if(g)grow++;else{int ex=0;for(int d=0;d<3;d++){ex=max(ex,H-e.lo[d]);ex=max(ex,e.hi[d]-H-2);}
       if(ex<6)still++;else{esc++;printf("S %d|",col);for(int i=0;i<k;i++)printf("%d,%d,%d,%d;",cs[c[i]][0],cs[c[i]][1],cs[c[i]][2],(s>>i&1)?-1:1);printf("|");
        for(int x=e.lo[0];x<=e.hi[0];x++)for(int y=e.lo[1];y<=e.hi[1];y++)for(int z=e.lo[2];z<=e.hi[2];z++)if(e.a[x][y][z]|e.b[x][y][z])printf("%d,%d,%d,%d,%d;",x-H,y-H,z-H,e.a[x][y][z],e.b[x][y][z]);puts("");}}
     for(int d=0;d<3;d++){e.lo[d]=e.glo[d];e.hi[d]=e.ghi[d];}e.clear();
   }
   int i=k-1;while(i>=0&&c[i]==27-k+i)i--;if(i<0)break;c[i]++;for(int j=i+1;j<k;j++)c[j]=c[j-1]+1;}
  fprintf(stderr,"k=%d seeds %ld grow/edge %ld still %ld escaped %ld\n",k,tot,grow,still,esc);}
}
