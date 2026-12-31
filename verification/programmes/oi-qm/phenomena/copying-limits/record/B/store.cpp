// Search for a STATIONARY store: half space x>=1 known (one parity world, few excitations), x<=0 unknown for ever, input bit at the origin at tick 0.
// three-valued simulation (0,1,?), sound: a value is kept only if it is the same for every noise.
#include <bits/stdc++.h>
using namespace std;typedef unsigned char B;
struct Sim{int X,W,H;vector<B>lo[2],hi[2],nl,nh;int n;int id(int x,int y,int z)const{return x+(X+2)*((y+H+1)+(W+2)*(z+H+1));}
 Sim(int X_,int H_):X(X_),W(2*H_+1),H(H_){n=(X+2)*(W+2)*(W+2);for(int i=0;i<2;i++){lo[i].assign(n,0);hi[i].assign(n,0);}nl=nh=lo[0];}
 void init(){for(int i=0;i<2;i++){fill(lo[i].begin(),lo[i].end(),0);fill(hi[i].begin(),hi[i].end(),0);for(int z=-H-1;z<=H+1;z++)for(int y=-H-1;y<=H+1;y++)hi[i][id(0,y,z)]=1;}}
 void step(){int a=1,b=X+2,c=(X+2)*(W+2);B*L=lo[1].data(),*U=hi[1].data(),*pl=lo[0].data(),*pu=hi[0].data(),*ql=nl.data(),*qu=nh.data();
  for(int z=-H;z<=H;z++)for(int y=-H;y<=H;y++){int s=id(1,y,z);for(int i=s;i<s+X;i++){B l=L[i-a]+L[i+a]+L[i-b]+L[i+b]+L[i-c]+L[i+c],u=U[i-a]+U[i+a]+U[i-b]+U[i+b]+U[i-c]+U[i+c];
    B f0=(u<=1)|(l>=5),f1=(l>=2)&(u<=4);B kn=f0|f1;B x=pl[i]^f1,y2=pu[i]^f1;B k2=kn&(pl[i]==pu[i]);ql[i]=k2&x;qu[i]=k2?y2:1;}}
  for(int z=-H-1;z<=H+1;z++)for(int y=-H-1;y<=H+1;y++){int i=id(0,y,z);ql[i]=0;qu[i]=1;}
  swap(lo[0],lo[1]);swap(hi[0],hi[1]);swap(lo[1],nl);swap(hi[1],nh);}
};
int main(int c,char**a){int seed=atoi(a[1]),mx=atoi(a[2]);double secs=atof(a[3]);int T=c>4?atoi(a[4]):36;mt19937 r(seed);Sim s0(9,8),s1(9,8);
 auto eval=[&](const vector<array<int,3>>&E,bool pr){s0.init();s1.init();for(auto&e:E){int sl=(((e[0]+e[1]+e[2])%2)+2)%2?0:1;for(Sim*s:{&s0,&s1})s->lo[sl][s->id(e[0],e[1],e[2])]=s->hi[sl][s->id(e[0],e[1],e[2])]=1;}
   int o=s0.id(0,0,0);s0.lo[1][o]=s0.hi[1][o]=0;s1.lo[1][o]=s1.hi[1][o]=1;int last=0;
   for(int t=1;t<=T;t++){s0.step();s1.step();int d=0;for(int i=0;i<s0.n;i++)d+=(s0.lo[1][i]==s0.hi[1][i])&(s1.lo[1][i]==s1.hi[1][i])&(s0.lo[1][i]!=s1.lo[1][i]);
     if(pr){printf(" t%d:%d",t,d);if(d&&d<5)for(int x=1;x<=9;x++)for(int y=-8;y<=8;y++)for(int z=-8;z<=8;z++){int i=s0.id(x,y,z);if((s0.lo[1][i]==s0.hi[1][i])&(s1.lo[1][i]==s1.hi[1][i])&(s0.lo[1][i]!=s1.lo[1][i]))printf("(%d,%d,%d)",x,y,z);}}
     if(d>=1)last=t;else if(t>last+2)break;}
   return last;};
 int best=0;auto t0=chrono::steady_clock::now();long it=0;auto rc=[&]{return array<int,3>{(int)(1+r()%mx),(int)(r()%5)-2,(int)(r()%5)-2};};
 while(chrono::duration<double>(chrono::steady_clock::now()-t0).count()<secs){vector<array<int,3>>E;int m=3+r()%6;for(int i=0;i<m;i++)E.push_back(rc());int v=eval(E,0),stale=0;
  while(stale<250){auto G=E;int k=r()%4;if(k==0&&G.size()<14)G.push_back(rc());else if(k==1&&G.size()>1)G.erase(G.begin()+r()%G.size());else G[r()%G.size()]=rc();sort(G.begin(),G.end());if(adjacent_find(G.begin(),G.end())!=G.end()){stale++;continue;}int w=eval(G,0);it++;if(w>v||(w==v&&G.size()<=E.size())){stale=w>v?0:stale+1;v=w;E=G;}else stale++;}
  if(v>best){best=v;printf("last=%d m=%zu:",v,E.size());for(auto&e:E)printf("(%d,%d,%d)",e[0],e[1],e[2]);puts("");eval(E,1);puts("");fflush(stdout);if(v>=T)break;}}
 printf("evals %ld best %d\n",it,best);}
