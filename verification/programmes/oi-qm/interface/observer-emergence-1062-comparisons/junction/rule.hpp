#pragma once
#ifdef NDEBUG
#error Assertions are required
#endif
// Square bit 4*y+z, vertex bit 5*y+z. Occupied diagonals are
// offsets {0,6} and {1,5}. A cube fires on either opposite pairing.
#include<bits/stdc++.h>
using namespace std;
constexpr int N=65536;
int da[N],db[N],diag[N],site[N];
int F(int u,int v){return (da[u]&db[v])|(db[u]&da[v]);}
int pack(int n){return (n&7)|((n&56)<<1)|((n&448)<<2);}
int A[]={pack(273),pack(84)},B[]={pack(68),pack(257)},C=pack(495),D=pack(186),E=pack(341);
vector<int> S[4];
bool allowed[4][N];
void init(){
 for(int m=0;m<N;m++){
  int s=0;for(int j=0;j<16;j++)if(m>>j&1)s^=99<<(j+j/4);
  site[m]=s;
  for(int j=0;j<16;j++){int a=s>>(j+j/4);if((a&65)==65)da[m]|=1<<j;if((a&34)==34)db[m]|=1<<j;}
  diag[m]=da[m]|db[m];
 }
 for(int m=0;m<N;m++){
  allowed[0][m]=F(m,D)==D;
  allowed[1][m]=F(m,C)==E;
  allowed[2][m]=F(m,B[0])==A[1]&&F(m,B[1])==A[0];
  allowed[3][m]=!F(m^A[1],A[1])&&!F(m^A[0],A[0]);
  for(int i=0;i<4;i++)if(allowed[i][m])S[i].push_back(m);
 }
 assert(S[0].size()==497 && S[1].size()==112 && S[2].size()==625 && S[3].size()==6400);
 for(int i=0;i<2;i++){
   assert(F(D,A[i])==D && F(A[i],B[i])==0);
   assert(F(B[i],C)==A[1-i] && F(C,D)==E);
 }
}
