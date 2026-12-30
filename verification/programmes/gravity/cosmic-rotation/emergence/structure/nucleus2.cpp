// Which small edits of the flat background grow?  integers, exact cone in a box of half-width T+3 (support within 2 of origin).
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <map>
#include <string>
#include <cstring>
using namespace std;static inline int R3(int m){m+=1;return m>=0?m/3:-((-m+2)/3);}
struct C{int x,y,z,s,v;};// s=0 newer, 1 older
int H=70,W=2*H+1;vector<int>A,B;
int I(int x,int y,int z){return((x+H)*W+y+H)*W+z+H;}
// returns number of nonzero cells at time T, or -(period) if state recurs to start (exact period<=T)
int run(const vector<C>&c,int T,int&rad){fill(A.begin(),A.end(),0);fill(B.begin(),B.end(),0);int*p=&A[0],*o=&B[0];int ext=0;for(auto&k:c){(k.s?o:p)[I(k.x,k.y,k.z)]+=k.v;ext=max({ext,abs(k.x),abs(k.y),abs(k.z)});}
 int e=ext;vector<int>A0,B0;int per=0;for(int t=0;t<T;t++){int ne=e;bool same=true;for(int x=-e-1;x<=e+1;x++)for(int y=-e-1;y<=e+1;y++)for(int z=-e-1;z<=e+1;z++){int i=I(x,y,z);int s=p[i+1]+p[i-1]+p[i+W]+p[i-W]+p[i+W*W]+p[i-W*W];o[i]=R3(s)-o[i];if(o[i]&&max({abs(x),abs(y),abs(z)})>e)ne=e+1;}
  swap(p,o);e=ne;
  // recurrence test: p should equal start newer, o start older
  long np=0;for(auto&k:c)if((k.s?o:p)[I(k.x,k.y,k.z)]!=k.v)same=false;
  if(same&&e<=ext+1){long n1=0;for(int x=-e;x<=e;x++)for(int y=-e;y<=e;y++)for(int z=-e;z<=e;z++)n1+=(p[I(x,y,z)]!=0)+(o[I(x,y,z)]!=0);if(n1==(long)c.size()){per=t+1;break;}}}
 rad=e;if(per)return-per;long n=0;for(int x=-e;x<=e;x++)for(int y=-e;y<=e;y++)for(int z=-e;z<=e;z++)n+=p[I(x,y,z)]!=0;return n;}
int main(){A.resize(W*W*W);B.resize(W*W*W);int rad;
 for(int a:{3,4,5}){for(int T:{20,40,60,64}){int n=run({{0,0,0,0,a}},T,rad);printf("one cell +%d newer slice: t=%d cells %d radius %d\n",a,T,n,rad);}}
 // three unit edits, each on one slice or both, signs; relative positions in |x|,|y|,|z|<=1..2
 vector<C>P;for(int x=-2;x<=2;x++)for(int y=-2;y<=2;y++)for(int z=-2;z<=2;z++)if(abs(x)+abs(y)+abs(z)<=2&&(x+y+z)%2==0&&(x||y||z))P.push_back({x,y,z,0,0});
 const int T=48;int tot=0,g=0,per=0,oth=0;map<string,int>ex;
 for(size_t i=0;i<P.size();i++)for(size_t j=i+1;j<P.size();j++)for(int sg=0;sg<4;sg++){vector<C>c={{0,0,0,0,1},{P[i].x,P[i].y,P[i].z,0,sg&1?-1:1},{P[j].x,P[j].y,P[j].z,0,sg&2?-1:1}};int n=run(c,T,rad);tot++;if(n<0)per++;else if(rad>=6){g++;if(ex.size()<6){char s[99];sprintf(s,"(0,0,0)+ (%d,%d,%d)%c (%d,%d,%d)%c -> %d cells r%d",c[1].x,c[1].y,c[1].z,c[1].v>0?'+':'-',c[2].x,c[2].y,c[2].z,c[2].v>0?'+':'-',n,rad);ex[s]=1;}}else oth++;}
 printf("three unit edits of one slice, same parity, l1 distance 2 from origin: %d cases, periodic %d, growing (radius>=6 at t=48) %d, other %d\n",tot,per,g,oth);for(auto&k:ex)printf("  %s\n",k.first.c_str());
 // the smallest cube-corner / octahedron tests
 for(int k=2;k<=6;k++){vector<C>c;int d[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};for(int i=0;i<k;i++)c.push_back({d[i][0],d[i][1],d[i][2],0,1});int n=run(c,T,rad);printf("first %d neighbours of a site +1: %d cells r%d\n",k,n,rad);}
}
