// deviation rule on background "striped": d' = d_old ^ (n>k || k>=n+3), n = z-neighbours, k = side neighbours. sizes X Y Z ; prints stats
#include <bits/stdc++.h>
using namespace std; typedef vector<unsigned char> V;
int X=10,Y=10,Z;
inline int id(int x,int y,int z){return (x*Y+y)*Z+z;}
void step(V&p,V&c,int lo,int hi){ static V n; n=p; for(int x=1;x<X-1;x++)for(int y=1;y<Y-1;y++)for(int z=lo;z<=hi;z++){int i=id(x,y,z);int a=c[i-1]+c[i+1],k=c[i-Z]+c[i+Z]+c[i-Y*Z]+c[i+Y*Z]; n[i]=p[i]^(a>k||k>=a+3);} p.swap(c);c.swap(n);}
int main(int ac,char**av){ // mode pairs R T | rand B M T N seed
  string m=av[1]; int T=atoi(av[3]); 
  map<string,int> cls; map<string,string> ex;
  auto run=[&](vector<array<int,4>>&e,string nm){ Z=2*T+40;int m0=Z/2; static V p,c; p.assign(X*Y*Z,0);c=p; for(auto&a:e)(a[3]?c:p)[id(a[0],a[1],m0+a[2])]^=1;
    vector<int> cnt; int last=0; 
    for(int t=1;t<=T;t++){ step(p,c,max(1,m0-t-12),min(Z-2,m0+t+12)); int s=0,w=0; for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=max(0,m0-t-13);z<=min(Z-1,m0+t+13);z++)if(c[id(x,y,z)]){s++; if(abs(z-m0)<=12)w=1;} cnt.push_back(s); if(w)last=t; }
    auto mx=[&](int a,int b){return *max_element(cnt.begin()+a,cnt.begin()+b);};
    int A=mx(T/4,T/2),B=mx(T/2,3*T/4),C=mx(3*T/4,T);
    string r= last<T-6?"leaves": (C<=A? "bounded, stays": (C>B&&B>A?"grows":"unclear")); cls[r]++; if(!ex.count(r)||r=="grows"&&cls[r]<4){char b[200];sprintf(b,"%s %d/%d/%d",nm.c_str(),A,B,C);ex[r]+=b;ex[r]+="; ";}
  };
  if(m=="pairs"){int R=atoi(av[2]); for(int s=0;s<2;s++)for(int dx=-R;dx<=R;dx++)for(int dy=-R;dy<=R;dy++)for(int dz=-R;dz<=R;dz++){ if(!s&&!dx&&!dy&&!dz)continue; vector<array<int,4>> e={{5,5,0,0},{5+dx,5+dy,dz,s}}; char b[99];sprintf(b,"(%d,%d,%d;%d)",dx,dy,dz,s);run(e,b);}}
  else {int B=atoi(av[2]),N=atoi(av[4]);mt19937 g(atoi(av[5])); double q=atof(av[6]); for(int i=0;i<N;i++){vector<array<int,4>> e;for(int s=0;s<2;s++)for(int x=0;x<B;x++)for(int y=0;y<B;y++)for(int z=0;z<B;z++)if(g()/4294967296.0<q)e.push_back({3+x,3+y,z,s});run(e,"r"+to_string(i));}}
  for(auto&k:cls)printf("%-16s %d   e.g. %s\n",k.first.c_str(),k.second,ex[k.first].c_str());
}
