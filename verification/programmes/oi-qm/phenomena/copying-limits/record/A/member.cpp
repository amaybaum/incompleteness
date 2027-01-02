// box F = 1x4x6, region B = 2x2 square at its corner. In both staggered worlds: which auxiliary contents a put ALL 16 inputs (s,a) and ALL 16 targets (s,s,s,a')
// (original kept, clones shifted by (0,4) and (2,2)) into the giant orbit of the wave group?
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; const int A=4,B=6,n=24; const U N=1u<<24; int id(int y,int z){return (y<0||z<0||y>=A||z>=B)?-1:y+A*z;} int L(int i){return i%A+i/A;} const int LM=8;
int main(){ vector<int> ord(n);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[](int i,int j){return L(i)>L(j);}); auto cn=[&](U s,int y,int z){int k=id(y,z);return k<0?0:int(s>>k&1);};
 auto f=[&](U s,int a,int b){U w=s;for(int i:ord){int y=i%A,z=i/A,j,k=a+b;j=id(y+1,z);k+=j<0?b:int(w>>j&1);j=id(y,z+1);k+=j<0?b:int(w>>j&1);j=id(y-1,z);k+=j<0?a:int(s>>j&1);j=id(y,z-1);k+=j<0?a:int(s>>j&1);if(k>=2&&k<=4)w^=1u<<i;}return w;};
 vector<char> G(N); long m=0; for(U r=12345;m<10000000;r+=7919){ fill(G.begin(),G.end(),0); vector<U> st{r%N};G[r%N]=1;m=0;while(!st.empty()){U s=st.back();st.pop_back();m++;U h[3]={f(s,0,0),f(f(s,0,1),1,0),f(f(f(s,0,1),1,1),1,0)};for(U x:h)if(!G[x]){G[x]=1;st.push_back(x);}}}
 printf("giant orbit: %ld\n",m);
 auto be=[&](int w,U s){int S=LM+((LM^w)&1);int t[n];for(int i=0;i<n;i++)t[i]=((L(i)^w)&1)?-1:0;U x=s;for(int T=1;T<=S;T++){U y=x;for(int i=0;i<n;i++)if(t[i]==T-2&&T+L(i)<=S){int k=cn(x,i%A+1,i/A)+cn(x,i%A-1,i/A)+cn(x,i%A,i/A+1)+cn(x,i%A,i/A-1);if(k>=2&&k<=4)y^=1u<<i;t[i]=T;}x=y;}return x;};
 auto put=[&](int s,int y,int z){return (U)((s&1)<<id(y,z)|(s>>1&1)<<id(y+1,z)|(s>>2&1)<<id(y,z+1)|(s>>3&1)<<id(y+1,z+1));};
 U used0=put(15,0,0),used=used0|put(15,0,4)|put(15,2,2); mt19937 R(3);
 for(int w=0;w<2;w++){long in=0,out=0,tot=0,both=0;U ex=0; vector<int> fr;for(int i=0;i<n;i++)if(!(used>>i&1))fr.push_back(i);
  for(U q=0;q<(1u<<fr.size());q++){U a=0;for(size_t j=0;j<fr.size();j++)if(q>>j&1)a|=1u<<fr[j];bool x=true,y=true;for(int s=0;s<16;s++){x&=G[be(w,a|put(s,0,0))];y&=G[be(w,a|put(s,0,0)|put(s,0,4)|put(s,2,2))];}tot++;in+=x;out+=y;if(x&&y){if(!both)ex=a;both++;}}
  printf("world %d: auxiliary contents %ld, all inputs in the giant orbit %ld, all targets %ld, both with the same contents %ld (first %u)\n",w,tot,in,out,both,ex);}
}
