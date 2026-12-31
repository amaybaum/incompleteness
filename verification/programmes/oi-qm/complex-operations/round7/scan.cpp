#include <vector>
// C++17. Source lines travel exactly. Each word stores the y coordinates.
#include <iostream>
#include <cstdint>
#include <cstdlib>
using U=uint64_t;
constexpr int B=12;
struct row {U u,m,l;};
struct field {row a[66];};
U bit(int y){return y>=-B && y<64-B ? (U(1)<<(y+B)):0;}
U f(U a,U b,U c,U d,U e,U g){
 U h=(a&b)|(c&(a^b)),i=(d&e)|(g&(d^e)),s=a^b^c,r=d^e^g;
 return (h|i|(s&r)) & ~(h&i&(s|r));
}
struct prog{
 U a[80][66]={},b[80][66]={};
 // Nonzero sign selects a source. Zero means omit that line.
 prog(int first,int second,int mask=3,bool idle=false){
    for(int t=0;t<80;t++)for(int j=1;j<=64;j++){
        int k=t-(j-B-1);
        U q=((mask&1)?bit(k-34):0)|((mask&2)?bit(k-48):0);
        a[t][j]=q|bit(k-8)|bit(k-62);
        b[t][j]=idle?a[t][j]:q;
        for(int v:{first,second}){
            if(v>0)a[t][j]|=bit(k-v);
            if(v<0)b[t][j]|=bit(k+v);
        }
    }
 }
};
struct trial{
 field s[2]={};
 trial(int code,int xmin,int width){
   for(int x=xmin;x<xmin+width;x++)for(int y=1;y<=6/width;y++)
     for(int z=0;z<3;z++,code>>=1)if(code&1){
        row &r=s[(x+y+z+1)&1].a[x+B+1];
        if(z==0)r.u|=bit(y);
        if(z==1)r.m|=bit(y);
        if(z==2)r.l|=bit(y);
     }
 }
 void advance(const prog &g,int t){
    auto p=s[(t+1)&1].a;
    const auto q=s[t&1].a;
    U occupied=0;
    for(int j=1;j<=64;j++){
        const auto &a=q[j-1],&b=q[j],&c=q[j+1];
        p[j].u^=f(a.u,c.u,b.u<<1,b.u>>1,b.m,g.a[t][j]);
        p[j].m^=f(a.m,c.m,b.m<<1,b.m>>1,b.u,b.l);
        p[j].l^=f(a.l,c.l,b.l<<1,b.l>>1,b.m,g.b[t][j]);
        occupied|=p[j].u|p[j].m|p[j].l;
    }
    // Outside the box cannot fire across a blank edge. After 40, the
    // positive boundaries are too far away to affect any checked output.
    auto used = [](row r){return r.u|r.m|r.l;};
    if(used(p[1]) || (occupied&1))std::abort();
    if(t<40 && (used(p[64]) || (occupied>>63)))std::abort();
 }
 row at(int t,int x=0){return s[t&1].a[x+B+1];}
};
// Only 11 is a pass. A zero probe is absent on this parity.
int score(trial tr,const prog &g,int want,int mask=3){
 for(int t=0;t<=71;t++){
    auto r=tr.at(t);
    int first=want && (mask&1), second=want && (mask&2);
    if(t==9 && (r.u&bit(0)))return 0;
    if(t==17 && (tr.at(t,8).u&bit(0)))return 1;
    if(t==28 && bool(r.m&bit(0))!=want)return 2;
    if(t==35 && (bool(r.u&bit(0))!=first || bool(r.l&bit(0))!=first))return 3;
    if(t==40 && bool(r.m&bit(0))!=want)return 4;
    if(t==43 && (bool(tr.at(t,8).u&bit(0))!=first || bool(tr.at(t,8).l&bit(0))!=first))return 5;
    if(t==49 && (bool(r.u&bit(0))!=second || bool(r.l&bit(0))!=second))return 6;
    if(t==54 && bool(r.m&bit(0))!=want)return 7;
    if(t==57 && (bool(tr.at(t,8).u&bit(0))!=second || bool(tr.at(t,8).l&bit(0))!=second))return 8;
    if(t==63 && bool(r.u&bit(0))!=want)return 9;
    if(t==71 && bool(tr.at(t,8).u&bit(0))!=want)return 10;
    tr.advance(g,t);
 }
 return 11;
}
int main(){
 for(int m=0;m<64;m++){
    int n=0;
    for(int i=0;i<6;i++)n+=(m>>i)&1;
    if(f(m&1,m>>1&1,m>>2&1,m>>3&1,m>>4&1,m>>5&1)!=U(n>=2 && n<=4))std::abort();
 }
 const prog reads(0,0,3,true);
 std::vector<prog> inputs;
 std::vector<int> list={0};
 for(int t=12;t<=28;t+=2)list.push_back(-t);
 for(int t=12;t<=28;t+=2)list.push_back(t);
 for(int u:list)for(int v:list){
    if(v<u || (u*v>0 && std::abs(v-u)<4))continue;
    for(int mask=0;mask<4;mask++)inputs.emplace_back(u,v,mask);
 }
 if(inputs.size()!=156*4)std::abort();
 std::cout<<"width xmin seeds idle lower-one lower-zero lower-both either-one either-zero either-both all-queries"<<std::endl;
 int total[9]={};
 for(int width:{1,2,3,6})for(int b=-3;b<=0;b++){
    int counts[9]={};
    for(int v=0;v<(1<<18);v++){
       trial tr(v,b,width);
       counts[0]++;
       if(score(tr,reads,0)!=11)continue;
       counts[1]++;
       int lower=0,ok=0,all=0,k=0;
       for(int u:list)for(int w:list){
           if(w<u || (u*w>0 && std::abs(w-u)<4))continue;
           for(int val:{0,1}){
               bool two=w<0 && u<0;
               if((all>>val&1) && (!two || (lower>>val&1)))continue;
               if(score(tr,inputs[k+3],val)!=11)continue;
               if(two)lower|=1<<val;
               ok|=1<<val;
               if(all>>val&1)continue;
               int mask=0;
               while(mask<3 && score(tr,inputs[k+mask],val,mask)==11)mask++;
               if(mask==3)all|=1<<val;
           }
           k+=4;
       }
       counts[2]+=(lower>>1);counts[3]+=(lower&1);counts[4]+=lower==3;
       counts[5]+=(ok>>1);counts[6]+=(ok&1);counts[7]+=ok==3;counts[8]+=all==3;
       if(all==3)std::cout<<"candidate "<<v<<std::endl;
    }
    std::cout<<width<<" "<<b;
    for(int j=0;j<9;j++){total[j]+=counts[j];std::cout<<" "<<counts[j];}
    std::cout<<std::endl;
 }
 std::cout<<"all placements";
 for(int c:total)std::cout<<" "<<c;
 std::cout<<std::endl;
}
