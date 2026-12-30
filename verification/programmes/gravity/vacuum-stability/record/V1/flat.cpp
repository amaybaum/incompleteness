// flat backgrounds: every q=2..12 (+ given), every c. fate of single unit errors (+-1), pair (200) equal sign, pair (110), all other pairs in a box, four and six units
#include "fate.h"
#include <string>
int main(int n,char**v){int q0=atoi(v[1]),q1=atoi(v[2]);int B=n>3?atoi(v[3]):4;for(int q=q0;q<=q1;q++)for(int c=0;c<=(q-1)/2;c++){Sim s(120,q,c);
 auto w=[&](int a){a=((a+c)%q+q)%q-c;return a;};auto nm=[&](const vector<Cell>&C){auto f=fate(s,C,300,40);char b[40];if(f.k=='P'||f.k=='M')sprintf(b,"%c%d",f.k,f.t);else sprintf(b,"%c",f.k);return string(b);};
 string r="1:"+nm({{1,0,0,0,w(1)}})+" -1:"+nm({{1,0,0,0,w(-1)}})+" (200)++:"+nm({{1,0,0,0,w(1)},{1,2,0,0,w(1)}})+" --:"+nm({{1,0,0,0,w(-1)},{1,2,0,0,w(-1)}})+" (110)++:"+nm({{1,0,0,0,w(1)},{1,1,1,0,w(1)}})+" --:"+nm({{1,0,0,0,w(-1)},{1,1,1,0,w(-1)}});
 int in=0,act=0;for(int sl=0;sl<2;sl++)for(int a=-1;a<=1;a+=2)for(int b=-1;b<=1;b+=2)for(int x=0;x<=B;x++)for(int y=0;y<=x;y++)for(int z=0;z<=y;z++){if(!x&&!sl)continue;if(sl&&!((x+y+z)&1)&&0)continue;
   bool eq=(!sl&&a==b&&((x==2&&!y&&!z)||(x==1&&y==1&&!z)));if(eq)continue;auto f=fate(s,x+y+z?vector<Cell>{{1,0,0,0,w(a)},{sl?0:1,x,y,z,w(b)}}:vector<Cell>{{1,0,0,0,w(a)},{0,0,0,0,w(b)}},200,30);if(f.k=='P'&&f.t<=4&&f.side<=max(1,x+1))in++;else act++;}
 vector<Cell>six;for(int x=-1;x<=1;x+=2)for(int y=-1;y<=1;y+=2)for(int z=-1;z<=1;z+=2)if(!(x==y&&y==z))six.push_back({1,x,y,z,w(-1)});
 fate(s,six,151,1000);long c1=s.count();fate(s,six,191,1000);long c2=s.count();
 vector<Cell>four={{0,0,-1,0,w(-1)},{0,0,-1,-2,w(1)},{0,0,0,-1,w(-1)},{1,-1,-1,0,w(1)}};fate(s,four,151,1000);long d1=s.count();
 printf("q=%d c=%d %s other pairs inert %d active %d | six: %ld -> %ld cells (ticks 151,191) four: %ld\n",q,c,r.c_str(),in,act,c1,c2,d1);fflush(stdout);}}
