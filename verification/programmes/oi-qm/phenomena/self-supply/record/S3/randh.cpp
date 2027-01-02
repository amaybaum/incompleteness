// second program for random_h.py, bit-parallel (64 surroundings per word): fraction of uniformly random, exactly known surroundings for which
// {x>=1} and {x<=0} do NOT both determine the complete state of the origin at tick T. torus side 2T+4 (or 4th argument; 4T+2 = no wrap at all). usage: T batches seed side
#include <bits/stdc++.h>
using namespace std; typedef uint64_t W;
int main(int n,char**v){int T=atoi(v[1]),B=atoi(v[2]);mt19937_64 g(atoi(v[3]));int L=n>4?atoi(v[4]):2*T+4,o=L/2;long V=(long)L*L*L;auto id=[&](int x,int y,int z){return ((long)x*L+y)*L+z;};
 vector<W>P0(V),C0(V);vector<W>A[3],Q[3];long bad=0;
 auto step=[&](vector<W>&P,vector<W>&C){ // P <- F(sum C)^P then swap
  for(int x=0;x<L;x++){int xp=(x+1)%L,xm=(x+L-1)%L;for(int y=0;y<L;y++){int yp=(y+1)%L,ym=(y+L-1)%L;W*c=&C[id(x,y,0)],*a1=&C[id(xp,y,0)],*a2=&C[id(xm,y,0)],*a3=&C[id(x,yp,0)],*a4=&C[id(x,ym,0)],*p=&P[id(x,y,0)];
   for(int z=0;z<L;z++){W a=a1[z],b=a2[z],d=a3[z],e=a4[z],f=c[z+1==L?0:z+1],h=c[z?z-1:L-1];
    W s1=a^b^d,c1=(a&b)|(a&d)|(b&d),s2=e^f^h,c2=(e&f)|(e&h)|(f&h);W s=s1^s2,k=s1&s2;W t=c1^c2^k,u=(c1&c2)|(c1&k)|(c2&k); // sum=s+2t+4u
    p[z]^=(t&~u)|(u&~t&~s);}}} swap(P,C);};
 for(int b=0;b<B;b++){for(auto&x:P0)x=g();for(auto&x:C0)x=g();for(int k=0;k<3;k++){A[k]=P0;Q[k]=C0;}A[1][id(o,o,o)]^=~0ull;Q[2][id(o,o,o)]^=~0ull;
  for(int k=0;k<3;k++)for(int t=0;t<T;t++)step(A[k],Q[k]);
  W ok=~0ull;for(int k=1;k<3;k++){W r=0,l=0;for(int x=1;x<L;x++){W d=0;for(long i=id(x,0,0);i<id(x,0,0)+(long)L*L;i++)d|=(A[0][i]^A[k][i])|(Q[0][i]^Q[k][i]);(x>o?r:l)|=d;}ok&=r&l;}
  bad+=64-__builtin_popcountll(ok);}
 printf("side %d T=%d surroundings %d not copied %ld fraction %.5f\n",L,T,64*B,bad,bad/(64.0*B));}
