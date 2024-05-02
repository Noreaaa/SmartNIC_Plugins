#include <systemc>
#include <vector>
#include <iostream>
#include "hls_stream.h"
#include "ap_int.h"
#include "ap_fixed.h"
using namespace std;
using namespace sc_dt;
class AESL_RUNTIME_BC {
  public:
    AESL_RUNTIME_BC(const char* name) {
      file_token.open( name);
      if (!file_token.good()) {
        cout << "Failed to open tv file " << name << endl;
        exit (1);
      }
      file_token >> mName;//[[[runtime]]]
    }
    ~AESL_RUNTIME_BC() {
      file_token.close();
    }
    int read_size () {
      int size = 0;
      file_token >> mName;//[[transaction]]
      file_token >> mName;//transaction number
      file_token >> mName;//pop_size
      size = atoi(mName.c_str());
      file_token >> mName;//[[/transaction]]
      return size;
    }
  public:
    fstream file_token;
    string mName;
};
unsigned int ap_apatb_outStrm_V_cap_bc;
static AESL_RUNTIME_BC __xlx_outStrm_V_size_Reader("../tv/stream_size/stream_size_out_outStrm_V.dat");
struct __cosim_s10__ { char data[16]; };
extern "C" void wrapper(__cosim_s10__*, __cosim_s10__*, __cosim_s10__*, __cosim_s10__*, volatile void *, __cosim_s10__*);
extern "C" void apatb_wrapper_hw(__cosim_s10__* __xlx_apatb_param_intext, __cosim_s10__* __xlx_apatb_param_hashsubkey, __cosim_s10__* __xlx_apatb_param_key, __cosim_s10__* __xlx_apatb_param_j_0, volatile void * __xlx_apatb_param_tag, volatile void * __xlx_apatb_param_outStrm) {
  //Create input buffer for outStrm
  ap_apatb_outStrm_V_cap_bc = __xlx_outStrm_V_size_Reader.read_size();
  __cosim_s10__* __xlx_outStrm_input_buffer= new __cosim_s10__[ap_apatb_outStrm_V_cap_bc];
  // DUT call
  wrapper(__xlx_apatb_param_intext, __xlx_apatb_param_hashsubkey, __xlx_apatb_param_key, __xlx_apatb_param_j_0, __xlx_apatb_param_tag, __xlx_outStrm_input_buffer);
  for (unsigned i = 0; i <ap_apatb_outStrm_V_cap_bc; ++i)
    ((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->write(__xlx_outStrm_input_buffer[i]);
}
