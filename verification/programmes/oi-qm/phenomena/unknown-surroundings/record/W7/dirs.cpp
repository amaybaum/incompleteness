// Contents of a box a x b x c (one half-world) against plane waves from all 8 corner directions.
// Step 1: K = {(null state e, mask of cells protected against every wave from direction (1,1,1))}, exhaustive over 2^n.
// Step 2: contents protected against every wave from each of the 8 directions (each direction alone).
// Step 3: closure under switching between directions (sw=1: any two; sw=2: only directions that differ in one axis).
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <unordered_map>
#include <map>
#include <set>
#include <deque>
using namespace std; typedef uint32_t w;
static int a,b,c,n,U[32][3],L[32][3],co[32][3];
static int id(int x,int y,int z){return (x<0||y<0||z<0||x>=a||y>=b||z>=c)?31:(x*b+y)*c+z;}
static inline w pi(w e,int g){for(int i=n-1;i>=0;i--){int l=(e>>L[i][0]&1)+(e>>L[i][1]&1)+(e>>L[i][2]&1),u=(e>>U[i][0]&1)+(e>>U[i][1]&1)+(e>>U[i][2]&1);
  int d=l-u;int t=g?(d>=2||d<=-2):(l+u>=2&&l+u<=4);e^=(w)t<<i;}return e;}
static w alive(w e,w m,int d){w p=pi(e,0),q=pi(e,1);m&=p^q;if(!m||!d)return m;m=alive(p,m,d-1);if(m)m=alive(q,m,d-1);return m;}
// flat state: cell i carries time tau = (k(i)+par)&1 ; evolve with zero outside
static w flatstep(w x,int cls){w y=x;for(int i=0;i<n;i++)if(((co[i][0]+co[i][1]+co[i][2])&1)==cls){int s=0;for(int j=0;j<3;j++)s+=(x>>U[i][j]&1)+(x>>L[i][j]&1);if(s>=2&&s<=4)y^=1u<<i;}return y;}
static w tonull(w x,int par){ // null slice t = C - k, C=2*(a+b+c)+par' so that parity fits
  int C=2*(a+b+c);if((C+par)&1)C++; // cell k has times = k+par mod 2 ; C-k
  // cells with k+par even have t=0 now, odd t=1
  int KM=a+b+c-3;w r=0;w cur=x; // at stage T: cells of even class at time T or T+1..
  for(int t=0;t<=C;t++){ // cur holds values: cells with parity(k+par)==t%2 at time t, others at t+1
    for(int i=0;i<n;i++){int k=co[i][0]+co[i][1]+co[i][2];if(C-k==t)r|=(cur>>i&1)<<i;}
    // advance: cells of class time t -> t+2 using others at t+1
    cur=flatstep(cur,(t+par)&1);} (void)KM;return r;}
static w fromnull(w e,int par){ // continue with f=0 and read a flat slice (same orbit under zero outside)
  int KM=a+b+c-3;int C=0;while(((C+par)&1))C++; // cell time C-k ; run j steps: time C-k+2j ; want time T (even, >=C) if k+par even else T+1
  int T=2*((C+2)/2);w x=0;int steps=(T+1-C+KM)/2+2;w y=e;
  for(int j=0;j<=steps;j++){for(int i=0;i<n;i++){int k=co[i][0]+co[i][1]+co[i][2];int t=C-k+2*j;if(t==(((k+par)&1)?T+1:T))x|=(y>>i&1)<<i;}y=pi(y,0);}return x;}
static w refl(w x,int v){w y=0;for(int i=0;i<n;i++)if(x>>i&1){int X=v&1?a-1-co[i][0]:co[i][0],Y=v&2?b-1-co[i][1]:co[i][1],Z=v&4?c-1-co[i][2]:co[i][2];y|=1u<<id(X,Y,Z);}return y;}
static int parv(int v){int p=0;if(v&1)p+=a-1;if(v&2)p+=b-1;if(v&4)p+=c-1;return p&1;}
int main(int ac,char**av){a=atoi(av[1]);b=atoi(av[2]);c=atoi(av[3]);n=a*b*c;
 for(int x=0;x<a;x++)for(int y=0;y<b;y++)for(int z=0;z<c;z++){int i=id(x,y,z);co[i][0]=x;co[i][1]=y;co[i][2]=z;U[i][0]=id(x+1,y,z);U[i][1]=id(x,y+1,z);U[i][2]=id(x,y,z+1);L[i][0]=id(x-1,y,z);L[i][1]=id(x,y-1,z);L[i][2]=id(x,y,z-1);}
 unordered_map<w,w> K;for(w e=0;e<(1u<<n);e++){w m=alive(e,(1u<<n)-1,6);if(m)K[e]=m;}
 bool ch=true;while(ch){ch=false;for(auto it=K.begin();it!=K.end();){w e=it->first,p=pi(e,0),q=pi(e,1);auto P=K.find(p),Q=K.find(q);w m=it->second&(p^q);m&=P==K.end()?0:P->second;m&=Q==K.end()?0:Q->second;if(m!=it->second)ch=true;if(!m)it=K.erase(it);else{it->second=m;++it;}}}
 size_t tot=0;for(auto&k:K)tot+=__builtin_popcount(k.second);printf("%dx%dx%d one direction: %zu states, %zu (state,cell) pairs\n",a,b,c,K.size(),tot);fflush(stdout);
 // step 2
 map<w,w> S;for(auto&k:K){w x=fromnull(k.first,0);if(tonull(x,0)==0&&k.first){} 
   w m=~0u;for(int v=0;v<8&&m;v++){w y=refl(x,v);w e=tonull(y,parv(v));auto it=K.find(e);m&=it==K.end()?0:refl(it->second,v);}
   if(m)S[x]=m;}
 tot=0;for(auto&k:S)tot+=__builtin_popcount(k.second);printf(" each of 8 directions alone: %zu contents, %zu pairs\n",S.size(),tot);
 { int q=0;for(auto&k:S)if(q++<6)printf("   content %x cells %x\n",k.first,k.second);} fflush(stdout);
 map<w,w> S0=S;for(int sw=2;sw>=1;sw--){ // sw=2: pairs v, v^axis for a fixed axis only ; sw=1 all
  for(int ax=0;ax<(sw==2?3:1);ax++){S=S0;
  ch=true;while(ch&&!S.empty()){ch=false;map<w,w> N;for(auto&k:S){w m=k.second;for(int v=0;v<8&&m;v++){ // for sw==2 switching inside pair {v,v^axis}: approximated by closure of all four pairs of this axis (stated)
     w e=tonull(refl(k.first,v),parv(v));set<pair<w,int>> seen;deque<pair<w,int>> Q;Q.push_back({e,0});seen.insert({e,0});
     while(!Q.empty()&&m){auto [z,f]=Q.front();Q.pop_front();if(!f){w x=refl(fromnull(z,parv(v)),v);auto it=S.find(x);m&=it==S.end()?0:it->second;}
       for(int g=0;g<2;g++){pair<w,int> o{pi(z,g),f^g};if(seen.insert(o).second)Q.push_back(o);}}}
     if(m!=k.second)ch=true;if(m)N[k.first]=m;}S.swap(N);}
  if(sw==1){tot=0;for(auto&k:S)tot+=__builtin_popcount(k.second);printf(" free switching between all directions: %zu contents, %zu pairs\n",S.size(),tot);int q=0;for(auto&k:S)if(q++<6)printf("   content %x cells %x\n",k.first,k.second);} }}
}
