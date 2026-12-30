// g++ -O3 -std=c++17 wave.cpp -o wave && ./wave > wave.csv
// q=8, round(n/3)=(n+1)/3 for whole raw sum n>=0.
// Exact 4x4 periodic cross-section, effectively infinite along z through t=T.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cassert>
using namespace std;
constexpr int T=32, W=4, N=W*W, L=2*T+3;
int site(int x,int y){return (x&3)+4*(y&3);}
int field(int a,int b,int c){
    const int C[]={1,0,-1,0};
    auto s=[](int v){return 1-2*(v&1);};
    return s(b)*((a+b)&1)*C[c]+s(c)*(((b+c)&3)==1)*C[a]+s(a)*(((c+a)&3)==3)*C[b];
}
struct Stat{
    long long n=0,x=0,y=0,dp=0,pp=0,active=0;
    void add(int* p){
        int X=p[1]-p[3], Y=p[4]-p[12], P=0;
        for(int i=0;i<N;i++)P+=p[i]*p[i];
        n++;x+=X;y+=Y;dp+=X*X+Y*Y;pp+=P;active+=P>0;
    }
    void write(){printf(",%lld,%lld,%lld,%lld,%lld,%lld",n,x,y,dp,pp,active);}
}stats[T+1][T+1][2][2];
using Plane=array<int,N>;
using Slab=array<Plane,L>;
void run(Plane F[4],int phase,int A, int axis,int tip){
    // d is raw representative difference from the exact cycle. Unreached
    // planes stay at d=0, with one untouched ghost plane on each side.
    Slab d0{},d1{}; Slab *old=&d0,*now=&d1;
    auto b=[&](int t,int z,int i){return 2+(1-((t+phase)&2))*F[z&3][i];};
    int w=0;
    for(int sign:{1,-1}){
        if(tip&&sign!=tip)continue;
        int i=axis?site(0,sign):site(sign,0);
        int u=b(0,0,i); int r=((u+sign*A)&7)-u;
        (*now)[T+1][i]=r;w|=r!=sign*A;
    }
    for(int t=0;t<=T;t++){
        for(int z=0;z<=t;z++){
            int p[N];auto &a=(*now)[T+1+z];
            for(int i=0;i<N;i++){int r=a[i]&7;p[i]=(r<4?r:r>4?r-8:0);}
            stats[t][z][w][0].add(p);stats[t][z][w][1].add(a.data());
        }
        if(t==T)break;
        for(int z=-t-1;z<=t+1;z++){
            int k=T+1+z;
            auto &a=(*now)[k],&l=(*now)[k-1],&h=(*now)[k+1],&p=(*old)[k];
            for(int i=0;i<N;i++){
                int j=i&12;
                int sum=12+a[j+((i-1)&3)]+a[j+((i+1)&3)]+a[(i+4)&15]+a[(i-4)&15]+l[i]+h[i];
                int v=b(t+1,z,i);
                p[i]=((v+(sum+1)/3-4-p[i])&7)-v;
            }
        }
        swap(old,now);
    }
}
int main(int argc,char**argv){
    // Arguments: mirror (+1, -1, or 0 for flat background), source axis (0=x,1=y), single tip (±1, 0 for both).
    int M=argc>1?atoi(argv[1]):1, axis=argc>2?atoi(argv[2]):0;
    printf("A,t,z,wrap,raw,n,x,y,dp,pp,active\n");
    int tip=argc>3?atoi(argv[3]):0;
    for(int A:{1,2,3}){
        for(auto &t:stats)for(auto &z:t)for(auto &w:z)for(auto &r:w)r=Stat{};
        array<int,3>p={0,1,2};
        do{
            int par=(p[0]>p[1])+(p[1]>p[2])+(p[0]>p[2]);
            for(int sx:{1,-1})for(int sy:{1,-1}){
                int sz=sx*sy*(1-2*(par&1));
                for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=0;z<4;z++){
                    Plane F[4];
                    for(int c=0;c<4;c++)for(int i=0;i<N;i++){
                        int r[3]={i&3,M*(i>>2),c};
                        F[c][i]=M?field((x+sx*r[p[0]])&3,(y+sy*r[p[1]])&3,(z+sz*r[p[2]])&3):0;
                    }
                    // t offsets 2 and 3 duplicate 0 and 1 by a (2,2,2) translation.
                    for(int phase:{0,1})run(F,phase,A,axis,tip);
                    if(M==0) goto done;
                }
            }
        }while(next_permutation(p.begin(),p.end()));
        done:
        for(int t=0;t<=T;t++)for(int z=0;z<=t;z++)for(int w=0;w<2;w++)for(int r=0;r<2;r++){
            auto &s=stats[t][z][w][r];if(!s.n)continue;
            printf("%d,%d,%d,%d,%d",A,t,z,w,r);s.write();puts("");
        }
    }
}
