// lrat <cnf> <proof>: text LRAT, RUP additions with hints and deletions only. Anything else: REFUSED.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <string>
#include <unordered_map>
using namespace std;
[[noreturn]] static void no(const char*m,long long l){printf("REFUSED %s (line %lld)\n",m,l);exit(1);}
struct In{FILE*f;long long line=1;int c;char b[1<<16];size_t p=0,n=0;
 In(const char*s){f=fopen(s,"rb");if(!f)no("cannot open",0);c=get();}
 int get(){if(p==n){n=fread(b,1,sizeof b,f);p=0;if(!n)return EOF;}return (unsigned char)b[p++];}
 void adv(){if(c=='\n')line++;c=get();}
 void sp(){while(c==' '||c=='\t'||c=='\r')adv();}
 void ws(){while(c==' '||c=='\t'||c=='\r'||c=='\n')adv();}
 long long num(){sp();bool g=false;if(c=='-'){g=true;adv();}if(c<'0'||c>'9')no("number expected",line);
  long long v=0;while(c>='0'&&c<='9'){v=v*10+c-'0';if(v>(1LL<<52))no("number too big",line);adv();}
  if(c!=' '&&c!='\n'&&c!='\t'&&c!='\r'&&c!=EOF)no("bad character",line);return g?-v:v;}
 void eol(){sp();if(c!='\n'&&c!=EOF)no("end of line expected",line);if(c=='\n')adv();}
};
int main(int argc,char**argv){
 if(argc!=3)no("usage",0);
 unordered_map<long long,vector<int>> db;
 In f(argv[1]); f.ws(); while(f.c=='c'){while(f.c!='\n')f.adv();f.ws();}
 if(f.c!='p')no("header",f.line);f.adv();f.sp();for(char x:string("cnf")){if(f.c!=x)no("header",f.line);f.adv();}
 long long nv=f.num(),nc=f.num();f.eol();
 for(long long i=1;i<=nc;i++){f.ws();vector<int>c;for(;;){f.ws();long long l=f.num();if(!l)break;if(llabs(l)>nv)no("variable",f.line);c.push_back((int)l);}db[i]=c;}
 f.ws();if(f.c!=EOF)no("more clauses than the header says",f.line);
 vector<long long> t(2*nv+2,0);long long now=0,last=nc,adds=0;   // t[lit]==now : lit is true
 auto ix=[&](long long l){return l>0?2*l:-2*l+1;};
 In p(argv[2]);
 for(;;){p.ws();if(p.c==EOF)no("no empty clause",p.line);
  long long id=p.num();p.sp();
  if(p.c=='d'){p.adv();for(;;){long long k=p.num();if(!k)break;if(k<0||!db.erase(k))no("deletes unknown clause",p.line);}p.eol();continue;}
  if(id<=last)no("clause number not increasing",p.line);last=id;
  vector<int>c;now++;bool conf=false;
  for(;;){long long l=p.num();if(!l)break;if(llabs(l)>nv)no("new variable",p.line);c.push_back((int)l);
   if(t[ix(l)]==now)conf=true;/* tautology */ t[ix(-l)]=now;}
  for(;;){long long h=p.num();if(!h)break;if(h<0)no("step is not RUP",p.line);if(conf)continue;
   auto it=db.find(h);if(it==db.end())no("hint to unknown clause",p.line);
   int u=0,k=0;for(int l:it->second){if(t[ix(-l)]==now)continue;if(l!=u){k++;u=l;}}
   if(k==0)conf=true;else if(k==1)t[ix(u)]=now;else no("hint clause is not unit",p.line);}
  p.eol();if(!conf)no("no conflict",p.line);
  adds++;if(c.empty()){printf("ACCEPTED %lld clauses added\n",adds);return 0;}
  db[id]=move(c);}
}
