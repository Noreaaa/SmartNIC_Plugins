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
unsigned int ap_apatb_inStrm_V_data_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_inStrm_V_data_V_V_size_Reader("../tv/stream_size/stream_size_in_inStrm_V_data_V.dat");
unsigned int ap_apatb_inStrm_V_keep_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_inStrm_V_keep_V_V_size_Reader("../tv/stream_size/stream_size_in_inStrm_V_keep_V.dat");
unsigned int ap_apatb_inStrm_V_strb_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_inStrm_V_strb_V_V_size_Reader("../tv/stream_size/stream_size_in_inStrm_V_strb_V.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_in_.dat");
unsigned int ap_apatb_inStrm_V_last_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_inStrm_V_last_V_V_size_Reader("../tv/stream_size/stream_size_in_inStrm_V_last_V.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_in_.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_in_.dat");
unsigned int ap_apatb_outStrm_V_data_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_outStrm_V_data_V_V_size_Reader("../tv/stream_size/stream_size_out_outStrm_V_data_V.dat");
unsigned int ap_apatb_outStrm_V_keep_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_outStrm_V_keep_V_V_size_Reader("../tv/stream_size/stream_size_out_outStrm_V_keep_V.dat");
unsigned int ap_apatb_outStrm_V_strb_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_outStrm_V_strb_V_V_size_Reader("../tv/stream_size/stream_size_out_outStrm_V_strb_V.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_out_.dat");
unsigned int ap_apatb_outStrm_V_last_V_V_cap_bc;
static AESL_RUNTIME_BC __xlx_outStrm_V_last_V_V_size_Reader("../tv/stream_size/stream_size_out_outStrm_V_last_V.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_out_.dat");
unsigned int ap_apatb__V_cap_bc;
static AESL_RUNTIME_BC __xlx__V_size_Reader("../tv/stream_size/stream_size_out_.dat");
struct __cosim_s40__ { char data[64]; };
extern "C" void pkt_fwd(short*, short*, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, , volatile void *, , , volatile void *, volatile void *, volatile void *, , volatile void *, , );
extern "C" void apatb_pkt_fwd_hw(volatile void * __xlx_apatb_param_table, volatile void * __xlx_apatb_param_udpDestPort, volatile void * __xlx_apatb_param_latch_0, volatile void * __xlx_apatb_param_latch_1, volatile void * __xlx_apatb_param_latch_2, volatile void * __xlx_apatb_param_latch_3, volatile void * __xlx_apatb_param_latch_4, volatile void * __xlx_apatb_param_latch_5, volatile void * __xlx_apatb_param_latch_6, volatile void * __xlx_apatb_param_latch_7, volatile void * __xlx_apatb_param_latch_8, volatile void * __xlx_apatb_param_latch_9, volatile void * __xlx_apatb_param_latch_10, volatile void * __xlx_apatb_param_latch_11, volatile void * __xlx_apatb_param_latch_12, volatile void * __xlx_apatb_param_latch_13, volatile void * __xlx_apatb_param_latch_14, volatile void * __xlx_apatb_param_latch_15, volatile void * __xlx_apatb_param_inStrm_V_data_V, volatile void * __xlx_apatb_param_inStrm_V_keep_V, volatile void * __xlx_apatb_param_inStrm_V_strb_V, volatile void * __xlx_apatb_param_inStrm_V_last_V, volatile void * __xlx_apatb_param_outStrm_V_data_V, volatile void * __xlx_apatb_param_outStrm_V_keep_V, volatile void * __xlx_apatb_param_outStrm_V_strb_V, volatile void * __xlx_apatb_param_outStrm_V_last_V) {
  // Collect __xlx_table__tmp_vec
  vector<sc_bv<16> >__xlx_table__tmp_vec;
  for (int j = 0, e = 256; j != e; ++j) {
    sc_bv<16> _xlx_tmp_sc;
    _xlx_tmp_sc.range(7, 0) = ((char*)__xlx_apatb_param_table)[j*2+0];
    _xlx_tmp_sc.range(15, 8) = ((char*)__xlx_apatb_param_table)[j*2+1];
    __xlx_table__tmp_vec.push_back(_xlx_tmp_sc);
  }
  int __xlx_size_param_table = 256;
  int __xlx_offset_param_table = 0;
  int __xlx_offset_byte_param_table = 0*2;
  short* __xlx_table__input_buffer= new short[__xlx_table__tmp_vec.size()];
  for (int i = 0; i < __xlx_table__tmp_vec.size(); ++i) {
    __xlx_table__input_buffer[i] = __xlx_table__tmp_vec[i].range(15, 0).to_uint64();
  }
  // Collect __xlx_udpDestPort__tmp_vec
  vector<sc_bv<16> >__xlx_udpDestPort__tmp_vec;
  for (int j = 0, e = 4; j != e; ++j) {
    sc_bv<16> _xlx_tmp_sc;
    _xlx_tmp_sc.range(7, 0) = ((char*)__xlx_apatb_param_udpDestPort)[j*2+0];
    _xlx_tmp_sc.range(15, 8) = ((char*)__xlx_apatb_param_udpDestPort)[j*2+1];
    __xlx_udpDestPort__tmp_vec.push_back(_xlx_tmp_sc);
  }
  int __xlx_size_param_udpDestPort = 4;
  int __xlx_offset_param_udpDestPort = 0;
  int __xlx_offset_byte_param_udpDestPort = 0*2;
  short* __xlx_udpDestPort__input_buffer= new short[__xlx_udpDestPort__tmp_vec.size()];
  for (int i = 0; i < __xlx_udpDestPort__tmp_vec.size(); ++i) {
    __xlx_udpDestPort__input_buffer[i] = __xlx_udpDestPort__tmp_vec[i].range(15, 0).to_uint64();
  }
  // collect __xlx_inStrm_V_data_V_tmp_vec
  unsigned __xlx_inStrm_V_data_V_V_tmp_Count = 0;
  unsigned __xlx_inStrm_V_data_V_V_read_Size = __xlx_inStrm_V_data_V_V_size_Reader.read_size();
  vector<__cosim_s40__> __xlx_inStrm_V_data_V_tmp_vec;
  while (!((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->empty() && __xlx_inStrm_V_data_V_V_tmp_Count < __xlx_inStrm_V_data_V_V_read_Size) {
    __xlx_inStrm_V_data_V_tmp_vec.push_back(((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->read());
    __xlx_inStrm_V_data_V_V_tmp_Count++;
  }
  ap_apatb_inStrm_V_data_V_V_cap_bc = __xlx_inStrm_V_data_V_tmp_vec.size();
  // store input buffer
  __cosim_s40__* __xlx_inStrm_V_data_V_input_buffer= new __cosim_s40__[__xlx_inStrm_V_data_V_tmp_vec.size()];
  for (int i = 0; i < __xlx_inStrm_V_data_V_tmp_vec.size(); ++i) {
    __xlx_inStrm_V_data_V_input_buffer[i] = __xlx_inStrm_V_data_V_tmp_vec[i];
  }
  // collect __xlx_inStrm_V_keep_V_tmp_vec
  unsigned __xlx_inStrm_V_keep_V_V_tmp_Count = 0;
  unsigned __xlx_inStrm_V_keep_V_V_read_Size = __xlx_inStrm_V_keep_V_V_size_Reader.read_size();
  vector<long long> __xlx_inStrm_V_keep_V_tmp_vec;
  while (!((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->empty() && __xlx_inStrm_V_keep_V_V_tmp_Count < __xlx_inStrm_V_keep_V_V_read_Size) {
    __xlx_inStrm_V_keep_V_tmp_vec.push_back(((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->read());
    __xlx_inStrm_V_keep_V_V_tmp_Count++;
  }
  ap_apatb_inStrm_V_keep_V_V_cap_bc = __xlx_inStrm_V_keep_V_tmp_vec.size();
  // store input buffer
  long long* __xlx_inStrm_V_keep_V_input_buffer= new long long[__xlx_inStrm_V_keep_V_tmp_vec.size()];
  for (int i = 0; i < __xlx_inStrm_V_keep_V_tmp_vec.size(); ++i) {
    __xlx_inStrm_V_keep_V_input_buffer[i] = __xlx_inStrm_V_keep_V_tmp_vec[i];
  }
  // collect __xlx_inStrm_V_strb_V_tmp_vec
  unsigned __xlx_inStrm_V_strb_V_V_tmp_Count = 0;
  unsigned __xlx_inStrm_V_strb_V_V_read_Size = __xlx_inStrm_V_strb_V_V_size_Reader.read_size();
  vector<long long> __xlx_inStrm_V_strb_V_tmp_vec;
  while (!((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->empty() && __xlx_inStrm_V_strb_V_V_tmp_Count < __xlx_inStrm_V_strb_V_V_read_Size) {
    __xlx_inStrm_V_strb_V_tmp_vec.push_back(((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->read());
    __xlx_inStrm_V_strb_V_V_tmp_Count++;
  }
  ap_apatb_inStrm_V_strb_V_V_cap_bc = __xlx_inStrm_V_strb_V_tmp_vec.size();
  // store input buffer
  long long* __xlx_inStrm_V_strb_V_input_buffer= new long long[__xlx_inStrm_V_strb_V_tmp_vec.size()];
  for (int i = 0; i < __xlx_inStrm_V_strb_V_tmp_vec.size(); ++i) {
    __xlx_inStrm_V_strb_V_input_buffer[i] = __xlx_inStrm_V_strb_V_tmp_vec[i];
  }
  // collect __xlx_inStrm_V_last_V_tmp_vec
  unsigned __xlx_inStrm_V_last_V_V_tmp_Count = 0;
  unsigned __xlx_inStrm_V_last_V_V_read_Size = __xlx_inStrm_V_last_V_V_size_Reader.read_size();
  vector<char> __xlx_inStrm_V_last_V_tmp_vec;
  while (!((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->empty() && __xlx_inStrm_V_last_V_V_tmp_Count < __xlx_inStrm_V_last_V_V_read_Size) {
    __xlx_inStrm_V_last_V_tmp_vec.push_back(((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->read());
    __xlx_inStrm_V_last_V_V_tmp_Count++;
  }
  ap_apatb_inStrm_V_last_V_V_cap_bc = __xlx_inStrm_V_last_V_tmp_vec.size();
  // store input buffer
  char* __xlx_inStrm_V_last_V_input_buffer= new char[__xlx_inStrm_V_last_V_tmp_vec.size()];
  for (int i = 0; i < __xlx_inStrm_V_last_V_tmp_vec.size(); ++i) {
    __xlx_inStrm_V_last_V_input_buffer[i] = __xlx_inStrm_V_last_V_tmp_vec[i];
  }
  //Create input buffer for outStrm_V_data_V
  ap_apatb_outStrm_V_data_V_V_cap_bc = __xlx_outStrm_V_data_V_V_size_Reader.read_size();
  __cosim_s40__* __xlx_outStrm_V_data_V_input_buffer= new __cosim_s40__[ap_apatb_outStrm_V_data_V_V_cap_bc];
  //Create input buffer for outStrm_V_keep_V
  ap_apatb_outStrm_V_keep_V_V_cap_bc = __xlx_outStrm_V_keep_V_V_size_Reader.read_size();
  long long* __xlx_outStrm_V_keep_V_input_buffer= new long long[ap_apatb_outStrm_V_keep_V_V_cap_bc];
  //Create input buffer for outStrm_V_strb_V
  ap_apatb_outStrm_V_strb_V_V_cap_bc = __xlx_outStrm_V_strb_V_V_size_Reader.read_size();
  long long* __xlx_outStrm_V_strb_V_input_buffer= new long long[ap_apatb_outStrm_V_strb_V_V_cap_bc];
  //Create input buffer for outStrm_V_last_V
  ap_apatb_outStrm_V_last_V_V_cap_bc = __xlx_outStrm_V_last_V_V_size_Reader.read_size();
  char* __xlx_outStrm_V_last_V_input_buffer= new char[ap_apatb_outStrm_V_last_V_V_cap_bc];
  // DUT call
  pkt_fwd(__xlx_table__input_buffer, __xlx_udpDestPort__input_buffer, __xlx_apatb_param_latch_0, __xlx_apatb_param_latch_1, __xlx_apatb_param_latch_2, __xlx_apatb_param_latch_3, __xlx_apatb_param_latch_4, __xlx_apatb_param_latch_5, __xlx_apatb_param_latch_6, __xlx_apatb_param_latch_7, __xlx_apatb_param_latch_8, __xlx_apatb_param_latch_9, __xlx_apatb_param_latch_10, __xlx_apatb_param_latch_11, __xlx_apatb_param_latch_12, __xlx_apatb_param_latch_13, __xlx_apatb_param_latch_14, __xlx_apatb_param_latch_15, __xlx_inStrm_V_data_V_input_buffer, __xlx_inStrm_V_keep_V_input_buffer, __xlx_inStrm_V_strb_V_input_buffer, __xlx_inStrm_V_last_V_input_buffer, __xlx_outStrm_V_data_V_input_buffer, __xlx_outStrm_V_keep_V_input_buffer, __xlx_outStrm_V_strb_V_input_buffer, __xlx_outStrm_V_last_V_input_buffer);
// print __xlx_apatb_param_table
  sc_bv<16>*__xlx_table_output_buffer = new sc_bv<16>[__xlx_size_param_table];
  for (int i = 0; i < __xlx_size_param_table; ++i) {
    __xlx_table_output_buffer[i] = __xlx_table__input_buffer[i+__xlx_offset_param_table];
  }
  for (int i = 0; i < __xlx_size_param_table; ++i) {
    ((char*)__xlx_apatb_param_table)[i*2+0] = __xlx_table_output_buffer[i].range(7, 0).to_uint();
    ((char*)__xlx_apatb_param_table)[i*2+1] = __xlx_table_output_buffer[i].range(15, 8).to_uint();
  }
// print __xlx_apatb_param_udpDestPort
  sc_bv<16>*__xlx_udpDestPort_output_buffer = new sc_bv<16>[__xlx_size_param_udpDestPort];
  for (int i = 0; i < __xlx_size_param_udpDestPort; ++i) {
    __xlx_udpDestPort_output_buffer[i] = __xlx_udpDestPort__input_buffer[i+__xlx_offset_param_udpDestPort];
  }
  for (int i = 0; i < __xlx_size_param_udpDestPort; ++i) {
    ((char*)__xlx_apatb_param_udpDestPort)[i*2+0] = __xlx_udpDestPort_output_buffer[i].range(7, 0).to_uint();
    ((char*)__xlx_apatb_param_udpDestPort)[i*2+1] = __xlx_udpDestPort_output_buffer[i].range(15, 8).to_uint();
  }
  for (unsigned i = 0; i <ap_apatb_outStrm_V_data_V_V_cap_bc; ++i)
    ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->write(__xlx_outStrm_V_data_V_input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb_outStrm_V_keep_V_V_cap_bc; ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_keep_V)->write(__xlx_outStrm_V_keep_V_input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb_outStrm_V_strb_V_V_cap_bc; ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_strb_V)->write(__xlx_outStrm_V_strb_V_input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb__V_cap_bc; ++i)
    ((hls::stream<char>*)__xlx_apatb_param_)->write(__xlx__input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb_outStrm_V_last_V_V_cap_bc; ++i)
    ((hls::stream<char>*)__xlx_apatb_param_outStrm_V_last_V)->write(__xlx_outStrm_V_last_V_input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb__V_cap_bc; ++i)
    ((hls::stream<char>*)__xlx_apatb_param_)->write(__xlx__input_buffer[i]);
  for (unsigned i = 0; i <ap_apatb__V_cap_bc; ++i)
    ((hls::stream<char>*)__xlx_apatb_param_)->write(__xlx__input_buffer[i]);
}
