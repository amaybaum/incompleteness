// Class (d): knowledge made from inside. Rounded rule q=2, quiet surroundings (nothing leaves a box).
// Apparatus box A (a x b x c cells), source S=(-1,sy,sz) attached to a face. At tick -T0 some slots of A are known, all others uniform, S=(0,0).
// A runs alone for T0 ticks; then S is loaded with an unknown state; after T more ticks two complementary parts of the bounding box are read (any decoder).
// The two parity worlds are independent, each is searched alone and then matched. usage: a b c sy sz T0max Tmax uniform(1/0) list
#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
int main(int n,char**v){int a=atoi(v[1]),b=atoi(v[2]),c=atoi(v[3]),sy=atoi(v[4]),sz=atoi(v[5]),T0m=atoi(v[6]),Tm=atoi(v[7]),uni=atoi(v[8]),lst=atoi(v[9]);
 int N=(a+1)*b*c; bool aut=getenv("AUTO")!=nullptr; auto id=[&](int x,int y,int z){return (x*b+y)*c+z;}; vector<array<int,3>>co(N); vector<U>nb(N,0);
 for(int x=0;x<=a;x++)for(int y=0;y<b;y++)for(int z=0;z<c;z++){int i=id(x,y,z);co[i]={x,y,z};
  int d[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};for(auto&e:d){int X=x+e[0],Y=y+e[1],Z=z+e[2];if(X>=0&&X<=a&&Y>=0&&Y<b&&Z>=0&&Z<c)nb[i]|=1u<<id(X,Y,Z);}}
 int S=id(0,sy,sz); vector<int>par(N);for(int i=0;i<N;i++)par[i]=(co[i][0]+co[i][1]+co[i][2]+sy+sz)&1; // 0 = sublattice of S
 U full=(1u<<N)-1; vector<U> f0(full+1),f1(full+1); // update of sublattice 0 / 1
 auto up=[&](U s,int k){U r=s;for(int i=0;i<N;i++)if(par[i]==k){int m=__builtin_popcount(s&nb[i]);if(m>=2&&m<=4)r^=1u<<i;}return r;};
 for(U s=0;s<=full;s++){f0[s]=up(s,0);f1[s]=up(s,1);}
 vector<int>ap;for(int i=0;i<N;i++)if(co[i][0]>0)ap.push_back(i);int m=ap.size(); long cubes=1;for(int i=0;i<m;i++)cubes*=3;
 // world 0 (c): first update after tick 0 is sublattice 1. world 1 (p): sublattice 0.
 vector<int>st0(full+1,-1),st1(full+1,-1);int stamp=0;
 map<array<U,3>,vector<array<long,2>>> hit[2]; map<array<U,2>,map<U,array<long,2>>> raw[2]; long good=0;
 for(int w=0;w<2;w++)for(long q=1;q<cubes;q++){ vector<int>fr;U base=0;long k=q;int known=0;for(int i=0;i<m;i++){int d=k%3;k/=3;if(d==0)fr.push_back(ap[i]);else{known++;if(d==2)base|=1u<<ap[i];}}
  int u=fr.size(); if(getenv("MAXK")&&known>atoi(getenv("MAXK")))continue; if(!known||(1<<u)<2)continue; vector<U>K0(1u<<u);for(U s=0;s<K0.size();s++){U r=base;for(int i=0;i<u;i++)if(s>>i&1)r|=1u<<fr[i];K0[s]=r;}
  for(int T0=getenv("T0MIN")?atoi(getenv("T0MIN")):uni?1:0;T0<=T0m;T0++){vector<U>K=K0; for(auto&x:K)for(int t=-T0;t<0;t++){int sub=((t&1)?1:0)^(w==0?1:0); x=sub?f1[x]:f0[x];}
   if(uni){bool ok=true;for(int i:ap){size_t s=0;for(U x:K)s+=x>>i&1;if(uni!=2?2*s!=K.size():(s==0||s==K.size())){ok=false;break;}}if(ok&&uni>=2+1)for(size_t i=0;i<ap.size()&&ok;i++)for(size_t j=0;j<i&&ok;j++){size_t s=0;for(U x:K)s+=__builtin_popcount(x&(1u<<ap[i]|1u<<ap[j]))&1;if(2*s!=K.size())ok=false;
     if(uni>=4)for(size_t l=0;l<j&&ok;l++){size_t s=0;for(U x:K)s+=__builtin_popcount(x&(1u<<ap[i]|1u<<ap[j]|1u<<ap[l]))&1;if(2*s!=K.size())ok=false;}}
    if(!ok)continue;}
   vector<U>A0=K,A1=K;for(auto&x:A1)x|=1u<<S;
   if(aut){bool ok=true;for(size_t j=0;j<K.size()&&ok;j++){U y=K0[j]|1u<<S;for(int t=-T0;t<0;t++){int sub=((t&1)?1:0)^(w==0?1:0);y=sub?f1[y]:f0[y];}if(y!=(K[j]|1u<<S)||(K[j]>>S&1))ok=false;}if(!ok)continue;}
   for(int T=1;T<=Tm;T++){int sub=((T-1)&1)^(w==0?1:0);for(auto&x:A0)x=sub?f1[x]:f0[x];for(auto&x:A1)x=sub?f1[x]:f0[x];
    {U c1=full,c0=0;for(U x:A1)c1&=x;for(U x:A0)c0|=x;U r=c1&~c0;if(__builtin_popcount(r)>1){auto&g=raw[w][{(U)T0,(U)T}];auto it=g.find(r);if(it==g.end()||it->second[1]>known)g[r]={q,known};}}
    if(lst>=0)for(U M=0;M<=full/2;M++){bool ok=true;for(U P:{M,full^M}){stamp++;for(U x:A0)st0[x&P]=stamp;for(U x:A1)if(st0[x&P]==stamp){ok=false;break;}if(!ok)break;}
     if(ok)hit[w][{(U)T0,(U)T,M}].push_back({q,known});}}}
 }
 if(getenv("TT"))for(int w=0;w<2;w++){map<array<U,2>,int>z;for(auto&h:hit[w])z[{h.first[0],h.first[1]}]++;printf("world %d (T0,T):masks",w);for(auto&x:z)printf(" (%u,%u):%d",x.first[0],x.first[1],x.second);puts("");}
 // complement masks: M ranges over half the sets, the pair {M,~M} is the same for both worlds
 set<array<long,2>> best; int minK=99; size_t cnt=0; array<U,3> bk{};
 for(auto&h:hit[0]){auto it=hit[1].find(h.first);if(it==hit[1].end())continue;cnt++;long k0=99,k1=99;for(auto&x:h.second)k0=min(k0,x[1]);for(auto&x:it->second)k1=min(k1,x[1]);if(k0+k1<minK){minK=k0+k1;bk=h.first;}}
 printf("box %dx%dx%d S(%d,%d) cells %d: keys c-world %zu p-world %zu common %zu",a,b,c,sy,sz,m,hit[0].size(),hit[1].size(),cnt);
 if(cnt)printf(" fewest known slots %d of %d at T0=%u T=%u mask=%x",minK,2*m,bk[0],bk[1],bk[2]);puts("");
 if(cnt&&lst){int o=0;for(auto&h:hit[0]){auto it=hit[1].find(h.first);if(it==hit[1].end())continue;if(o>=lst)break;if(getenv("MIN")){long a0=99,a1=99;for(auto&x:h.second)a0=min(a0,x[1]);for(auto&x:it->second)a1=min(a1,x[1]);if(a0+a1>minK)continue;}o++;
   printf(" T0=%u T=%u P1:",h.first[0],h.first[1]);for(int i=0;i<N;i++)if(h.first[2]>>i&1)printf("(%d,%d,%d)",co[i][0]-1,co[i][1],co[i][2]);
   for(int w=0;w<2;w++){auto x=*min_element((w?it->second:h.second).begin(),(w?it->second:h.second).end(),[](auto&p,auto&q){return p[1]<q[1];});printf(w?" p-world ":" c-world ");long k=x[0];for(int i=0;i<m;i++){int d=k%3;k/=3;auto&g=co[ap[i]];if(d)printf("(%d,%d,%d)=%d ",g[0]-1,g[1],g[2],d-1);}}puts("");}}

 // raw clones: two different cells that both hold the complete state (p,c) at one tick
 int o=0;long bk2=99;array<long,8>b2{};size_t nr=0;for(auto&g:raw[0]){auto it=raw[1].find(g.first);if(it==raw[1].end())continue;for(auto&x:g.second)for(auto&y:it->second){U r=x.first&y.first;if(__builtin_popcount(r)>1){nr++;if(getenv("ALL"))printf("  raw T0=%u T=%u cells %x known %ld+%ld\n",g.first[0],g.first[1],r,x.second[1],y.second[1]);if(x.second[1]+y.second[1]<bk2){bk2=x.second[1]+y.second[1];b2={x.second[0],y.second[0],(long)g.first[0],(long)g.first[1],(long)r};}}}}
 printf(" raw double holders of (p,c): %zu",nr);if(nr){printf(" fewest known %ld of %d T0=%ld T=%ld cells",bk2,2*m,b2[2],b2[3]);for(int i=0;i<N;i++)if(b2[4]>>i&1)printf("(%d,%d,%d)",co[i][0]-1,co[i][1],co[i][2]);
  for(int w=0;w<2;w++){printf(w?" p-world ":" c-world ");long k=b2[w];for(int i=0;i<m;i++){int d=k%3;k/=3;auto&g=co[ap[i]];if(d)printf("(%d,%d,%d)=%d ",g[0]-1,g[1],g[2],d-1);}}}puts("");
}
