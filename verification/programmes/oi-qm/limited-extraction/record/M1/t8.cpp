#include "rule.h"
#include <cmath>
int main(){mt19937 g(11);auto U=[&](int a,int b){return a+int(g()%unsigned(b-a+1));};
 auto gas=[&](S&s,int x0,int x1,int y0,int y1,double r){double m=r*(x1-x0+1)*(y1-y0+1);int k=poisson_distribution<int>(m)(g);for(int i=0;i<k;i++)s.push_back(mk(U(x0,x1),U(y0,y1),U(-1,1),U(-1,1)));};
 for(double r:{0.,.002,.005,.01}){int ok=0,held=0,n=r?600:5;for(int q=0;q<n;q++){S s={mk(0,0),mk(5,0)};link(s,0,1,0);gas(s,-45,50,-45,45,r);ll e=E2(s);bool same=1;for(int t=0;t<40;t++){step(s);same&=s[0].z[0]==0&&s[0].z[1]==0&&s[1].z[0]==5&&s[1].z[1]==0;}ok+=same;held+=s[0].out[0]==1;if(E2(s)!=e)printf("ENERGY\n");}
  printf("record in gas density %.3f, 40 steps: never moved %.3f (exp law %.3f), still bound %.3f, runs %d\n",r,ok/(double)n,exp(-2*8/9.*r*40),held/(double)n,n);}
 // machine A in gas, true world with event
 for(double r:{0.,.00003,.0001,.0003}){int ok=0,n=r?(r>.0002?100:200):1;for(int q=0;q<n;q++){S s={mk(0,0),mk(5,0)};link(s,0,1,0);for(int k=0;k<5;k++){s.push_back(mk(6+5*k,20));if(k)link(s,1+k,2+k,0);}
   s.push_back(mk(6,0));s.push_back(mk(6,1));s.push_back(mk(26,21));s.push_back(mk(25,20));s.push_back(mk(1,-10,0,1));s.push_back(mk(66,81,-1,-1));s.push_back(mk(-4,0,1,0));
   gas(s,-90,120,-90,115,r);for(int t=0;t<90;t++)step(s);
   ok+=s[0].z[0]==0&&s[0].z[1]==0&&s[1].z[0]==5&&s[1].z[1]==0&&s[2].z[0]==5&&s[2].z[1]==20&&s[6].z[0]==25&&s[6].z[1]==20&&s[0].y[0]==0&&s[2].y[0]==5;}
  printf("machine A (event, record, decision, copy, reset) in gas density %.5f, 90 steps: right end state %.3f of %d runs\n",r,ok/(double)n,n);}
}
