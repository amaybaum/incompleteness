// q=2, quiet: smallest boxes in which the complete state (p,c) of one cell S is cloned exactly into other cells at tick T
// lanes: bit0..3 = inputs (p,c)=00,01,10,11 -> P mask 0b1100, C mask 0b1010
#include <bits/stdc++.h>
using namespace std; typedef unsigned char u8; int A,B,C,n; int id(int x,int y,int z){return (x<0||y<0||z<0||x>=A||y>=B||z>=C)?-1:x+A*(y+B*z);}
int main(int c,char**v){A=atoi(v[1]);B=atoi(v[2]);C=atoi(v[3]);int TM=atoi(v[4]);n=A*B*C; vector<vector<int>> nb(n);
 for(int z=0;z<C;z++)for(int y=0;y<B;y++)for(int x=0;x<A;x++){int w[6]={id(x+1,y,z),id(x-1,y,z),id(x,y+1,z),id(x,y-1,z),id(x,y,z+1),id(x,y,z-1)};for(int k:w)if(k>=0)nb[id(x,y,z)].push_back(k);}
 const u8 PM=12,CM=10; struct R{int pop=99,T=99,S=-1;unsigned long e=0;int c1=0,c2=0;long cnt=0;}; R best[4]; const char*nm[4]={"one clone + S same tick preserved","two clones, S anything","two clones + S preserved same tick","two clones, and whole world back later"};
 for(int S=0;S<n;S++) for(unsigned long e=0;e<(1ul<<(2*(n-1)));e++){ u8 o[32],w[32],x[32]; int j=0; for(int i=0;i<n;i++){ if(i==S){o[i]=PM;w[i]=CM;} else {o[i]=(e>>j&1)?15:0; w[i]=(e>>(j+n-1)&1)?15:0; j++;} }
  int pop=__builtin_popcountl(e);
  for(int t=1;t<=TM;t++){ for(int i=0;i<n;i++){u8 a=0,b=0,d=0; for(int k:nb[i]){u8 q=w[k];u8 r=a&q;a^=q;u8 s=b&r;b^=r;d|=s;} // count bits a,b,d (d=1:>=4)
     u8 tg=(b&~d)|(d&~b&~a&15)|0; tg&=15; x[i]=o[i]^tg;} memcpy(o,w,n);memcpy(w,x,n);
   int cl=0,c1=-1,c2=-1; bool sp=false; for(int i=0;i<n;i++) if(o[i]==PM&&w[i]==CM){ if(i==S) sp=true; else {if(!cl)c1=i; else c2=i; cl++;} }
   auto put=[&](int k){R&b=best[k]; b.cnt++; if(pop<b.pop||(pop==b.pop&&t<b.T)){b.pop=pop;b.T=t;b.S=S;b.e=e;b.c1=c1;b.c2=c2;}};
   if(cl>=1&&sp) put(0); if(cl>=2) put(1); if(cl>=2&&sp) put(2); } }
 printf("box %dx%dx%d T<=%d\n",A,B,C,TM); for(int k=0;k<3;k++){auto&b=best[k]; printf("  %s: ",nm[k]); if(b.S<0){puts("none");continue;} printf("%ld (S,apparatus,T) ; smallest %d ones T=%d S=%d clones %d %d older=",b.cnt,b.pop,b.T,b.S,b.c1,b.c2); int j=0; string o,w; for(int i=0;i<n;i++){ if(i==b.S){o+='p';w+='c';} else {o+=char('0'+(b.e>>j&1)); w+=char('0'+(b.e>>(j+n-1)&1)); j++;}} printf("%s newer=%s\n",o.c_str(),w.c_str()); } }
