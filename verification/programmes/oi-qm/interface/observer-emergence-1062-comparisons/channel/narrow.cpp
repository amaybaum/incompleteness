// C++17. Exhaustive recurrent-window certificate for the open 3 x 4 and 3 x 5 tubes.
// A word is packed in big-endian order, one byte per slice mask, up to four slices.
// All finite transitions are over-approximations until certified by local checks.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Word=uint32_t;
using Key=uint64_t;
struct Edge { Word x,y; };
using Edges=vector<Edge>;
void require(bool b){ if(!b) throw runtime_error("certificate check failed"); }

struct Tube {
    int width,n;
    unsigned F[256][256]={};
    explicit Tube(int w):width(w),n(1<<(2*(w-1))){
        vector<unsigned> d(n),plus(n),minus(n);
        for(int m=0;m<n;++m){
            for(int y=0;y<2;++y)for(int z=0;z<w-1;++z){
                if((m>>(y*(w-1)+z))&1) d[m]^=(3u|(3u<<w))<<(y*w+z);
            }
            for(int y=0;y<2;++y)for(int z=0;z<w-1;++z){
                unsigned s=d[m]>>(y*w+z), bit=1u<<(y*(w-1)+z);
                if((s&1)&&(s&(2u<<w))) plus[m]|=bit;
                if((s&2)&&(s&(1u<<w))) minus[m]|=bit;
            }
        }
        require(int(set<unsigned>(d.begin(),d.end()).size())==n);
        for(int a=0;a<n;++a)for(int b=0;b<n;++b)
            F[a][b]=(plus[a]&minus[b])|(minus[a]&plus[b]);
    }
    // First graph: arbitrary outside masks.
    Edges singles() const {
        Edges g;
        for(int a=0;a<n;++a){
            set<unsigned> possible(F[a],F[a]+n), dest;
            for(auto l:possible)for(auto r:possible)dest.insert(l^r);
            for(auto u:dest)g.push_back({unsigned(a),u});
        }
        return g;
    }
    Edges pairs(const Edges& g) const {
        vector<set<unsigned>> external(n);
        vector<vector<unsigned>> next(n);
        for(auto [a,b]:g)next[a].push_back(b);
        for(int i=0;i<n;++i)for(int j=0;j<n;++j)
            if(!next[j].empty()) external[i].insert(F[i][j]);
        Edges out;
        for(int a=0;a<n;++a)for(int b=0;b<n;++b)
            for(unsigned u:next[a])if(external[a].count(F[a][b]^u))
                for(unsigned v:next[b])if(external[b].count(F[a][b]^v))
                    out.push_back({unsigned(a*256+b),u*256+v});
        return out;
    }
    unsigned left(Word a,int k) const {return F[a>>(8*(k-1))][(a>>(8*(k-2)))&255];}
    unsigned right(Word a) const {return F[(a>>8)&255][a&255];}
    // Pack two overlap words (at most three bytes each), and an interface.
    Key key(Word x,Word y,unsigned f) const {return (Key(x)<<32)|(Key(y)<<8)|f;}
    // Join two transitions across their common k-1 positions.
    Edges extend(const Edges& g,int k) const {
        require(k==2 || k==3);
        Word mask=(1u<<(8*(k-1)))-1;
        unordered_map<Key,vector<pair<unsigned,unsigned>>> index;
        for(auto [x,y]:g)
            index[key(x>>8,y>>8,k==2?left(x,k):0)].push_back({x&255,y&255});
        Edges out;
        for(auto [x,y]:g){
            // For a triple, impose the middle update. For four, the two
            // overlapping triples have already imposed both middle updates.
            auto it=index.find(key(x&mask,y&mask,k==2?(y&255)^right(x):0));
            if(it!=index.end())for(auto [a,b]:it->second)
                out.push_back({(x<<8)|a,(y<<8)|b});
        }
        return out;
    }
    // Each surviving transition needs a compatible neighbour on BOTH sides.
    void lateral(Edges& g,int k) const {
        Word mask=(1u<<(8*(k-1)))-1;
        unordered_set<Key> L,R;
        for(auto [x,y]:g){
            L.insert(key(x&mask,y&mask,left(x,k)));
            R.insert(key(x>>8,y>>8,right(x)));
        }
        size_t j=0;
        for(auto [x,y]:g){
            unsigned needL=(y>>(8*(k-1)))^left(x,k);
            unsigned needR=(y&255)^right(x);
            if(L.count(key(x>>8,y>>8,needL)) && R.count(key(x&mask,y&mask,needR)))
                g[j++]={x,y};
        }
        g.resize(j);
    }
};

// Iterative Kosaraju, no recursion-depth requirement.
struct Graph {
    unordered_map<Word,int> id;
    vector<Word> words;
    vector<vector<int>> out;
    vector<int> component;
    int count=0;
    explicit Graph(const Edges& g){
        for(auto [a,b]:g)for(Word x:{a,b})
            if(id.emplace(x,int(words.size())).second)words.push_back(x);
        int n=int(words.size());
        vector<vector<int>> back(n);
        out.resize(n);
        for(auto [a,b]:g){
            int u=id.at(a),v=id.at(b);
            out[u].push_back(v);back[v].push_back(u);
        }
        vector<char> seen(n,0);
        vector<int> order;
        vector<pair<int,size_t>> stack;
        for(int i=0;i<n;++i)if(!seen[i]){
            stack.push_back({i,0});seen[i]=1;
            while(!stack.empty()){
                int v=stack.back().first;
                size_t j=stack.back().second++;
                if(j==out[v].size()){order.push_back(v);stack.pop_back();continue;}
                int w=out[v][j];
                if(!seen[w]){seen[w]=1;stack.push_back({w,0});}
            }
        }
        component.assign(n,-1);
        reverse(order.begin(),order.end());
        for(int v:order)if(component[v]<0){
            vector<int> todo={v};component[v]=count;
            while(!todo.empty()){
                int x=todo.back();todo.pop_back();
                for(int w:back[x])if(component[w]<0){
                    component[w]=count;todo.push_back(w);
                }
            }
            ++count;
        }
    }
    void trim(Edges& g) const {
        size_t j=0;
        for(auto [a,b]:g)if(component[id.at(a)]==component[id.at(b)])g[j++]={a,b};
        g.resize(j);
    }
};

void classify(const Tube& tube,const Edges& g){
    Graph G(g);
    vector<vector<int>> groups(G.count);
    for(size_t i=0;i<G.words.size();++i)groups[G.component[i]].push_back(int(i));
    auto middle=[](Word a){return (a>>8)&65535;};
    // Embed all six full 3 x 3 masks into each possible adjacent 3-column band.
    vector<map<unsigned,int>> bands;
    for(int z=0;z<=tube.width-3;++z){
        map<unsigned,int> tag;
        for(int m:{6,9,7,11,13,14}){
            unsigned a=((m&3)|((m>>2)<<(tube.width-1)))<<z;
            tag[a]=m==6||m==9?0:m;
            for(auto &prev:bands)require(!prev.count(a));
        }
        for(auto [x,i]:tag)for(auto [y,j]:tag){
            int v=i^j;
            require(tube.F[x][y]==unsigned(((v&3)|((v>>2)<<(tube.width-1)))<<z));
        }
        auto label=[&](int v){
            for(auto [a,b]:tag)if(a==unsigned(((v&3)|((v>>2)<<(tube.width-1)))<<z))return b;
            return -1;
        };
        int valid=0;
        for(int a:{0,7,11,13,14})for(int b:{0,7,11,13,14})for(int c:{0,7,11,13,14}){
            int p=label(a^b),q=label(b^c);
            if(p>=0 && q>=0 && label(p^q)>=0){require(label(p^q)==b);++valid;}
        }
        require(valid==12);
        bands.push_back(tag);
    }
    int regular=0,eight=0,amb=0;
    vector<int> bandCount(bands.size());
    for(auto& group:groups){
        bool good=true;
        for(int i:group){
            vector<int> here={i};
            for(int s=0;s<12;++s){
                vector<int> next;
                for(int v:here)for(int u:G.out[v]){
                    require(G.component[i]==G.component[u]);next.push_back(u);
                }
                sort(next.begin(),next.end());
                next.erase(unique(next.begin(),next.end()),next.end());
                require(!next.empty());here.swap(next);
            }
            for(int u:here)if(middle(G.words[i])!=middle(G.words[u]))good=false;
            if(!good)break;
        }
        if(good){++regular;continue;}
        set<unsigned> alphabet;
        for(int i:group)for(int r=0;r<4;r++)alphabet.insert((G.words[i]>>(8*r))&255);
        bool narrow=false;
        for(size_t j=0;j<bands.size();++j){
            bool ok=true;
            for(unsigned a:alphabet)if(!bands[j].count(a))ok=false;
            if(ok){require(group.size()==20);++bandCount[j];++amb;narrow=true;break;}
        }
        if(narrow)continue;
        for(unsigned a:alphabet)for(auto& band:bands)require(!band.count(a));
        require(group.size()==8);
        int v=group[0];vector<Word> cyc;
        for(int t=0;t<8;t++){
            require(G.out[v].size()==1);cyc.push_back(G.words[v]);v=G.out[v][0];
        }
        require(v==group[0] && set<Word>(cyc.begin(),cyc.end()).size()==8);
        for(int r=0;r<4;r++){
            bool changed=false;
            for(int i=0;i<4;i++)if(((cyc[i]^cyc[i+4])>>(8*r))&255)changed=true;
            require(changed);
        }
        ++eight;
    }
    cout<<"four-slice states "<<G.words.size()<<", components "<<G.count
        <<", regular "<<regular<<", eight-cycles "<<eight<<", full-band "<<amb<<" (";
    for(int v:bandCount){require(v==2);cout<<" "<<v;}
    cout<<" )\n";
    require(eight==2*(tube.width-3));
}
int main(){
    for(int w:{4,5}){
        Tube t(w);
        cout<<"3 x "<<w<<"\n";
        Edges g=t.singles();
        for(int k=1;k<=4;++k){
            cout<<"length "<<k<<" edges "<<g.size();
            while(true){
                size_t old=g.size();
                Graph(g).trim(g);
                if(k>1)t.lateral(g,k);
                if(old==g.size())break;
                cout<<" -> "<<g.size();
            }
            cout<<endl;
            if(k==4)classify(t,g);
            else if(k==1)g=t.pairs(g);
            else g=t.extend(g,k);
        }
    }
    cout<<"PASS\n";
}
