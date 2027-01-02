// integer rule d' = R(sum6)-d_prev on a box; active-region stepping. q=0 integers; q>0: raw rule about constant c (field stores value-c, wraps)
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <random>
using namespace std;
typedef int16_t T;
struct Sim{int N,q,c;vector<T>A,B;int lo[3],hi[3];int t;int mx; // A older, B newer
 Sim(int n,int q_=0,int c_=0):N(n),q(q_),c(c_),A((size_t)n*n*n),B((size_t)n*n*n){reset();}
 void reset(){fill(A.begin(),A.end(),0);fill(B.begin(),B.end(),0);for(int i=0;i<3;i++){lo[i]=N;hi[i]=-1;}t=0;}
 size_t id(int x,int y,int z)const{return((size_t)x*N+y)*N+z;}
 void set(int s,int x,int y,int z,int v){x+=N/2;y+=N/2;z+=N/2;(s?B:A)[id(x,y,z)]=v;int p[3]={x,y,z};for(int i=0;i<3;i++){lo[i]=min(lo[i],p[i]);hi[i]=max(hi[i],p[i]);}}
 bool step(){ if(hi[0]<0){t++;return true;}
  for(int i=0;i<3;i++)if(lo[i]<2||hi[i]>N-3)return false;
  int nl[3]={N,N,N},nh[3]={-1,-1,-1};int M=0;
  T tmpb[4096];
  for(int x=lo[0]-1;x<=hi[0]+1;x++)for(int y=lo[1]-1;y<=hi[1]+1;y++){
   T*a=&A[id(x,y,0)];const T*b=&B[id(x,y,0)];const T*b1=b+N,*b2=b-N,*b3=b+(size_t)N*N,*b4=b-(size_t)N*N;
   int z0=lo[2]-1,z1=hi[2]+1;T any=0,mm=0;
   if(!q){for(int z=z0;z<=z1;z++){T S=b1[z]+b2[z]+b3[z]+b4[z]+b[z+1]+b[z-1];
     // floor((S+1)/3) with offset : S+1+3*1000 >=0
     uint16_t u=(uint16_t)(S+1+3000);T r=(T)(((uint32_t)u*43691u)>>17)-1000;T v=r-a[z];a[z]=v;any|=v;T w=v<0?-v:v;mm=mm>w?mm:w;}
   }else for(int z=z0;z<=z1;z++){int S=b1[z]+b2[z]+b3[z]+b4[z]+b[z+1]+b[z-1]+6*c;int v=((S+1)/3-(a[z]+c))%q;if(v<0)v+=q;v-=c;a[z]=v;any|=v;T w=abs(v);mm=max(mm,w);}
   if(any){M=max(M,(int)mm);nl[0]=min(nl[0],x);nh[0]=max(nh[0],x);nl[1]=min(nl[1],y);nh[1]=max(nh[1],y);
     int z=z0;while(!a[z])z++;nl[2]=min(nl[2],z);z=z1;while(!a[z])z--;nh[2]=max(nh[2],z);}
  }
  // active box = union of new slice & old newer slice: recompute as union conservatively
  for(int i=0;i<3;i++){lastlo[i]=curlo[i];lasthi[i]=curhi[i];curlo[i]=nl[i];curhi[i]=nh[i];}
  if(t==0){for(int i=0;i<3;i++){lastlo[i]=lo[i];lasthi[i]=hi[i];}}
  for(int i=0;i<3;i++){lo[i]=min(lastlo[i],curlo[i]);hi[i]=max(lasthi[i],curhi[i]);}
  swap(A,B);t++;mx=M;return true;}
 int lastlo[3],lasthi[3],curlo[3]={0,0,0},curhi[3]={0,0,0};
 long count()const{long n=0;if(hi[0]<0)return 0;for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++){const T*a=&A[id(x,y,0)],*b=&B[id(x,y,0)];for(int z=lo[2];z<=hi[2];z++)n+=(a[z]|b[z])!=0;}return n;}
};
