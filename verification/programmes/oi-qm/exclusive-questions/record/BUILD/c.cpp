// One world only (latest digit of every site), all definite starts. Is there a conflict of instruments?
// update: sites of one colour in turn, d = F(sum of neighbours) - d. rule R: floor((sum+1)/3), rule A: sum
#include <cstdio>
#include <vector>
#include <set>
#include <cstdlib>
#include <cstring>
using namespace std; typedef vector<vector<int>> G;
G cube(int m){G g(8);for(int i=0;i<8;i++)for(int b=1;b<8;b*=2)for(int k=0;k<m;k++)g[i].push_back(i^b);return g;}
G ring(int L){G g(L);for(int i=0;i<L;i++){g[i].push_back((i+1)%L);g[i].push_back((i+L-1)%L);}return g;}
G kmm(int m,int w){G g(2*m);for(int i=0;i<2*m;i++)for(int j=0;j<2*m;j++)if((i^j)&1)for(int k=0;k<w;k++)g[i].push_back(j);return g;}
int main(){int TM=300;
 struct S{const char*n;G g;vector<int>col;};vector<S> L;
 vector<int> cc(8);for(int i=0;i<8;i++)cc[i]=__builtin_popcount(i)&1; vector<int> al(12);for(int i=0;i<12;i++)al[i]=i&1;
 L.push_back({"periodic cubic 2x2x2",cube(2),cc});L.push_back({"cube graph",cube(1),cc});
 L.push_back({"ring4",ring(4),al});L.push_back({"ring6",ring(6),al});L.push_back({"K33",kmm(3,1),al});L.push_back({"K33 double (6 nbrs)",kmm(3,2),al});
 for(auto&s:L){int N=s.g.size();for(int q=2;q<=4;q++){ if(N==8&&q>3)continue;
  for(char rule:{'R','A'}){ 
  // record pairs: site 0 with every other site
  for(int j=1;j<N;j++){ long M=1;for(int k=0;k<N-2;k++)M*=q;
   long nx=0,np=0,nseq=0,nj=0,capd=0;
   #pragma omp parallel for
   for(long st=0;st<M;st++){int base[12];long z=st;for(int k=0;k<N;k++)if(k!=0&&k!=j){base[k]=z%q;z/=q;}
    int R=q*q;vector<vector<int>> d(R,vector<int>(N)),d0;for(int r=0;r<R;r++){for(int k=0;k<N;k++)d[r][k]=base[k];d[r][0]=r/q;d[r][j]=r%q;}d0=d;
    bool fx=0,fp=0,fj=0;int t;for(t=1;t<=TM;t++){for(auto&v:d){int c=t&1;for(int n=0;n<N;n++)if(s.col[n]==c){int S=0;for(int m:s.g[n])S+=v[m];int f=rule=='R'?(S+1)/3:S;v[n]=((f-v[n])%q+q)%q;}}
      for(int A=0;A<(1<<(N-1));A++){ int B=((1<<N)-1)&~A; bool ok[2][2];
        for(int w=0;w<2;w++){int Q=w?B:A;bool a=1,b=1;for(int r=0;r<R&&(a||b);r++)for(int u=0;u<r;u++){bool same=1;for(int n=0;n<N;n++)if(Q>>n&1&&d[r][n]!=d[u][n]){same=0;break;}
            if(same){if(r/q!=u/q)a=0;if(r%q!=u%q)b=0;}}ok[w][0]=a;ok[w][1]=b;}
        bool X=ok[0][0]&&ok[1][0],P=ok[0][1]&&ok[1][1];fx|=X;fp|=P;fj|=X&&P;}
      if(fj)break; if(!(t&1)&&d==d0)break;}
    if(t>TM)capd++; nx+=fx;np+=fp;nseq+=fx&&fp;nj+=fj;}
   bool conf=nx&&np&&!nseq, tim=nx&&np&&nseq&&!nj;
   printf("%s q%d %c rec(0,%d): starts %ld xfact %ld pfact %ld both(any time) %ld joint %ld uncut %ld %s\n",s.n,q,rule,j,M,nx,np,nseq,nj,capd,conf?"<<< CONFLICT OF STARTS":tim?"<< only at different times":"");
   fflush(stdout);}
  }}}
}
