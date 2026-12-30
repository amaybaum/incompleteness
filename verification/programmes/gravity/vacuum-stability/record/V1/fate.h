#include "sim.h"
struct Cell{int s,x,y,z,v;};
// returns 'P' period, 'M' shifted return, 'S' sign flip handled by continuing, 'G' box side>=L, 'U'
struct Fate{char k;int t;long n;int side;int mx;};
static void grab(const Sim&s,int*lo,int*dim,vector<T>&o){for(int i=0;i<3;i++){lo[i]=s.lo[i];dim[i]=s.hi[i]-s.lo[i]+1;}o.clear();if(s.hi[0]<0)return;for(int x=s.lo[0];x<=s.hi[0];x++)for(int y=s.lo[1];y<=s.hi[1];y++)for(int z=s.lo[2];z<=s.hi[2];z++){o.push_back(s.A[s.id(x,y,z)]);o.push_back(s.B[s.id(x,y,z)]);}}
static void tight(Sim&s){ // tight bbox of initial
 int l[3]={s.N,s.N,s.N},h[3]={-1,-1,-1};if(s.hi[0]<0)return;for(int x=s.lo[0];x<=s.hi[0];x++)for(int y=s.lo[1];y<=s.hi[1];y++)for(int z=s.lo[2];z<=s.hi[2];z++)if(s.A[s.id(x,y,z)]||s.B[s.id(x,y,z)]){int p[3]={x,y,z};for(int i=0;i<3;i++){l[i]=min(l[i],p[i]);h[i]=max(h[i],p[i]);}}for(int i=0;i<3;i++){s.lo[i]=l[i];s.hi[i]=h[i];}}
static Fate fate(Sim&s,const vector<Cell>&c,int Tm,int L){s.reset();for(auto&e:c)s.set(e.s,e.x,e.y,e.z,e.v);tight(s);
 int l0[3],d0[3];vector<T>o0,o;grab(s,l0,d0,o0);int side=0,mx=0;
 // need separate slice boxes for first step: conservative (union)
 for(int t=1;t<=Tm;t++){if(!s.step())return{'E',t,s.count(),side,mx};mx=max(mx,s.mx);for(int i=0;i<3;i++)side=max(side,s.hi[i]-s.lo[i]+1);
  bool same=true;for(int i=0;i<3;i++)same&=(s.hi[i]-s.lo[i]+1==d0[i]);
  if(same){int l[3],d[3];grab(s,l,d,o);if(o==o0){bool z=l[0]==l0[0]&&l[1]==l0[1]&&l[2]==l0[2];return{z?'P':'M',t,s.count(),side,mx};}}
  if(side>=L)return{'G',t,s.count(),side,mx};}
 return{'U',Tm,s.count(),side,mx};}
