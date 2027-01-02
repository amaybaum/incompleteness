// exact optimum over ALL one-to-one plans, memory 1 bit, T steps; secret p in window at start
#include <bits/stdc++.h>
using namespace std; int N,S,T; vector<vector<int>> pi; mt19937 g; float best; long cnt;
vector<array<int,4>> G;
static void rec(int t,const float*D){ // D[s*2+m]
  static vector<vector<float>> B1(12,vector<float>(1<<14)),B2(12,vector<float>(1<<14));
  float*E=B1[t].data(); for(int s=0;s<S;s++){E[pi[t][s]*2]=D[s*2];E[pi[t][s]*2+1]=D[s*2+1];}
  if(t==T-1){ float q[4]={0,0,0,0}; for(int r=0;r<S/2;r++)for(int a=0;a<4;a++)q[a]+=E[r*4+a]; cnt++;
    for(int k=1;k<4;k++){int o[2],c=0;for(int j=1;j<4;j++)if(j!=k)o[c++]=j; best=max(best,(fabsf(q[0]+q[k])+fabsf(q[o[0]]+q[o[1]]))/S);} return;}
  float*F=B2[t].data(); for(auto&h:G){ for(int r=0;r<S/2;r++)for(int a=0;a<4;a++)F[r*4+h[a]]=E[r*4+a]; rec(t+1,F);} }
vector<int> lin(){ while(1){ vector<int>c(N);for(auto&x:c)x=g()%S; vector<int>p(S);vector<char>u(S);bool ok=1;for(int s=0;s<S&&ok;s++){int y=0;for(int i=0;i<N;i++)if(s>>i&1)y^=c[i];p[s]=y;if(u[y])ok=0;u[y]=1;} if(ok)return p;} }
int main(int c,char**v){ N=atoi(v[1]);S=1<<N;int T1=atoi(v[2]);string k=v[3];int reps=atoi(v[4]);g.seed(5+N);
  array<int,4>a={0,1,2,3};do{ // index = window + 2*? here a = (s&1)*2+m ; modulo flip of memory
    if(a[0]%2==0)G.push_back(a);}while(next_permutation(a.begin(),a.end()));
  printf("%s N=%d plans/step %zu:",k.c_str(),N,G.size());
  for(int r=0;r<reps;r++){ pi.clear();vector<int>f=k=="lin"?lin():vector<int>(S);if(k!="lin"){iota(f.begin(),f.end(),0);shuffle(f.begin(),f.end(),g);}
    for(int t=0;t<T1;t++){ if(k=="key"){vector<int>p(S);for(int u=0;u<S/2;u++){int c=g()&1;p[2*u]=2*u+c;p[2*u+1]=2*u+1-c;}pi.push_back(p);}else if(k=="rand"){vector<int>p(S);iota(p.begin(),p.end(),0);shuffle(p.begin(),p.end(),g);pi.push_back(p);}else pi.push_back(f);}
    vector<float>D(2*S,0);for(int s=0;s<S;s++)D[2*s]=(s&1)?-1:1; printf(" [");for(T=max(1,T1-3);T<=T1;T++){best=0;rec(0,D.data());printf("%s%.2f",T>max(1,T1-3)?" ":"",best);}printf("]");fflush(stdout);} puts("");}
