// One parity world on a box in quiet surroundings (box confines, quiet outside). One slot per cell; at tick t the cells of parity t+1 are updated.
// Source: two slots i<j. Laws: every other slot known 0, known 1 or unknown. All ticks up to the order of the permutation on the support (cap), all cuts, any decoder.
// usage: world X Y Z add cap
#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
int n,X,Y,Z; vector<int> nb[16]; int par_[16];
int main(int a,char**v){X=atoi(v[1]);Y=atoi(v[2]);Z=atoi(v[3]);int add=atoi(v[4]);int cap=atoi(v[5]);int only=a>6?atoi(v[6]):-1;n=X*Y*Z;
 auto id=[&](int x,int y,int z){return x+X*(y+Y*z);};
 for(int z=0;z<Z;z++)for(int y=0;y<Y;y++)for(int x=0;x<X;x++){int i=id(x,y,z);par_[i]=(x+y+z)&1;
  if(x)nb[i].push_back(id(x-1,y,z));if(x<X-1)nb[i].push_back(id(x+1,y,z));if(y)nb[i].push_back(id(x,y-1,z));if(y<Y-1)nb[i].push_back(id(x,y+1,z));if(z)nb[i].push_back(id(x,y,z-1));if(z<Z-1)nb[i].push_back(id(x,y,z+1));}
 U N=1u<<n; vector<U> m[2],st[2]; vector<U> nm(n);for(int i=0;i<n;i++){nm[i]=0;for(int k:nb[i])nm[i]|=1u<<k;}
 for(int s=0;s<2;s++){st[s].resize(N);for(U w=0;w<N;w++){U o=w;for(int i=0;i<n;i++)if(par_[i]==s){int c=__builtin_popcount(w&nm[i]);int f=add?c&1:(c+1)/3&1;o^=(U)f<<i;}st[s][w]=o;}}
 // order of the two-tick map (max of cycle-lcm) 
 {vector<char> seen(N,0);unsigned long long L=1;for(U w=0;w<N;w++)if(!seen[w]){unsigned long long k=0;U x=w;do{seen[x]=1;x=st[1][st[0][x]];k++;}while(x!=w);L=L/__gcd(L,k)*k;if(L>1e15){L=0;break;}}printf("box %dx%dx%d %s order of two-tick map %llu\n",X,Y,Z,add?"additive":"rounded",L);}
 long hist[5][16];memset(hist,0,sizeof hist);string ex[16];int exk[16];fill(exk,exk+16,-1);long compl_=0,capped=0,laws=0; vector<int> mark; 
 vector<unsigned char> A(N),B(N);
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){U src=(1u<<i)|(1u<<j);U rest=(N-1)&~src;
  for(U unk=rest;;unk=(unk-1)&rest){U kn=rest&~unk; int k=__builtin_popcount(kn); if(k>0){
   if(only<0||only==k) for(U val=kn;;val=(val-1)&kn){
     // support
     vector<U> w0;vector<int> s;for(U u=unk;;u=(u-1)&unk){for(int q=0;q<4;q++){w0.push_back(val|u|((U)(q&1)<<i)|((U)(q>>1)<<j));s.push_back(q);}if(!u)break;}
     bool any=false; for(int first=0;first<2;first++){ vector<U> w=w0;int got=0;bool two=false;bool closed=false;laws++;
     for(int t=1;t<=cap;t++){for(auto&x:w)x=st[(t+first)&1][x];
       for(U P=1;P<N/2;P++){ // cuts up to swap
         U Q=(N-1)&~P; unsigned char rP=0,rQ=0; // confusion relation as union-find on 4
         int up[4]={0,1,2,3},uq[4]={0,1,2,3};
         auto fnd=[&](int*u,int x){while(u[x]!=x)x=u[x];return x;};
         for(auto x:w)A[x&P]=B[x&Q]=0; 
         for(size_t e=0;e<w.size();e++){A[w[e]&P]|=1<<s[e];}
         for(auto x:w){int M=A[x&P];if(M&(M-1)){int f=__builtin_ctz(M);for(int q=f+1;q<4;q++)if(M>>q&1){int a1=fnd(up,f),b1=fnd(up,q);if(a1!=b1)up[b1]=a1;}}}
         for(auto x:w)A[x&P]=0;
         {int r=fnd(up,0);if(fnd(up,1)==r&&fnd(up,2)==r&&fnd(up,3)==r)continue;}
         for(size_t e=0;e<w.size();e++){B[w[e]&Q]|=1<<s[e];}
         for(auto x:w){int M=B[x&Q];if(M&(M-1)){int f=__builtin_ctz(M);for(int q=f+1;q<4;q++)if(M>>q&1){int a1=fnd(uq,f),b1=fnd(uq,q);if(a1!=b1)uq[b1]=a1;}}}
         for(auto x:w)B[x&Q]=0;
         auto fun=[&](int*u){int g=0;auto e=[&](int x,int y){return fnd(u,x)==fnd(u,y);};
            if(e(0,2)&&e(1,3))g|=1; if(e(0,1)&&e(2,3))g|=2; if(e(0,3)&&e(1,2))g|=4; if(!e(0,1)&&!e(0,2)&&!e(0,3)&&!e(1,2)&&!e(1,3)&&!e(2,3))g|=15; return g;};
         // g bits: functions DETERMINED: value of i (1), of j (2), parity (4), all (8): relation must not cross classes
         auto det=[&](int*u){int g=0;auto e=[&](int x,int y){return fnd(u,x)==fnd(u,y);};
            if(!e(0,1)&&!e(0,3)&&!e(2,1)&&!e(2,3))g|=1; if(!e(0,2)&&!e(0,3)&&!e(1,2)&&!e(1,3))g|=2; if(!e(0,1)&&!e(0,2)&&!e(3,1)&&!e(3,2))g|=4; if((g&7)==7)g|=8; return g;};
         (void)fun; int p=det(up),q=det(uq); got|=p&q; if((p&7)&&(q&7)&&((p&7)!=(q&7)||(p&8)))two=true; }
       if((t&1)==0&&w==w0){closed=true;break;}
       if(got==15)break;}
     if(!closed&&got!=15)capped++;
     int b=got&7; if(got&8)b=8; hist[0][b]++; if(b==7&&!two)compl_++;
     if(b!=8&&k>exk[b]){exk[b]=k;char z[200];snprintf(z,200,"source %d,%d known %x values %x first %d closed %d two-different-at-once %d",i,j,kn,val,first,closed,two);ex[b]=z;}
     if(b==8&&(exk[8]<0||k<exk[8])){exk[8]=k;char z[200];snprintf(z,200,"(fewest) source %d,%d known %x values %x",i,j,kn,val);ex[8]=z;}
     }
     if(!val)break;}
   } if(!unk)break;}}
 const char*nm2[9]={"none","i only","j only","i,j","parity only","i,parity","j,parity","i,j,parity separately, never jointly","complete"};
 printf("laws %ld, not run to the full period %ld\n",laws,capped);
 for(int b=0;b<9;b++)printf("%-38s %8ld  known slots %d  %s\n",nm2[b],hist[0][b],exk[b],ex[b].c_str());
 printf("three separately and no two different ones ever in disjoint parts: %ld\n",compl_);}
