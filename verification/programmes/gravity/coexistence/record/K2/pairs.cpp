// pairs.cpp: for a background (q, lattice a b c d e f, bits): singles, then all pairs: first error every class/tick, second at half-tick offset 0..DT within L1 distance <= D of the first or of its wrong cells
#include "core.h"
Lat L;Bg b;
int main(int ac,char**av){q=atoi(av[1]);int*pp[6]={&L.a,&L.b,&L.c,&L.d,&L.e,&L.f};for(int i=0;i<6;i++)*pp[i]=atoi(av[2+i]);string bits=av[8];int DT=atoi(av[9]),D=atoi(av[10]);int skip=ac>11?atoi(av[11]):1; int show=ac>12?atoi(av[12]):6;
 V=L.a*L.c*L.f;E.assign(B*B*B,0);bidx.assign(B*B*B,0);nb.assign(V,{});par.assign(V,0);vector<array<int,3>>rep(V);
 for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=(z*L.c+y)*L.a+x;rep[i]={x,y,z};par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=L.idx(x+NB[k][0],y+NB[k][1],z+NB[k][2]);}
 for(int x=0;x<B;x++)for(int y=0;y<B;y++)for(int z=0;z<B;z++)bidx[(x*B+y)*B+z]=L.idx(x-OFF,y-OFF,z-OFF);
 vector<u8>s(V);for(int i=0;i<V;i++)s[i]=bits[i]-'0'; if(!evolve(s,b,200)){puts("no period");return 1;}
 long n1=0,g1=0,l1=0,n2=0,g2=0,r=0;int rc;const int T=96,C=80; map<string,int> ex; vector<string> G;
 for(int t=0;t<b.P;t++)for(int i=0;i<V;i++)for(int dl=1;dl<q;dl++){ int t0=2*t+par[i];vector<int>cn;int m=run(b,{{t0,rep[i][0],rep[i][1],rep[i][2],dl}},T,C,rc,&cn);n1++; if(m<0)g1++; if(rc>20)l1++;
   for(int dt=0;dt<=DT;dt++)for(int x=-D;x<=D;x++)for(int y=-D+abs(x);y<=D-abs(x);y++)for(int z=-D+abs(x)+abs(y);z<=D-abs(x)-abs(y);z++){ if(((x+y+z+dt)&1)||(dt==0&&(x<0||(x==0&&(y<0||(y==0&&z<=0))))))continue; for(int d2=1;d2<q;d2++){ if(r++%skip)continue; cn.clear();int m=run(b,{{t0,rep[i][0],rep[i][1],rep[i][2],dl},{t0+dt,rep[i][0]+x,rep[i][1]+y,rep[i][2]+z,d2}},T,C,rc,&cn); n2++;
      bool g=m<0; if(!g){int A=*max_element(cn.begin()+30,cn.begin()+48),Bm=*max_element(cn.begin()+78,cn.end());g=Bm>A+1;} if(g){g2++; if((int)G.size()<show){char u[200];sprintf(u,"  grow: tick2 %d cell %d,%d,%d + dt %d (%d,%d,%d) last %d",t0,rep[i][0],rep[i][1],rep[i][2],dt,x,y,z,cn.back());G.push_back(u);}}}}}
 printf("P %d singles %ld grow %ld travel %ld | pairs %ld grow %ld (%.2f%%)\n",b.P,n1,g1,l1,n2,g2,100.*g2/n2);for(auto&g:G)puts(g.c_str());}
