// Independent adversarial harness. C++17. All times, site coordinates and
// loads refer to actual drives, except in the explicit substitution checks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
#include <string>
using namespace std;
using Row = uint8_t[4][4];
struct Layer { Row d; };
struct Site {
    int i,j,w;
    Site operator+(const Site &z) const {return {(i+z.i+4)%4,(j+z.j+4)%4,w+z.w};}
};
const Site O{0,0,0}, step[6]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
Site axial(int w){return {0,0,w};}
struct Word {
    int x,y,q;
    int s()const{return 1-2*q;}
    int a()const{return q?y:x;}
    int b()const{return q?x:y;}
    int h()const{return 2*a()+b();}
};
Word word(int k){return {k/4,k/2%2,k%2};}
int table(const char *s,int n){return s[n]-'0';}
struct Event {Site p; int shift;};
struct World {
    int start,stop,R,W;
    vector<Layer> field;
    vector<vector<Event>> drive;
    World(int t0,int t1,int radius=64):start(t0),stop(t1),R(radius),W(2*R+1),
         field(W*(stop-start+1)),drive(stop-start+1){}
    Layer *row(int t){assert(t>=start&&t<=stop);return field.data()+W*(t-start)+R;}
    int at(int t,Site p=O){assert(abs(p.w)<=R&&0<=p.i&&p.i<4&&0<=p.j&&p.j<4);return row(t)[p.w].d[p.i][p.j];}
    void add(int t,Site p,int h){
        assert(t>=start&&t<=stop&&abs(p.w)<R);
        drive[t-start].push_back({p,h});
    }
    void stripe(int t,int w,int h,int P=0){
        for(int j=0;j<4;j++)add(t,{(P+4-j)%4,j,w},j%2?-h:h);
    }
    void shot(int T,Word u,int w=0,int P=0,bool steer=true){
        for(int b:{-1,1}){
            int m=w+3*b;
            stripe(T-3,m,1-(b<0?u.x:u.y),P);
            for(int a:{-1,1}){
                stripe(T-4,m+a,1,P);
                if(steer)stripe(T,m+a,-a*u.s(),P);
            }
        }
    }
    void aux(int T,int radius,int left,int right,int b=0){
        shot(T,{left,b,0},-radius,2);
        shot(T,{b,right,1},radius,2);
    }
    void pair(int w,int h=1){for(int v:{w,-w})add(start,{2,0,v},h);}
    void run(){
        for(int t=start;t<=stop;t++){
            auto *dst=row(t);
            if(t<start+2){
                for(int w=-R;w<=R;w++)for(auto &r:dst[w].d)for(auto &d:r)d=3;
            }else{
                auto *now=row(t-1),*old=row(t-2);
                for(int v:{-R,R})for(auto &r:dst[v].d)for(auto &d:r)d=3;
                for(int w=1-R;w<R;w++){
                    auto &cross=now[w].d;
                    for(int i=0;i<4;i++)for(int j=0;j<4;j++){
                        unsigned tot=1+cross[(i+1)%4][j]+cross[(i+3)%4][j]+cross[i][(j+1)%4]
                            +cross[i][(j+3)%4]+now[w-1].d[i][j]+now[w+1].d[i][j];
                        dst[w].d[i][j]=(tot/3+8-old[w].d[i][j])%8;
                    }
                }
            }
            for(auto e:drive[t-start]){
                auto &d=dst[e.p.w].d[e.p.i][e.p.j];
                d=(d+e.shift+8)%8;
            }
            // Both outermost planes including their inner neighbours are
            // blank at every slice. Extending by 3 is exact on the open axis.
            for(int v:{1-R,R-1})for(auto &r:dst[v].d)for(auto d:r)assert(d==3);
        }
    }
    // One undriven transition at neighbour p+step[d], replacing only p.
    int sub(int t,Site p,int d,int value){
        assert(drive[t+1-start].empty());
        Site z=p+step[d];
        int n=1+value-at(t,p);
        for(Site a:step)n+=at(t,z+a);
        int result=(n/3+8-at(t-1,z))%8;
        if(at(t,p)==value)assert(result==at(t+1,z));
        return result;
    }
    int peak(int lo,int hi,bool omitAux=false){
        int top=-999;
        for(int t=lo;t<=hi;t++)for(int w=-R;w<=R;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
            if((!omitAux||(i+j)%4!=2)&&at(t,{i,j,w})!=3)top=max(top,3*abs(w)-t);
        return top;
    }
};
void plain(World &g,int T,Word u){
    assert(g.at(T+4)==4-u.a());
    assert(g.at(T+4,axial(6*u.s()))==4-u.b());
    assert(g.at(T+22,axial(6*u.s()))==4-u.a());
}
void excluded(){
    int total=0,passed=0,reused=0;
    map<int,int> byShift;
    for(int w=-16;w<=16;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int h=-3;h<=4;h++){
        if(!h)continue;
        ++total;
        int t=-6+((i+j+w+16)%2);
        int trace[2][44]={};
        bool ok=true;
        for(int k=0;k<8;k++){
            Word u=word(k);
            World x(-6,43,52);
            x.add(t,{i,j,w},h);
            x.shot(0,u);
            x.run();
            ok&=x.at(4)==4-u.a();
            for(int a=0;a<44;a++)trace[u.q][a]|=1<<x.at(a);
        }
        string times[2];
        for(int q:{0,1}){
            for(int a=0;a<44;a++)if(__builtin_popcount(trace[q][a])==4)times[q]+=to_string(a)+",";
            ok&=!times[q].empty();
        }
        if(!ok)continue;
        byShift[h]++;
        ++passed;
        int witnessed=-1, right=0;
        for(int k=0;k<8;k++)for(int l=0;l<8;l++){
            World x(-6,52,64);
            x.add(t,{i,j,w},h);
            x.shot(0,word(k));x.shot(48,word(l));x.run();
            if(k==(w<0?0:1)&&l==(w<0?1:0))witnessed=x.at(52);
            right+=x.at(52)==4-word(l).a();
        }
        assert(witnessed!=4);
        reused+=right==64;
        printf("site=(%d,%d,%d) t=%d delta=%+d U=%s V=%s second=%d/64 witness=%d\n",
            i,j,w,t,h,times[0].c_str(),times[1].c_str(),right,witnessed);
    }
    printf("No symmetry reduction: %d settings x 8 words, %d first passes, %d reusable\n",total,passed,reused);
    assert(total==3696&&passed==17&&byShift[1]==2&&byShift[-1]==1&&byShift[3]==8&&byShift[-3]==6&&!reused);
    int closest=100;
    for(int t=-4;t<=42;t++){
        // floor division for negative arguments
        int left=t<0?4:int(floor((12-t)/3.));
        int inward=17-(t+7)/2;
        closest=min(closest,inward-left);
    }
    printf("Smallest analytic support gap at w=17 through 42 is %d axial layers\n",closest);
    assert(closest>=3);
}
struct Cases {
    using Output=array<int,6>;
    map<int,vector<Output>> responses;
    int n=0;
    set<int> alphabet;
    void observe(World &g,int t,Site p=O){
        for(int b=0;b<8;b++){
            Output v;
            for(int d=0;d<6;d++)v[d]=g.sub(t,p,d,b);
            responses[b].push_back(v);
        }
        ++n;
        alphabet.insert(g.at(t,p));
    }
    void judge(const char *name,int t,int want){
        int singles=0,minPartial=7,minFull=7,best=0;
        for(int d=0;d<6;d++){
            int effects=0;
            for(int a=0;a<n;a++){
                set<int> possible;
                for(int b:alphabet)possible.insert(responses[b][a][d]);
                effects+=possible.size()>1;
            }
            if(t==12||t==32)assert(effects==n);
        }
        int groups[64]={};
        for(int mask=1;mask<64;mask++){
            map<int,set<int>> outputs;
            for(int b:alphabet)for(auto r:responses[b]){
                int v=0;
                for(int d=0;d<6;d++)if(mask>>d&1)v=8*v+r[d];
                outputs[v].insert(b);
            }
            map<int,int> c;
            for(int b:alphabet)c[b]=b;
            for(auto &entry:outputs){
                int a=c[*entry.second.begin()];
                for(int v:entry.second){
                    int previous=c[v];
                    for(auto &item:c)if(item.second==previous)item.second=a;
                }
            }
            set<int> classes;
            for(int b:alphabet)classes.insert(c[b]);
            int k=groups[mask]=classes.size(),size=__builtin_popcount(mask);
            if(k>1){
                singles+=size==1;
                minPartial=min(minPartial,size);
                if(k==int(alphabet.size()))minFull=min(minFull,size);
            }
            best=max(best,k);
            if(t==12&&mask==7)assert(k==2&&c[3]==c[4]&&c[5]==c[6]);
        }
        printf("%s t=%d contexts=%d single distinctions=%d max classes=%d min width partial/full=%d/%d (7=none)\n",
               name,t,n,singles,best,minPartial,minFull);
        assert(int(alphabet.size())==want);
        if(n==16)assert(!singles);
        if(t==32)assert(best==1);
        if(t==12)assert(minPartial==3&&best<4);
        if(t==16)assert(groups[27]==3);
    }
};
void waitTest(){
    map<int,Cases> c;
    for(int p=0;p<4;p++)for(int a=0;a<4;a++){
        World g(-54,17);
        g.shot(-46,{p/2,0,0},-20,2);
        g.shot(-46,{1,p%2,1},20,2);
        g.add(-8,{1,3,0},1);
        g.add(-7,{1,2,0},-1);
        g.shot(0,word(2*a),0,0,false);
        g.run();
        assert(g.at(4)==table("4433",a)&&g.at(6)==table("3232",a)&&g.at(10)==table("4232",a));
        assert(g.at(12)==table("6453",a)&&g.at(16)==table("6442",a));
        assert(g.at(11,O+step[1])==table("5342",a)&&g.at(17,step[4])==table("7543",a));
        for(int t:{4,6,10,12,16})c[t].observe(g,t);
    }
    for(int t:{4,6,10,12,16})c[t].judge("W",t,t<10?2:t==12?4:3);
}
void install(World &g,int N,bool central,int sp){
    if(central)g.add(g.start,{2,0,0},-1);else g.pair(6);
    g.aux(-48*N,16*N+(central?8:14),sp/2,sp%2);
}
void readings(World &g,Word u,bool central,int sp){
    int s=u.s(),h=u.h();
    assert(g.at(4)==4-u.a()&&g.at(4,axial(6*s))==4-u.b());
    if(central){
        assert(g.at(22,axial(6*s))==4-u.a()&&g.at(38)==table("1222",h));
        assert(g.at(38,axial(6*s))==table("2473",h)&&g.at(42)==4-h);
        assert(g.at(43,axial(-s))==4-2*u.a()&&g.at(43,axial(s))==1+u.b());
        assert(g.sub(42,O,s>0?5:4,3)==table("4423",h));
        assert(g.sub(42,O,s>0?4:5,3)==table("1213",h));
    }else{
        assert(g.at(32)==1+h);
        for(int d:{0,1}){
            int p=s>0?sp%2:sp/2,r=s>0?sp/2:sp%2;
            assert(g.at(33,O+step[d])==table("2335",h)+(h==3?p:0));
            assert(g.sub(32,O,d,3)==table("3335",h)+(h==1?r:0));
        }
    }
}
void proximal(){
    Cases c[2];
    for(bool central:{false,true}){
        int attempts=0,maximum=0,leak=99,replies=0,clear=0,joints=0,allLeak=0,longRuns=0;
        for(int sp=0;sp<(central?1:4);sp++)for(int k=0;k<8;k++){
            Word u=word(k);
            World g(-54,central?43:33),b(-6,g.stop);
            install(g,1,central,sp);g.shot(0,u);g.run();
            b.shot(0,u);b.run();
            readings(g,u,central,sp);
            if(!central)c[u.q].observe(g,32);
            maximum=max(maximum,g.peak(-6,g.stop,true));
            int earliest=99;
            for(int t=-6;t<=g.stop;t++)for(int w=-64;w<=64;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
                if((i+j)%4!=2&&b.at(t,{i,j,w})!=g.at(t,{i,j,w}))earliest=min(earliest,t);
            leak=min(leak,earliest);allLeak=max(allLeak,earliest);
            for(int prev=0;prev<8;prev++){
                World a(-54,43);
                install(a,1,central,sp);a.shot(-48,word(prev));a.shot(0,u);a.run();
                plain(a,-48,word(prev));readings(a,u,central,sp);
                ++attempts;
            }
            // Nonconstant, longer prior traffic. Include runs of like directions.
            int N=7;
            World a(-48*N-6,g.stop,180);
            install(a,N,central,sp);
            for(int l=1;l<=N;l++)a.shot(-48*l,word((k+l*l+3*sp+l/3)%8));
            a.shot(0,u);a.run();
            for(int l=1;l<=N;l++)plain(a,-48*l,word((k+l*l+3*sp+l/3)%8));
            readings(a,u,central,sp);
            ++longRuns;
            if(sp==0)for(int next=0;next<8;next++){
                World y(-54,80,96);
                install(y,1,central,sp);y.shot(-48,word(0));y.shot(0,u);y.shot(48,word(next));y.run();
                replies+=y.at(52)==4-word(next).a();
                joints+=y.at(80)==1+word(next).h();
                bool quiet=true;
                for(int t:{42,43})for(int w=-7;w<=7;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
                    quiet&=y.at(t,{i,j,w})==3;
                clear+=quiet;
            }
        }
        printf("%s all one-earlier cases=%d seven-earlier scripts=%d first leak range=%d..%d peak=%d clear=%d/64 reply=%d/64",
               central?"central":"sides",attempts,longRuns,leak,allLeak,maximum,clear,replies);
        if(!central)printf(" next joint=%d/64",joints);
        puts("");
        assert(clear==0&&replies==(central?8:16)&&leak==(central?16:10)&&maximum==(central?16:19));
        if(!central)assert(joints==2);
    }
    c[0].judge("A0",32,4);c[1].judge("A1",32,4);
}
void single(){
    int hits=0,early=0,reused=0,peak=0;
    Site p{1,3,-3};
    for(int prior=-1;prior<8;prior++)for(int delta=-3;delta<=4;delta++){
        if(prior!=-1&&delta!=-1)continue;
        for(int T:{-6,-54}){
            if(T==-54&&prior<0)continue;
            bool pass=true;
            for(int a=0;a<4;a++){
                World x(-54,43);
                x.add(T,{2,2,0},delta);
                if(prior>=0)x.shot(-48,word(prior));
                x.shot(0,word(2*a));
                x.run();
                if(T==-54)assert(x.at(-44)==4-word(prior).a());
                pass&=x.at(4)==4-a/2&&x.at(4,axial(6))==4-a%2;
                pass&=x.at(29,p)==table("3434",a)&&x.at(33,p)==table("4334",a)&&x.at(41,p)==table("4433",a);
                if(delta==-1&&T==-6){
                    assert(x.at(34,p+step[4])==table("4534",a));
                    assert(x.sub(33,p,4,7-x.at(33,p))==table("3633",a));
                    if(prior<0)peak=max(peak,x.peak(-6,43));
                }
            }
            if(T==-54)early+=pass;else {hits+=pass;assert(pass==(delta==-1));}
        }
    }
    for(int a=0;a<4;a++)for(int next=0;next<8;next++){
        World g(-6,52);
        g.add(-6,{2,2,0},-1);
        g.shot(0,word(2*a));g.shot(48,word(next));g.run();
        reused+=g.at(52)==4-word(next).a();
    }
    printf("K: fresh and all prefixes passing=%d earlier installation=%d/8 peak=%d next deadline=%d/32\n",hits,early,peak,reused);
    assert(hits==9&&early==0&&peak==16&&reused==9);
    double d=(24-sqrt(282.0))/60;
    assert(abs(2*pow(.7-2*d,2)+pow(1-2*d,2)-1)<1e-12);
    printf("K minimum TV %.10f, score ceiling %.10f\n",d,(1+sqrt(1-2*.7*.7))/2);
}
bool remote(World &x,int T,int radius,Word u){
    int s=u.s(),h=u.h();
    Site p{1,3,s*(radius+5)};
    int inward=s>0?5:4;
    return x.at(T+21,p)==table("2710",h)
        && x.at(T+21,{1,3,-p.w})==3
        && x.at(T+22,p+step[inward])==table("4532",h)
        && x.at(T+22,{1,3,-s*(radius+4)})==3
        && x.at(T+22,p+step[1])==table("4422",h)
        && x.sub(T+21,p,inward,3)==table("4433",h)
        && x.sub(T+21,p,1,3)==table("4233",h);
}
void templates(){
    vector<World> g;
    int wMin=99,wMax=-99;
    for(int payload=-1;payload<4;payload++)for(int right=-1;right<2;right++){
        g.emplace_back(-6,22,40);World &x=g.back();
        if(payload>=0)x.shot(0,word(2*payload));
        if(right>=0){ x.add(-6,{2,0,6},1);x.shot(0,{0,right,1},14,2); }
        x.run();
        for(int t=-1;t<=22;t++)for(int w=-40;w<=40;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
            if(x.at(t,{i,j,w})!=3){ wMin=min(wMin,w);wMax=max(wMax,w); }
    }
    assert(wMin>=-4&&wMax<=18);
    int n=0;
    for(World &x:g)for(World &y:g){
        // Put those two templates in one actual run, with all earlier drives.
        World z(-6,22,64);
        for(int t=-6;t<=0;t++){
            for(auto e:x.drive[t+6])z.add(t,e.p,e.shift);
            for(auto e:y.drive[t+6])z.add(t,e.p+axial(16),e.shift);
        }
        z.run();
        for(int t=-1;t<=22;t++)for(int w=-64;w<=64;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++){
            int a=abs(w)>40?0:x.at(t,{i,j,w})-3;
            int b=abs(w-16)>40?0:y.at(t,{i,j,w-16})-3;
            assert(a*b==0&&z.at(t,{i,j,w})==3+a+b);
        }
        n++;
    }
    printf("Remote pieces: support [%d,%d], %d paired trials with common launch and no superposition errors\n",wMin,wMax,n);
}
void banks(){
    for(int shift:{0,-6}){
        int success[2]={};
        for(int k=0;k<8;k++)for(int j=0;j<8;j++){
            World a(-102,22,90);
            a.shot(-96,word(k));a.shot(-48,word(j));a.shot(0,word((k+3*j)%8));
            for(int r:{16,32}){a.pair(r+6);a.aux(shift,r+14-shift/3,0,0);}
            a.run();
            plain(a,-96,word(k));plain(a,-48,word(j));
            success[0]+=remote(a,0,16,word(j));success[1]+=remote(a,0,32,word(k));
        }
        printf("2-slot bank shift=%d: %d and %d/64\n",shift,success[0],success[1]);
        assert(success[0]==64&&success[1]==(shift==0?64:0));
    }
    int early=0,late=0;
    for(int k=0;k<8;k++)for(int j=0;j<8;j++){
        World a(-102,70,96);a.pair(38);
        a.shot(-96,word(k));a.shot(-48,word(j));a.shot(0,word(0));a.shot(48,word(0));
        a.aux(0,46,0,0);a.aux(48,46,0,0);a.run();
        early+=remote(a,0,32,word(k));late+=remote(a,48,32,word(j));
    }
    printf("Same receiver R=32: %d and %d/64\n",early,late);
    assert(early==64&&late==0);
    // k=4 is the exact proposed k=3J+1 threshold for J=1.
    for(int trial=0;trial<8;trial++){
        World x(-198,52,160),b(-198,52,160);
        x.pair(70);x.aux(-192,142,trial%2,trial/2%2);
        for(int n=-4;n<=1;n++)for(World *g:{&x,&b})g->shot(48*n,word((trial+n+4)%8));
        x.run();b.run();
        assert(remote(x,0,64,word(trial)));
        for(int n=-4;n<=1;n++)assert(x.at(48*n+4)==4-word((trial+n+4)%8).a());
        for(int t=0;t<=52;t++)for(int w=-7;w<=7;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
            assert(x.at(t,{i,j,w})==b.at(t,{i,j,w}));
    }
    puts("Earlier trigger L=4 with k=4: 8/8, central slab agrees through 52");
    // A longer bank including blank slots, both headings and variable spares.
    for(int trial=0;trial<4;trial++){
        World x(-390,52,180),b(-390,52,180);
        auto phase=[=](int n){return word((trial*3+n*n+n/2+16)%8);};
        for(int n=-8;n<=1;n++)for(World *g:{&x,&b})g->shot(48*n,phase(n));
        for(int k:{4,5,7,8}){x.pair(16*k+6);x.aux(0,16*k+14,(trial+k)%2,(trial+2*k)/2%2);}
        x.run();b.run();
        for(int k:{4,5,7,8})assert(remote(x,0,16*k,phase(-k)));
        for(int n=-8;n<=1;n++)assert(x.at(48*n+4)==4-phase(n).a());
        for(int t=0;t<=52;t++)for(int w=-7;w<=7;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
            assert(x.at(t,{i,j,w})==b.at(t,{i,j,w}));
    }
    puts("Ages {4,5,7,8} with varying spares and ordinary continuations: 4/4");
    // H=6, J=1, m=3. Targets at epochs -22,-13,-4.
    for(int trial=0;trial<3;trial++){
        World x(-22*48-6,148,616);
        auto phase=[=](int n){return word((trial*3+n*5+128)%8);};
        for(int n=-22;n<=3;n++)x.shot(48*n,phase(n));
        for(int j=0;j<3;j++){int r=16*(22-8*j);x.pair(r+6);x.aux(48*j-48,r+30,(trial+j)%2,trial/2);}
        x.run();
        for(int j=0;j<3;j++)assert(remote(x,48*j,16*(22-8*j),phase(-22+9*j)));
        for(int n=-22;n<=3;n++)assert(x.at(48*n+4)==4-phase(n).a());
    }
    puts("m=3, H=6, J=1: 3/3 extended scripts, 26 ordinary deadlines and 3 receptions each");
}
void preliminaryTests(){
    vector<string> types={"plain","cold","late","echo","middle","turn"};
    int expected[]={64,22,2,6,8,32}, peaks[]={16,23,16,18,16,16};
    for(int mode=0;mode<6;mode++){
        int hit=0,peak=-99,clear=0;
        for(int k=0;k<8;k++){
            Word u=word(k);
            int s=u.s(),h=u.h();
            auto prepare=[&](World &x){
                x.shot(0,u);
                for(int side:{-1,1}){
                    if(mode==1)x.add(-5,{1,0,6*side},1);
                    if(mode==2)x.add(7,{1,0,6*side},1);
                    if(mode==3)x.add(9,axial(9*side),-1);
                }
                if(mode==4)x.add(0,{2,2,0},1);
                if(mode==5){x.stripe(15,7*s,2);x.stripe(15,9*s,-2);}
            };
            World g(-6,mode==5?207:43,90);
            prepare(g);g.run();peak=max(peak,g.peak(-6,g.stop));
            assert(g.at(4)==4-u.a());
            bool quiet=true;
            for(int t:{42,43})for(int w=-7;w<=7;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)
                quiet&=g.at(t,{i,j,w})==3;
            clear+=quiet;
            auto P=[&](int t,int w){return g.at(t,axial(s*w));};
            auto D=[&](int t,int w){return g.at(t,{1,0,s*w});};
            if(mode==0){
                plain(g,0,u);
                assert(P(8,6)==5&&P(26,6)==5&&P(4,-6)==3&&P(22,-6)==3);
            }
            if(mode==1){
                assert(P(32,0)==2+h&&D(33,0)==3+u.a()*u.b()&&g.sub(32,O,0,3)==3);
                assert(P(4,6)==5-u.b()&&P(22,6)==3&&D(27,6)==table("4224",h));
            }
            if(mode==2){
                assert(P(32,0)==1+h&&P(33,-1)==(h==0?2:3));
                assert(P(31,-1)==3);
                for(Site d:step){
                    Site z=axial(-s)+d;
                    if(z.i||z.j||z.w)assert(g.at(32,z)==3);
                }
                assert(D(25,6)==4-2*u.a()+u.b()&&P(28,6)==table("2413",h)&&D(39,6)==table("2332",h));
            }
            if(mode==3){
                plain(g,0,u);
                assert(P(24,6)==table("2112",h)&&P(26,4)==table("2413",h));
                assert(D(27,4)==table("3524",h)&&D(27,6)==table("3443",h));
            }
            if(mode==4){
                assert(P(26,0)==table("7245",h));
                for(int d=0;d<4;d++){
                    assert(g.at(27,O+step[d])==table("7345",h)&&g.sub(26,O,d,3)==table("5334",h));
                }
            }
            if(mode==5){
                assert(P(17,5)==table("4333",h)&&P(19,5)==table("1222",h)&&P(57,5)==table("3223",h));
                auto r=[&](int t,int z){return P(t,5+z)-3;};
                for(int t=84;t<=207;t++){
                    for(int z=-78;z<=78;z++){
                        int a=r(t,z),b=z<0?-2:2;
                        assert(abs(a)<=3);
                        for(int i=0;i<4;i++)for(int j=0;j<4;j++)
                            assert(g.at(t,{i,j,s*(z+5)})==3+((i+j)%4?0:(j%2?-a:a)));
                        if(abs(z)==7||abs(z)==8)assert(a==-r(t,z-b));
                        if(t>=90)assert(a==(abs(z)<8?-r(t-6,z):r(t-6,z-b)));
                        if(t>=86)assert(a==int(floor((1+r(t-1,z-1)+r(t-1,z+1))/3.))-r(t-2,z));
                    }
                    int x=u.a()^u.b();
                    assert(r(t,0)==(t%2==0?0:(t%4==1?-x:x)));
                }
                for(int m=0;m<=20;m++)assert(P(84+6*m,-8-2*m)==4-u.a()&&P(86+6*m,-8-2*m)==table("1232",h));
            }
            for(int n=0;n<8;n++){
                World y(-6,52);prepare(y);y.shot(48,word(n));y.run();
                hit+=y.at(52)==4-word(n).a();
            }
        }
        printf("%s: peak=%d quiet=%d/8 next=%d/64\n",types[mode].c_str(),peak,clear,hit);
        assert(hit==expected[mode]&&peak==peaks[mode]&&clear==(mode==0?8:0));
    }
    puts("Turn checked raw 84..207, seams, recurrence and moving m=0..20");
    for(int trial=0;trial<8;trial++){
        // Seven prior physical launches, including alternating directions.
        World g(-342,30,170);
        auto load=[&](int k){return word((trial+5*k)%8);};
        for(int k=0;k<=7;k++){
            g.shot(-48*k,load(k));
            for(int s:{-1,1})g.add(9,axial(s*(16*k+9)),-1);
        }
        g.run();
        for(int k=0;k<=7;k++){
            plain(g,-48*k,load(k));int h=load(k).h(),s=load(k).s();
            Site p{2,2,s*(16*k+5)};
            assert(g.at(29,p)==table("5624",h)&&g.at(29,{2,2,-p.w})==3);
            assert(g.at(30,p+axial(s))==table("1567",h));
            for(int d=0;d<4;d++){
                assert(g.at(28,p+step[d])==3&&g.at(30,p+step[d])==table("4523",h));
                assert(g.sub(29,p,d,3)==table("3423",h));
            }
        }
    }
    puts("Echo: 8 scripts x 8 simultaneous exported pairs and local changes");
}
// Pressure tests beyond the first published controls.
// Require each winning deadline to persist across all one-use prefixes.
void survey(){
    int hitIndex=0;
    int counts[]={0,1,1,0,0,0,0,0,2,2,12,12,12,12};
    for(char type:string("WAOKJI"))for(int q=0;q<(type=='W'?4:2);q++){
        int spareCount=(type=='A'||type=='W')?4:1;
        auto build=[&](int prior){
            vector<World> table;
            for(int sp=0;sp<spareCount;sp++)for(int a=0;a<4;a++){
                table.emplace_back(-54,43,75);World &x=table.back();
                if(prior>=0)x.shot(-48,word(prior));
                if(type=='W'){
                    x.shot(-46,{sp/2,q/2,0},-20,2);x.shot(-46,{q%2,sp%2,1},20,2);
                    x.add(-8,{1,3,0},1);x.add(-7,{1,2,0},-1);x.shot(0,word(2*a),0,0,false);
                }else{
                    if(type=='A')install(x,1,false,sp);
                    if(type=='K')x.add(-6,{2,2,0},-1);
                    if(type=='J')x.add(-6,{1,3,0},1);
                    if(type=='I')x.add(-6,{3,1,0},1);
                    x.shot(0,word(2*a+q));
                }
                x.run();
            }
            return table;
        };
        vector<World> base=build(-1);
        vector<Site> winners;
        int both=0;
        for(int w=-8;w<=8;w++)for(int i=0;i<4;i++)for(int j=0;j<4;j++){
            Site p{i,j,w};
            bool first=false,second=false,parity=false;
            for(int t=4;t<=43;t++){
                int m=0,num=0;
                bool valid=true;
                for(int a=0;a<4;a++){
                    int d=base[a].at(t,p);
                    m=10*m+d;
                    num+=d==table("4334",a);
                    valid&=d==3||d==4;
                    for(int b=1;b<spareCount;b++)valid&=base[4*b+a].at(t,p)==d;
                }
                if(!valid)continue;
                first|=m==4433||m==3344;
                second|=m==4343||m==3434;
                parity|=num!=2;
            }
            both+=first&&second;
            if(first&&second&&parity)winners.push_back(p);
        }
        assert(int(winners.size())==counts[hitIndex++]);
        if(!winners.empty())for(int prior=0;prior<8;prior++){
            auto ext=build(prior);
            for(Site p:winners)for(int t=4;t<=43;t++)for(int k=0;k<spareCount*4;k++)
                assert(base[k].at(t,p)==ext[k].at(t,p));
        }
        printf("%c%d survey both=%d triple=%zu%s\n",type,q,both,winners.size(),winners.empty()?"":" stable on all 8 one-use prefixes");
    }
}

void qualification(){
    for(int q:{0,1}){
        vector<World> x;
        for(int h=0;h<4;h++){
            Word u=q?Word{h%2,h/2,q}:Word{h/2,h%2,q};
            x.emplace_back(-54,43);World &z=x.back();
            install(z,1,true,0);z.shot(0,u);z.run();
        }
        map<int,int> decoder;
        for(int r=1;r<=4;r++){
            int a=0,b=0;
            for(int h=0;h<4;h++){
                int i=x[h].sub(42,O,q?4:5,r),j=x[h].sub(42,O,q?5:4,r);
                a=10*a+i;b=10*b+j;
                // All clamps are admissible for every natural pair.
                int key=8*i+j;
                assert(!decoder.count(key)||decoder[key]==h);
                decoder[key]=h;
                assert((j>=2)==bool(h%2));
                if(r==3)assert((i!=4)==bool(h/2)&&(j!=1)==bool(h%2));
            }
            printf("Central q=%d clamp O42=%d split=%04d %04d\n",q,r,a,b);
        }
        printf("All on-code clamps still allow joint decoding (%zu distinct tuples) and b by second digit >= 2\n",decoder.size());
        Cases c;
        for(World &z:x)c.observe(z,42);
        c.judge(q?"central1":"central0",42,4);
    }
    for(int t:{29,33,41}){
        Cases c;
        for(int h=0;h<4;h++){
            World x(-6,43);x.add(-6,{2,2,0},-1);x.shot(0,word(2*h));x.run();
            c.observe(x,t,{1,3,-3});
        }
        c.judge("K",t,2);
        // A single equal six-output tuple suffices to rule out every subset.
        bool overlap=false;
        for(int a=0;a<4;a++)for(int b=0;b<4;b++)
            if(!overlap&&c.responses[3][a]==c.responses[4][b]){
                printf("K t=%d substitute 3 on %d%d or 4 on %d%d gives same tuple ",t,a/2,a%2,b/2,b%2);
                for(int d:c.responses[3][a])printf("%d",d);
                puts("");overlap=true;
            }
        assert(overlap);
    }
    int startGood=0;
    for(int h=-3;h<=4;h++){
        bool good=true;
        for(int k=0;k<4;k++){
            World x(-6,43);x.add(-6,{2,2,0},h);x.shot(0,word(2*k));x.run();
            Site p{1,3,-3};
            good&=x.at(4)==4-k/2&&x.at(4,axial(6))==4-k%2;
            good&=x.at(29,p)==table("3434",k)&&x.at(33,p)==table("4334",k)&&x.at(41,p)==table("4433",k);
        }
        assert((h==-1)==good);
        startGood+=good;
    }
    printf("K with both slices initially fixed, residues passing=%d/8\n",startGood);
    for(int mode=0;mode<7;mode++){
        int h4=0,h32=0;
        for(int k=0;k<8;k++){
            World x(-54,32);x.shot(-48,word(0));x.shot(0,word(k));
            if(mode!=0)x.pair(6,mode==3?-1:1);
            if(mode==2)x.shot(-48,{0,0,1},30,2);
            else if(mode!=1)x.aux(mode==5?-46:-48,30,0,0,mode==4);
            if(mode==6)x.add(-4,axial(-4),-1);
            x.run();h4+=x.at(4)==4-word(k).a();h32+=x.at(32)==1+word(k).h();
        }
        printf("Sides adverse control %d: O4=%d/8 O32=%d/8\n",mode,h4,h32);
        assert(h4==8&&h32==table("2252021",mode));
    }
    int first=0,second=0,natural=0;
    for(int k=0;k<8;k++)for(int l=0;l<8;l++){
        World x(-102,70,108);x.pair(38);
        x.aux(-48,62,0,0);x.aux(0,62,0,0);
        x.shot(-96,word(k));x.shot(-48,word(l));x.shot(0,word(3));x.shot(48,word(5));x.run();
        first+=remote(x,0,32,word(k));second+=remote(x,48,32,word(l));
        natural+=x.at(69,{1,3,37*word(l).s()})==table("2710",word(l).h());
    }
    printf("R=32 sources a period early: first=%d/64 second full=%d/64 second occupied digit alone=%d/64\n",
        first,second,natural);
    assert(first==64&&second==0);
}

void locus(){
    // Hold q, the other load, stock and every other drive fixed. Find where
    // the entire two-slice field still depends on the toggled load.
    for(bool central:{true,false})for(bool unasked:{true,false}){
        map<int,set<int>> coords;
        for(int sp=0;sp<(central?1:4);sp++)for(int q:{0,1})for(int held:{0,1}){
            World x(-54,43),y(-54,43);
            for(int bit:{0,1}){
                int a=unasked?held:bit,b=unasked?bit:held;
                World &z=bit?y:x;
                install(z,1,central,sp);
                z.shot(-48,word(7));z.shot(0,q?Word{b,a,q}:Word{a,b,q});z.run();
            }
            for(int t:{8,14,21})for(int u:{t,t+1})for(int w=-64;w<=64;w++)
                for(int i=0;i<4;i++)for(int j=0;j<4;j++){
                    Site p{i,j,w};
                    if(x.at(u,p)==y.at(u,p))continue;
                    coords[t].insert((q?-1:1)*w);
                    if(t==(central?14:8))assert((i+j)%4==0);
                }
            int T=central?42:32;
            assert(x.at(T)!=y.at(T));
        }
        printf("Origin of dependence %s %s (directed w)",central?"central":"sides",unasked?"b":"a");
        for(auto &e:coords){
            printf(" %d/%d={",e.first,e.first+1);
            for(int v:e.second)printf("%d,",v);
            printf("}");
        }
        puts("");
    }
}

int main(){
    setbuf(stdout,nullptr);
    preliminaryTests();proximal();templates();banks();single();waitTest();survey();qualification();locus();
#ifndef QUICK
    excluded();
#endif
    puts("Assertions passed.");
}
