#include <bits/stdc++.h>
using namespace std;int q,nd;int A[60][60];long nodes,full,other;vector<int> S;int need;
// point = (r,k), contents r,k < q*q. max outcomes over adaptive askings, one digit each
int outcomes(const vector<int>&s){int Q=q*q,b=0;for(int side=0;side<2;side++)for(int f=0;f<nd;f++){int tot=0;for(int v=0;v<q;v++){int mx=0;for(int g=0;g<nd;g++){int m=0;for(int p:s){int a=p/Q,c=p%Q;if(side)swap(a,c);if(A[f][a]==v)m|=1<<A[g][c];}mx=max(mx,__builtin_popcount(m));}tot+=mx;}b=max(b,tot);}return b;}
void rec(int from){nodes++;if((int)S.size()==need){full++;int Q=q*q;bool r=1,k=1;for(int p:S){r&=p/Q==S[0]/Q;k&=p%Q==S[0]%Q;}if(!r&&!k){if(!other++){printf("   example (R',K'):");for(int p:S)printf(" (%d%d,%d%d)",p/Q/q,p/Q%q,p%Q/q,p%Q%q);puts("");}}return;}
 for(int p=from;p<q*q*q*q;p++){S.push_back(p);if(outcomes(S)<=q)rec(p+1);S.pop_back();}}
int main(){for(q=2;q<=3;q++)for(int d=0;d<2;d++){nd=d?2:q+1;for(int c=0;c<q*q;c++){int x=c/q,p=c%q;A[0][c]=x;A[1][c]=p;for(int l=1;l<q;l++)A[1+l][c]=(x+l*p)%q;}
  nodes=full=other=0;need=q*q;S={0};rec(1);printf("q=%d, %d directions of asking: sets of %d outputs containing (0,0) with at most %d outcomes: %ld, of them with NEITHER output constant: %ld (nodes %ld)\n",q,nd,need,q,full,other,nodes);fflush(stdout);}}
