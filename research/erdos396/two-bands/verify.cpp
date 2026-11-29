#include <algorithm>
#include <array>
#include <iostream>
#include <string>
#include <vector>
using I=__int128_t;
using Point=std::array<int,5>;
Point weight{},degree{},state{},witness{};
std::array<int,6> stride{};
std::array<std::vector<I>,5> scratch;
I best=0;
long long states=0,scale;
std::string decimal(I value){
    if(value<0)return "-"+decimal(-value);
    if(value<10)return std::string(1,char('0'+value));
    return decimal(value/10)+char('0'+value%10);
}
void evaluate(int dimension,int capacity,int total,const I *coefficients){
    int size=stride[dimension],block=stride[dimension+1];
    I *current=scratch[dimension].data();
    std::copy(coefficients,coefficients+size,current);
    if(dimension==4){
        I v=current[0],d1=current[1],d2=current[2],d3=current[3];
        for(int y=0;y<=std::min(19,capacity/weight[4]);++y){
            state[4]=y;
            I diff=v-(total+y==0?scale:0);++states;
            if(diff>best){best=diff;witness=state;}
            v+=d1;d1+=d2;d2+=d3;
        }
        return;
    }
    for(int y=0,remaining=capacity;remaining>=0;++y,remaining-=weight[dimension]){
        state[dimension]=y;
        evaluate(dimension+1,remaining,total+y,current);
        // Forward differences in the binomial basis at the next integer.
        for(int i=0;i<size-block;++i)current[i]+=current[i+block];
    }
}
int main(){
    std::ios::sync_with_stdio(false);
    int cap,n;std::cin>>cap;
    for(int &w:weight)std::cin>>w;
    std::cin>>n>>scale;
    std::vector<std::pair<Point,long long>> terms;
    for(int j=0;j<n;++j){
        Point e;long long c;
        for(int i=0;i<5;++i){std::cin>>e[i];degree[i]=std::max(degree[i],e[i]);}
        std::cin>>c;terms.push_back({e,c});
    }
    if(degree[4]>3)return 2;
    degree[4]=3;stride[5]=1;
    for(int i=4;i>=0;--i){stride[i]=stride[i+1]*(degree[i]+1);scratch[i].resize(stride[i]);}
    std::vector<I> coefficients(stride[0]);
    for(auto &[e,c]:terms){
        int index=0;for(int j=0;j<5;++j)index+=e[j]*stride[j+1];
        coefficients[index]+=c;
    }
    evaluate(0,cap,0,coefficients.data());
    std::cout<<decimal(best)<<' '<<states;
    for(int x:witness)std::cout<<' '<<x;
    std::cout<<'\n';
}
