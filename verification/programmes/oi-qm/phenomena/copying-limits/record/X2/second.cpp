// second program for the 2x2x2 sheet device: bytes, one world state at a time, preparation written directly from the pulse list, exact comparison of whole parts
#include <cstdio>
#include <vector>
#include <set>
#include <string>
using namespace std; const int R=14,N=2*R+3,T=40,S0=5; int at(int x,int y,int z){return (x+R+1)*N*N+(y+R+1)*N+z+R+1;}
struct P{int a;vector<int> f;};
int main(int c,char**){ vector<P> w={{2,{0,1,3}},{1,{1}},{2,{1,3,-1}},{1,{1,2,3,-1}},{2,{0}},{2,{3}}}; if(c>1)w.clear(); // argument: control without pulses
 set<string> seen[2][6]; int prep=0,nmax=0; for(int wo=0;wo<2;wo++)for(int s=0;s<256;s++){ vector<char> A(N*N*N),B(A); prep=0;
  for(int k=0;k<(int)w.size();k++)for(int j:w[k].f)for(int x=-R;x<=R;x++)for(int y=-R;y<=R;y++)for(int z=-R;z<=R;z++){int g=w[k].a==0?x:w[k].a==1?y:z;if(g!=j)continue;int d=x+y+z-S0-4*k;if(d==0||d==1){B[at(x,y,z)]=1;prep++;}if(d==1||d==2){A[at(x,y,z)]=1;prep++;}}
  int j=0;for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++,j++)((x+y+z)%2==wo?B:A)[at(x,y,z)]=s>>j&1;
  for(int t=0;t<T;t++){for(int x=-R;x<=R;x++)for(int y=-R;y<=R;y++)for(int z=-R;z<=R;z++){int i=at(x,y,z),m=B[i-1]+B[i+1]+B[i-N]+B[i+N]+B[i-N*N]+B[i+N*N];A[i]^=(m==2||m==3||m==4);}A.swap(B);}
  string q[6];for(int x=-R;x<=R;x++)for(int y=-R;y<=R;y++)for(int z=-R;z<=R;z++){if(x>=0&&x<2&&y>=0&&y<2&&z>=0&&z<2)continue;char v=A[at(x,y,z)]*2+B[at(x,y,z)]+'0';q[(x+y+z)&1]+=v;if(y<z)q[2]+=v;if(y>z)q[3]+=v;if(x<-3)q[4]+=v;if(x>1)q[5]+=v;}
  for(int p=0;p<6;p++)seen[wo][p].insert(q[p]);}
 printf("excited slots prepared %d ; different part states (even, odd, y<z, y>z, x<-3, x>=2):",prep);for(int wo=0;wo<2;wo++){for(int p=0;p<6;p++)printf(" %zu",seen[wo][p].size());printf(" |");}puts("");}
