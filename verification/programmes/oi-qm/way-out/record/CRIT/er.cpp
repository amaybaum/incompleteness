// q=2: improve a whole plan step by step; each step is solved exactly (assignment problem). memory R bits.
#include <bits/stdc++.h>
using namespace std; mt19937 g(11); typedef vector<float> V;
vector<int> hung(const vector<vector<double>>&a){ int n=a.size(); vector<double>u(n+1),v(n+1);vector<int>p(n+1),w(n+1); // minimise
  for(int i=1;i<=n;i++){p[0]=i;int j0=0;vector<double>mn(n+1,1e18);vector<char>us(n+1);do{us[j0]=1;int i0=p[j0],j1=0;double d=1e18;for(int j=1;j<=n;j++)if(!us[j]){double c=a[i0-1][j-1]-u[i0]-v[j];if(c<mn[j])mn[j]=c,w[j]=j0;if(mn[j]<d)d=mn[j],j1=j;}for(int j=0;j<=n;j++)if(us[j])u[p[j]]+=d,v[j]-=d;else mn[j]-=d;j0=j1;}while(p[j0]);do{int j1=w[j0];p[j0]=p[j1];j0=j1;}while(j0);}
  vector<int>r(n);for(int j=1;j<=n;j++)r[p[j]-1]=j-1;return r;}
int S; vector<int> perm(int n){vector<int>p(n);iota(p.begin(),p.end(),0);shuffle(p.begin(),p.end(),g);return p;}
vector<int> lin(int N){while(1){vector<int>c(N);for(auto&x:c)x=g()%S;vector<int>p(S);vector<char>u(S);bool ok=1;for(int s=0;s<S&&ok;s++){int y=0;for(int i=0;i<N;i++)if(s>>i&1)y^=c[i];p[s]=y;if(u[y])ok=0;u[y]=1;}if(ok)return p;}}
int main(int c,char**v){ int N=atoi(v[1]),R=atoi(v[2]),T=atoi(v[3]);string k=v[4];int st=atoi(v[5]),sw=atoi(v[6]),reps=atoi(v[7]);S=1<<N;int K=1<<R,A=2*K;g.seed(N*100+R);
 printf("ERASING %s N=%d memory %d bits, %d steps:",k.c_str(),N,R,T);
 for(int rp=0;rp<reps;rp++){ vector<vector<int>>P;vector<int>f=k=="lin"?lin(N):perm(S);for(int t=0;t<T;t++){ if(k=="key"){vector<int>p(S);for(int u=0;u<S/2;u++){int c=g()&1;p[2*u]=2*u+c;p[2*u+1]=2*u+1-c;}P.push_back(p);} else P.push_back(k=="rand"?perm(S):f);}
  double best=0; for(int q=0;q<st;q++){ vector<vector<int>>h;for(int t=0;t<T;t++)h.push_back(perm(A)); double last=-1;
   for(int s0=0;s0<sw;s0++){ vector<V>D(T+1,V(S*K));for(int s=0;s<S;s++)D[0][s*K]=(s&1)?-1:1;
    auto E=[&](int t,V&e){for(int s=0;s<S;s++)memcpy(&e[P[t][s]*K],&D[t][s*K],K*4);};  // index: rest*A + window*K + memory
    V e(S*K); for(int t=0;t<T;t++){E(t,e);for(int r=0;r<S/2;r++)for(int a=0;a<A;a++)D[t+1][r*A+h[t][a]]+=e[r*A+a];}
    vector<double>m(K);for(int s=0;s<S;s++)for(int i=0;i<K;i++)m[i]+=D[T][s*K+i]; V W(S*K),W2(S*K);for(int s=0;s<S;s++)for(int i=0;i<K;i++)W[s*K+i]=m[i]>=0?1:-1; double val=0;
    for(int t=T-1;t>=0;t--){ E(t,e);vector<vector<double>>C(A,vector<double>(A));for(int r=0;r<S/2;r++)for(int a=0;a<A;a++){float x=e[r*A+a];if(x)for(int b=0;b<A;b++)C[a][b]-=x*W[r*A+b];}
      for(int a=0;a<A;a++)h[t][a]=min_element(C[a].begin(),C[a].end())-C[a].begin();val=0;for(int a=0;a<A;a++)val-=C[a][h[t][a]]/S; for(int r=0;r<S/2;r++)for(int a=0;a<A;a++)W2[r*A+a]=W[r*A+h[t][a]]; for(int s=0;s<S;s++)memcpy(&W[s*K],&W2[P[t][s]*K],K*4);}
    if(val<last+1e-9)break;last=val;} best=max(best,last);} printf(" %.2f",best);fflush(stdout);} puts("");}
