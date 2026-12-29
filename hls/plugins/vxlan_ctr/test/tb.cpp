#include "../hls/vxlan_ctr_send.cpp"
#include "../hls/vxlan_ctr_rec.cpp"
#include <fstream>
#include <iostream>
#include <string>
#include <cstdlib>
using namespace std;

static bool check(bool tx,const string& src,const string& target,int row) {
    Axis input,output;
    for(size_t pos=0;pos<src.size();pos+=128) {
        int n=min<size_t>(64,(src.size()-pos)/2);
        Beat w=beat(0,n,pos+2*n==src.size());
        for(int j=0;j<n;j++) w.data.range(8*j+7,8*j)=strtoul(src.substr(pos+2*j,2).c_str(),0,16);
        input.write(w);
    }
    (tx?vxlan_ctr_send:vxlan_ctr_rec)(input,output,Block("000102030405060708090a0b0c0d0e0f",16),
        0x0102030405060708ULL,0x112233445566ULL,0xaabbccddeeffULL,0xc0000201,0xc0000202,0x123456);
    if(!input.empty()) return false;
    for(size_t pos=0;pos<target.size();pos+=128) {
        if(output.empty()) return false;
        Beat w=output.read();
        int n=min<size_t>(64,(target.size()-pos)/2);
        if(w.keep!=(~ap_uint<64>(0)>>(64-n)) || w.strb!=w.keep || bool(w.last)!=(pos+2*n==target.size())) return false;
        for(int j=0;j<n;j++) {
            int v=strtoul(target.substr(pos+2*j,2).c_str(),0,16);
            if(w.data.range(8*j+7,8*j)!=v) {
                cerr<<"row "<<row<<" tx="<<tx<<" byte "<<pos/2+j<<" expected "<<v<<" got "<<w.data.range(8*j+7,8*j)<<endl;
                return false;
            }
        }
    }
    return output.empty();
}
int main(){
    ifstream f("frames.txt");
    string action,plain,wire;
    int row=0;
    while(f>>action>>plain>>wire) {
        ++row;
        if(action!="rx" && !check(true,plain,action=="both"?wire:plain,row)) return 1;
        if(!check(false,action=="both"?wire:plain,plain,row)) return 2;
    }
    cout<<"Checked "<<row<<" vector rows"<<endl;
    return row==161?0:3;
}
