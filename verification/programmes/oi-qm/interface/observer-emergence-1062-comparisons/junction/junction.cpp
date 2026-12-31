#include "rule.hpp"
using U=unsigned;
U key(int y,int z){return y*65536u+z;}
vector<U> P[4];
vector<bool> valid[4];
int loc[4][N];
int idx(int i,int u,int v){return (loc[i][u]<<16)+v;}
bool good(int i,int u,int v){return valid[i][idx(i,u,v)];}
bitset<N> kset[N];bool filled[N];
bool can(int v,int k){
 if(!filled[v]){
   for(int w=0;w<N;w++)kset[v][F(v,w)]=1;
   filled[v]=true;
 }
 return kset[v][k];
}
// Each pair is (Y,Z), except phase 3 stores (h,Z) with Y=h XOR A[1-b].
// The two choices share Z and the unknown right interface k.
void pairs_check(){
 init();
 for(int i=0;i<4;i++){
  int a=0;for(int u:S[i])loc[i][u]=a++;
  valid[i].resize(a*N);
 }
 for(int h:S[3]){

  for(int z=0;z<N;z++){
   int r=F(h^A[1],z),s=F(h^A[0],z);
   if(!allowed[0][r]||!allowed[0][s])continue;
   P[3].push_back(key(h,z));valid[3][idx(3,h,z)]=1;
 }
 }cout<<"P3 "<<P[3].size()<<endl;
 for(int round=0;round<4;round++){

  // Keep only pairs with admissible successors.
  for(int i=round?3:2;i>=0;i--){
   vector<U> res;
   vector<vector<int>> dest(N);
   if(i!=3)for(auto m:P[i+1])dest[m>>16].push_back(m%N);
   bool ok[N]={};for(auto m:P[(i+1)%4])ok[m>>16]=true;
   auto run=[&](int u,int v){
     int r,s,d=diag[v],g;
     if(i==3){r=F(u^A[1],v);s=F(u^A[0],v);g=r;}
     else {g=F(u,v);r=g^(i==0?D:i==1?E:0);s=r;if(!ok[r])return false;}
     int j=(i+1)%4;
     if(i!=3){for(int z:dest[r])if(!((g^z)&~d)&&can(v,g^z))return true;return false;}
     for(int k=d;;k=(k-1)&d){
       if(good(j,r,g^k)&&(i!=3||good(0,s,s^k))&&can(v,k))return true;
       if(!k)break;
     }
     return false;
   };
   if(!round){
    for(int u:S[i])for(int v=0;v<N;v++)if(run(u,v)){res.push_back(key(u,v));valid[i][idx(i,u,v)]=1;}
   }else{
    for(U t:P[i])if(run(t>>16,t%N))res.push_back(t);else{valid[i][idx(i,t>>16,t%N)]=0;}
   }
   swap(res,P[i]);set<int> Y,Z,M;for(auto q:P[i]){Y.insert(q>>16);Z.insert(q%N);M.insert(F(q>>16,q%N));}
   cout<<round<<" "<<i<<" "<<P[i].size()<<" "<<Y.size()<<" "<<Z.size()<<" "<<M.size();
   if(Y.size()<12)for(int y:Y)cout<<" "<<hex<<y<<dec;cout<<endl;
  }

  // Then require predecessors in order 2->3->0->1->2.
  for(int counter=0;counter<4;counter++){int i=(counter+2)%4;
   int j=(i+1)%4;
   set<U> reachable;set<int> dst;
   for(auto m:P[i]){
     int u=m>>16,v=m%N,g=F(u,v),r=g^(i==0?D:i==1?E:0),s=r;
     if(i==3){r=F(u^A[1],v);s=F(u^A[0],v);g=r;}
     dst.insert(r);dst.insert(s);
     int d=diag[v];for(int k=d;;k=(k-1)&d){
       if(allowed[j][r]&&good(j,r,g^k)&&(i!=3||good(0,s,s^k))&&can(v,k)){
         reachable.insert(key(r,g^k));if(i==3)reachable.insert(key(s,s^k));
       }
       if(k==0)break;
     }
   }
   vector<U> tmp;for(auto m:P[j])if(reachable.count(m))tmp.push_back(m);else{valid[j][idx(j,m>>16,m%N)]=0;}
   swap(tmp,P[j]);cout<<"forward "<<j<<" "<<P[j].size()<<" "<<dst.size()<<endl;
  }

 }
 assert(P[0].size()==422 && P[1].size()==210 && P[2].size()==83 && P[3].size()==309);
 for(U m:P[0])assert(((m>>16)==A[0]||(m>>16)==A[1]) && F(m>>16,m%N)==0);
 for(U m:P[1])assert((m>>16)==D);
 for(U m:P[2])assert(F(m>>16,m%N)==((m>>16)==C?E:0x777));
 for(U m:P[3]){
   int h=m>>16,z=m%N;
   assert(h==E || h==0x777);
   if(h==E)for(int b=0;b<2;b++)assert(F(h^A[1-b],z)==A[b] && (h^A[1-b])==B[1-b]);
 }
}

set<pair<int,int>> R[4];
vector<int> poss[N];
void load(){
 for(int i=0;i<4;i++)for(U m:P[i])R[i].insert({m>>16,m%N});
 for(int w=0;w<N;w++){int d=diag[w];for(int l=d;;l=(l-1)&d){poss[w].push_back(l);if(!l)break;}}
}
int main(){
 pairs_check();load();
 // Track W, the third slice, backwards along a putative exceptional frame.
 // Its change from the right may be ANY submask of diag[W].
 // Dropping Y from the key in each ok table overestimates the possibilities.
 map<int,set<int>> ok3,ok2,ok1;
 for(auto [h,z]:R[3])if(h!=E){
   int r=F(h^A[1],z),s=F(h^A[0],z);
   for(int w=0;w<N;w++){
     int k=F(z,w);
     if(!R[0].count({r,r^k})||!R[0].count({s,s^k}))continue;
     for(int l:poss[w]){
       int x=k^l;
       if(R[1].count({D,F(r,r^k)^F(r^k,x)})&&R[1].count({D,F(s,s^k)^F(s^k,x)})){ok3[z].insert(w);break;}
     }
   }
 }
 int n=0;for(auto &[z,s]:ok3)n+=s.size();cout<<"ok3 "<<n<<endl;assert(n==112);
 n=0;
 for(auto [u,v]:R[2])if(u!=C){
   int h=F(u,v);
   for(int w=0;w<N;w++){
     int k=F(v,w),z=h^k;if(!ok3.count(z))continue;
     for(int x:ok3[z])if(!((k^x)&~diag[w])){ok2[v].insert(w);n++;break;}
   }
 }
 cout<<"ok2 "<<n<<endl;assert(n==32);n=0;
 for(auto [u,v]:R[1])if((E^F(u,v))!=C){
   int g=F(u,v);
   for(int w=0;w<N;w++){
     int k=F(v,w),z=g^k;if(!R[2].count({g^E,z})||!ok2.count(z))continue;
     for(int x:ok2[z])if(!((k^x)&~diag[w])){ok1[v].insert(w);n++;break;}
   }
 }
 cout<<"ok1 "<<n<<endl;assert(n==6);
 n=0;
 for(auto [u,v]:R[0]){
   int g=F(u,v);
   for(int w=0;w<N;w++){
     int k=F(v,w),z=g^k;if(!ok1.count(z))continue;
     for(int x:ok1[z])if(!((k^x)&~diag[w])){n++;break;}
   }
 }
 cout<<"ok0 "<<n<<endl;assert(n==0);
 cout<<"PASS"<<endl;
}
