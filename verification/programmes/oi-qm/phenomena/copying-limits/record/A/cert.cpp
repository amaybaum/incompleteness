// certificate for larger boxes 1xAxB: a word whose permutation has one cycle of prime length > half of the giant orbit
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; int A,B,n;
bool prime(long p){for(long d=2;d*d<=p;d++)if(p%d==0)return 0;return p>1;}
int main(int c,char**v){A=atoi(v[1]);B=atoi(v[2]);long giant=atol(v[3]);int secs=atoi(v[4]);n=A*B;U N=1u<<n;auto id=[&](int y,int z){return (y<0||z<0||y>=A||z>=B)?-1:y+A*z;};
 vector<int> ord(n);iota(ord.begin(),ord.end(),0);auto L=[&](int i){return i%A+i/A;};stable_sort(ord.begin(),ord.end(),[&](int i,int j){return L(i)>L(j);});
 vector<U> up(n),lo(n);vector<int> nu(n,1),nl(n,1);for(int i=0;i<n;i++){int y=i%A,z=i/A;for(int j:{id(y+1,z),id(y,z+1)})if(j<0)nu[i]++;else up[i]|=1u<<j;for(int j:{id(y-1,z),id(y,z-1)})if(j<0)nl[i]++;else lo[i]|=1u<<j;}
 auto f=[&](U s,int a,int b){U w=s;for(int i:ord){int k=__builtin_popcount(w&up[i])+nu[i]*b+__builtin_popcount(s&lo[i])+nl[i]*a;w^=(U)(k>=2&&k<=4)<<i;}return w;};
 vector<U> g[3];for(auto&x:g)x.resize(N);for(U s=0;s<N;s++){g[0][s]=f(s,0,0);U t=f(s,0,1);g[1][s]=f(t,1,0);g[2][s]=f(f(t,1,1),1,0);}
 mt19937 R(5);vector<U> w(N);vector<char> se(N);time_t t0=time(0);int k=0;for(U s=0;s<N;s++)w[s]=s;string word;
 while(time(0)-t0<secs){k++;int h=R()%3;word+=char('0'+h);for(U s=0;s<N;s++)w[s]=g[h][w[s]]; if(word.size()<4)continue;
  // sample a random start; a cycle longer than half is hit with probability > 1/2
  for(int q=0;q<2;q++){U s=R()&(N-1),x=s;long m=0;do{x=w[x];m++;}while(x!=s);if(2*m>giant){if(m<giant-2&&prime(m)){printf("box 1x%dx%d: word %s has a cycle of prime length %ld > half of the giant orbit %ld (try %d)\n",A,B,word.c_str(),m,giant,k);return 0;}break;}}}
 printf("none in %d tries\n",k);}
