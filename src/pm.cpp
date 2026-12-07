#include <cstdlib>
#include <iostream>
#include <string>
#include <unistd.h>
namespace {
constexpr const char* VERSION="0.2.0";
std::string q(const std::string& s){std::string r="'";for(char c:s){if(c=='\'')r+="'\\''";else r+=c;}return r+"'";}
bool has(const char* n){const char* p=getenv("PATH");if(!p)return false;std::string a(p);size_t b=0;while(b<=a.size()){auto e=a.find(':',b);std::string d=a.substr(b,e==std::string::npos?e:e-b);if(d.empty())d=".";if(access((d+"/"+n).c_str(),X_OK)==0)return true;if(e==std::string::npos)break;b=e+1;}return false;}
int run(const std::string& s){return std::system(s.c_str());}
std::string priv(){return geteuid()==0||getenv("PREFIX")? "":(has("sudo")?"sudo ":"");}
std::string manager(){return has("pkg")?"pkg":(has("apt-get")?"apt":"");}
void head(){std::cout<<"PM "<<VERSION<<" — C++ Package Manager\nCloud: System Package Repository\n\n";}
void usage(){head();std::cout<<"pm install <package> | remove <package> | search <name> | info <package> | list | version\n";}
int install(const std::string& n){auto m=manager();if(m.empty()){std::cerr<<"[error] pkg/apt-get not found\n";return 1;}head();std::cout<<"[install] "<<n<<"\n";int r=run((m=="pkg"?"pkg install -y ":priv()+"apt-get install -y ")+q(n));std::cout<<(r==0?"[success] Installed: ":"[error] Install failed: ")<<n<<"\n";return r?1:0;}
int remove_pkg(const std::string& n){auto m=manager();if(m.empty()){std::cerr<<"[error] pkg/apt-get not found\n";return 1;}head();std::cout<<"[remove] "<<n<<"\n";int r=run((m=="pkg"?"pkg uninstall -y ":priv()+"apt-get remove -y ")+q(n));std::cout<<(r==0?"[success] Removed: ":"[error] Remove failed: ")<<n<<"\n";return r?1:0;}
int search_pkg(const std::string& n){head();if(has("pkg"))return run("pkg search "+q(n));if(has("apt-cache"))return run("apt-cache search "+q(n));std::cerr<<"[error] search tool not found\n";return 1;}
int info_pkg(const std::string& n){head();int r=has("apt-cache")?run("apt-cache show "+q(n)):run("apt show "+q(n));if(has("dpkg")){std::cout<<"\n[installed files]\n";run("dpkg -L "+q(n));}return r?1:0;}
int list_pkg(){head();if(!has("dpkg-query")){std::cerr<<"[error] dpkg-query not found\n";return 1;}return run("dpkg-query -W");}
}
int main(int argc,char** argv){if(argc<2){usage();return 0;}std::string c=argv[1];if(c=="help"||c=="--help"||c=="-h"){usage();return 0;}if(c=="version"||c=="--version"||c=="-v"){std::cout<<"PM "<<VERSION<<" (C++)\n";return 0;}if(c=="list"||c=="installed")return list_pkg();if(argc<3){usage();return 2;}std::string n=argv[2];if(c=="install"||c=="i")return install(n);if(c=="remove"||c=="uninstall")return remove_pkg(n);if(c=="search"||c=="find")return search_pkg(n);if(c=="info"||c=="show")return info_pkg(n);usage();return 2;}
