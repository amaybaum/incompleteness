// pool.cpp: reads candidates "a b c d e f bits"; counts growing pairs; early reject. usage: q DT D cap
#include "core.h"
Lat L;Bg b;
bool grows(vector<array<int,5>> e){int rc;vector<int>cn;int m=run(b,e,96,90,rc,&cn);if(m<0)return true;int A=*max_element(cn.begin()+30,cn.begin()+48),Bm=*max_element(cn.begin()+78,cn.end());return Bm>A+4;}
int main(int ac,char**av){q=atoi(av[1]);int DT=atoi(av[2]),D=atoi(av[3]),cap=atoi(av[4]);E.assign(B*B*B,0);bidx.assign(B*B*B,0);string line;mt19937 rng(5);
 while(getline(cin,line)){istringstream is(line);string bits;is>>L.a>>L.b>>L.c>>L.d>>L.e>>L.f>>bits;V=L.a*L.c*L.f;nb.assign(V,{});par.assign(V,0);vector<array<int,3>>rep(V);
 for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=(z*L.c+y)*L.a+x;rep[i]={x,y,z};par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=L.idx(x+NB[k][0],y+NB[k][1],z+NB[k][2]);}
 for(int x=0;x<B;x++)for(int y=0;y<B;y++)for(int z=0;z<B;z++)bidx[(x*B+y)*B+z]=L.idx(x-OFF,y-OFF,z-OFF);
 vector<u8>s(V);for(int i=0;i<V;i++)s[i]=bits[i]-'0'; if(!evolve(s,b,200))continue;
 int g1=0,tr=0;int PP=(q==2&&b.P==2)?1:b.P; for(int t=0;t<PP;t++)for(int i=0;i<V;i++)for(int d=1;d<q;d++){int rc;if(run(b,{{2*t+par[i],rep[i][0],rep[i][1],rep[i][2],d}},60,60,rc)<0)g1++;if(rc>20)tr++;}
 if(!tr){continue;}
 vector<array<int,8>> P;for(int t=0;t<PP;t++)for(int i=0;i<V;i++)for(int d1=1;d1<q;d1++)for(int dt=0;dt<=DT;dt++)for(int x=-D;x<=D;x++)for(int y=-D+abs(x);y<=D-abs(x);y++)for(int z=-D+abs(x)+abs(y);z<=D-abs(x)-abs(y);z++){if(((x+y+z+dt)&1)||(dt==0&&(x<0||(x==0&&(y<0||(y==0&&z<=0))))))continue;for(int d2=1;d2<q;d2++)P.push_back({t,i,d1,dt,x,y,z,d2});}
 shuffle(P.begin(),P.end(),rng);long g=0,n=0;string ex;for(auto&p:P){n++;auto&r=rep[p[1]];int t0=2*p[0]+par[p[1]];if(grows({{t0,r[0],r[1],r[2],p[2]},{t0+p[3],r[0]+p[4],r[1]+p[5],r[2]+p[6],p[7]}})){g++;if(g<=2){char u[99];sprintf(u,"[%d;%d,%d,%d +%d %d,%d,%d]",t0,r[0],r[1],r[2],p[3],p[4],p[5],p[6]);ex+=u;}} if(g>=cap)break;}
 printf("%s%.4f%% (%ld of %ld%s) s1grow %d travel %.3f | %s | %s\n",g?"":"ZERO ",100.*g/n,g,n,g>=cap?" stopped":"",g1,tr/(double)(PP*V*(q-1)),line.c_str(),ex.c_str());fflush(stdout);}
}
