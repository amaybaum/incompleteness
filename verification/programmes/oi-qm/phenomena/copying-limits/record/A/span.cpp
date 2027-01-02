// orbits of the wave-driven box restricted to states whose 2-neighbour closure is the whole box ("spanning")
#include <bits/stdc++.h>
using namespace std; typedef unsigned U; int A,B,C,n; int id(int x,int y,int z){return (x<0||y<0||z<0||x>=A||y>=B||z>=C)?-1:x+A*(y+B*z);}
int main(int c,char**v){A=atoi(v[1]);B=atoi(v[2]);C=atoi(v[3]);n=A*B*C;U N=1u<<n; vector<U> up(n),lo(n);vector<int> nu(n),nl(n),lev(n),ord(n);
 for(int z=0;z<C;z++)for(int y=0;y<B;y++)for(int x=0;x<A;x++){int i=id(x,y,z);lev[i]=x+y+z;ord[i]=i;int u[3]={id(x+1,y,z),id(x,y+1,z),id(x,y,z+1)},l[3]={id(x-1,y,z),id(x,y-1,z),id(x,y,z-1)};for(int k:u)if(k<0)nu[i]++;else up[i]|=1u<<k;for(int k:l)if(k<0)nl[i]++;else lo[i]|=1u<<k;}
 stable_sort(ord.begin(),ord.end(),[&](int i,int j){return lev[i]>lev[j];});
 auto f=[&](U o,int a,int b){U w=o;for(int i:ord){int k=__builtin_popcount(w&up[i])+nu[i]*b+__builtin_popcount(o&lo[i])+nl[i]*a;if(k>=2&&k<=4)w^=1u<<i;}return w;};
 auto sp=[&](U s){bool ch=true;while(ch){ch=false;for(int i=0;i<n;i++)if(!(s>>i&1)&&__builtin_popcount(s&(up[i]|lo[i]))>=2){s|=1u<<i;ch=true;}}return s==N-1;};
 vector<char> seen(N);long tot=0,leak=0;vector<long> z;for(U r=0;r<N;r++)if(!seen[r]&&sp(r)){vector<U> st{r};seen[r]=1;long m=0;while(!st.empty()){U s=st.back();st.pop_back();m++;if(!sp(s))leak++;U h[3]={f(s,0,0),f(f(s,0,1),1,0),f(f(f(s,0,1),1,1),1,0)};for(U x:h)if(!seen[x]){seen[x]=1;st.push_back(x);}}tot+=m;z.push_back(m);}
 sort(z.rbegin(),z.rend());printf("%dx%dx%d spanning %ld of %u, orbits %zu:",A,B,C,tot,N,z.size());for(size_t i=0;i<min<size_t>(z.size(),8);i++)printf(" %ld",z[i]);printf("  leak %ld\n",leak);}
