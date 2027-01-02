// F = 1x3x4 box in the plane x=0 (cells i=y+3z), wave-driven. Input: pair B={(0,0),(0,1)} (y,z) with arbitrary complete state.
// For each staggered world w=0,1 (2 bits each) search apparatus a and word so that at an even tick T=2N the original AND two translated clones hold the state.
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; const int A=3,B=4,n=12; const U N=4096; int id(int y,int z){return (y<0||z<0||y>=A||z>=B)?-1:y+A*z;} int L(int i){return i%A+i/A;} const int LM=5;
int best[2]={99,99};
U f[2][2][N],be[2][N],bi[2][N];
int main(int c,char**v){int W=atoi(v[1]),ap=atoi(v[2]); mt19937 R(atoi(v[3])); vector<int> ord(n);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[](int i,int j){return L(i)>L(j);});
 auto cn=[&](U s,int y,int z){int k=id(y,z);return k<0?0:int(s>>k&1);};
 for(int a=0;a<2;a++)for(int b=0;b<2;b++)for(U s=0;s<N;s++){U w=s;for(int i:ord){int y=i%A,z=i/A;int k=b+a; for(int d=0;d<2;d++){int j=d?id(y,z+1):id(y+1,z);k+=j<0?b:int(w>>j&1);j=d?id(y,z-1):id(y-1,z);k+=j<0?a:int(s>>j&1);}if(k>=2&&k<=4)w^=1u<<i;}f[a][b][s]=w;}
 for(int w=0;w<2;w++)for(U s=0;s<N;s++){ // slice state (cell i sits at time 0 if L=w mod 2 else -1) -> null state at index S (S>=LM, S=w mod 2)
   int S=LM+((LM^w)&1); vector<int> t(n); for(int i=0;i<n;i++)t[i]=((L(i)^w)&1)?-1:0; U x=s; for(int T=1;T<=S;T++){U y=x;for(int i=0;i<n;i++)if(t[i]==T-2&&t[i]+2+L(i)<=S){int k=cn(x,i%A+1,i/A)+cn(x,i%A-1,i/A)+cn(x,i%A,i/A+1)+cn(x,i%A,i/A-1);if(k>=2&&k<=4)y^=1u<<i;t[i]=T;}
     x=y;} be[w][s]=x;bi[w][x]=s;}
 int b0=id(0,0),b1=id(0,1); int tr[4][2]={{0,2},{2,0},{2,2},{1,1}}; int K=4;
 for(int w=0;w<2;w++) for(int q=0,got=0;q<ap;q++){ U a=R()&(N-1)&~((1u<<b0)|(1u<<b1)); array<U,4> x; for(int s=0;s<4;s++)x[s]=be[w][a|(s&1)<<b0|(s>>1)<<b1];
   function<void(int,int,array<U,4>,U)> go=[&](int d,int last,array<U,4> x,U word){ 
     if(last==1||d==0){} if(d>0&&last==0&&(d<2||(word>>(d-2)&1))){ // word ended, trailing zeros
        array<U,4> y=x; for(int k=1;k<K+6;k++){ if(k>=K){ U z[4];for(int s=0;s<4;s++)z[s]=bi[w][y[s]]; auto col=[&](int i){return (z[0]>>i&1)|(z[1]>>i&1)<<1|(z[2]>>i&1)<<2|(z[3]>>i&1)<<3;};
            if(col(b0)==10&&col(b1)==12){int m=0;string cl;for(auto&t:tr)if(col(id(t[0],t[1]))==10&&col(id(t[0],t[1]+1))==12){m++;cl+=" ("+to_string(t[0])+","+to_string(t[1])+")";} if(m>=2){string ws;for(int j=0;j<d;j++)ws+=char('0'+(word>>j&1));for(int j=1;j<k;j++)ws+='0';printf("world %d apparatus %u word %s N=%d T=%d clones at%s\n",w,a,ws.c_str(),d+k-1,2*(d+k-1),cl.c_str());return;}}}
          for(int s=0;s<4;s++)y[s]=f[0][0][y[s]];}}
     if(d==W)return; for(int b=0;b<2;b++){array<U,4> y;for(int s=0;s<4;s++)y[s]=f[last][b][x[s]];go(d+1,b,y,word|(U)b<<d);}};
   go(0,0,x,0); }
}
