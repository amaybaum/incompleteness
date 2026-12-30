// all k-subsets of one sublattice in a WxWxW window x two slices; deviation rule; sparse-ish dense evolution, small tube
#include <bits/stdc++.h>
using namespace std; const int X=8,Y=8; int T,Z; typedef vector<unsigned char>V;
int main(int ac,char**av){int W=atoi(av[1]),H=atoi(av[2]),K=atoi(av[3]);T=atoi(av[4]);int skip=ac>5?atoi(av[5]):1;Z=2*T+2*H+8;int m=T+4;
 vector<array<int,4>>c;for(int s=0;s<2;s++)for(int x=0;x<W;x++)for(int y=0;y<W;y++)for(int z=0;z<H;z++)if((x+y+z+s)%2==0)c.push_back({x,y,z,s});
 int n=c.size();vector<int>ix(K);iota(ix.begin(),ix.end(),0);long tot=0,cn=0;map<string,long>st;map<string,string>ex;V p,q,r;
 while(1){ if(cn++%skip==0){tot++; p.assign(X*Y*Z,0);q=p;for(int i:ix){auto&a=c[i];(a[3]?q:p)[((a[0]+2)*Y+a[1]+2)*Z+m+a[2]]^=1;}
   int last=0;vector<int>cnt;for(int t=1;t<=T;t++){r=p;int s=0,w=0;for(int x=1;x<=W+2;x++)for(int y=1;y<=W+2;y++)for(int z=m-t-1;z<=m+H+t+1;z++){int i=(x*Y+y)*Z+z;int a=q[i-1]+q[i+1],k=q[i-Z]+q[i+Z]+q[i-Y*Z]+q[i+Y*Z];if(a>k||k>=a+3)r[i]^=1;if(r[i]){s++;if(z>=m-4&&z<m+H+4)w=1;}}p.swap(q);q.swap(r);cnt.push_back(s);if(w)last=t;}
   int A=*max_element(cnt.begin()+T/4,cnt.begin()+T/2),B=*max_element(cnt.begin()+3*T/4,cnt.end());string g=last<T-8?"leaves":(B>A?"grows":"stays bounded");st[g]++;if(st[g]<4){char b[99];string e;for(int i:ix){sprintf(b,"(%d,%d,%d;%d)",c[i][0],c[i][1],c[i][2],c[i][3]);e+=b;}sprintf(b," %d->%d; ",A,B);ex[g]+=e+b;}}
  int i=K-1;while(i>=0&&ix[i]==n-K+i)i--;if(i<0)break;ix[i]++;for(int j=i+1;j<K;j++)ix[j]=ix[j-1]+1;}
 printf("cells %d, %d-subsets run %ld\n",n,K,tot);for(auto&k:st)printf("  %-14s %ld  %s\n",k.first.c_str(),k.second,ex[k.first].c_str());}
