#include <systemc>
#include <iostream>
#include <cstdlib>
#include <cstddef>
#include <stdint.h>
#include "SysCFileHandler.h"
#include "ap_int.h"
#include "ap_fixed.h"
#include <complex>
#include <stdbool.h>
#include "autopilot_cbe.h"
#include "hls_stream.h"
#include "hls_half.h"
#include "hls_signal_handler.h"

using namespace std;
using namespace sc_core;
using namespace sc_dt;

// wrapc file define:
#define AUTOTB_TVIN_table "../tv/cdatafile/c.pkt_fwd.autotvin_table_r.dat"
#define AUTOTB_TVOUT_table "../tv/cdatafile/c.pkt_fwd.autotvout_table_r.dat"
// wrapc file define:
#define AUTOTB_TVIN_udpDestPort "../tv/cdatafile/c.pkt_fwd.autotvin_udpDestPort.dat"
#define AUTOTB_TVOUT_udpDestPort "../tv/cdatafile/c.pkt_fwd.autotvout_udpDestPort.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_0 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_0.dat"
#define AUTOTB_TVOUT_latch_0 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_0.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_1 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_1.dat"
#define AUTOTB_TVOUT_latch_1 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_1.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_2 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_2.dat"
#define AUTOTB_TVOUT_latch_2 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_2.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_3 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_3.dat"
#define AUTOTB_TVOUT_latch_3 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_3.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_4 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_4.dat"
#define AUTOTB_TVOUT_latch_4 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_4.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_5 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_5.dat"
#define AUTOTB_TVOUT_latch_5 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_5.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_6 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_6.dat"
#define AUTOTB_TVOUT_latch_6 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_6.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_7 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_7.dat"
#define AUTOTB_TVOUT_latch_7 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_7.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_8 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_8.dat"
#define AUTOTB_TVOUT_latch_8 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_8.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_9 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_9.dat"
#define AUTOTB_TVOUT_latch_9 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_9.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_10 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_10.dat"
#define AUTOTB_TVOUT_latch_10 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_10.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_11 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_11.dat"
#define AUTOTB_TVOUT_latch_11 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_11.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_12 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_12.dat"
#define AUTOTB_TVOUT_latch_12 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_12.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_13 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_13.dat"
#define AUTOTB_TVOUT_latch_13 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_13.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_14 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_14.dat"
#define AUTOTB_TVOUT_latch_14 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_14.dat"
// wrapc file define:
#define AUTOTB_TVIN_latch_15 "../tv/cdatafile/c.pkt_fwd.autotvin_latch_15.dat"
#define AUTOTB_TVOUT_latch_15 "../tv/cdatafile/c.pkt_fwd.autotvout_latch_15.dat"
// wrapc file define:
#define AUTOTB_TVIN_inStrm_V_data_V "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_data_V.dat"
#define AUTOTB_TVOUT_inStrm_V_data_V "../tv/cdatafile/c.pkt_fwd.autotvout_inStrm_V_data_V.dat"
#define AUTOTB_TVIN_inStrm_V_keep_V "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_keep_V.dat"
#define AUTOTB_TVOUT_inStrm_V_keep_V "../tv/cdatafile/c.pkt_fwd.autotvout_inStrm_V_keep_V.dat"
#define AUTOTB_TVIN_inStrm_V_strb_V "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_strb_V.dat"
#define AUTOTB_TVOUT_inStrm_V_strb_V "../tv/cdatafile/c.pkt_fwd.autotvout_inStrm_V_strb_V.dat"
#define AUTOTB_TVIN_inStrm_V_last_V "../tv/cdatafile/c.pkt_fwd.autotvin_inStrm_V_last_V.dat"
#define AUTOTB_TVOUT_inStrm_V_last_V "../tv/cdatafile/c.pkt_fwd.autotvout_inStrm_V_last_V.dat"
#define WRAPC_STREAM_SIZE_IN_inStrm_V_data_V "../tv/stream_size/stream_size_in_inStrm_V_data_V.dat"
#define WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V "../tv/stream_size/stream_ingress_status_inStrm_V_data_V.dat"
#define WRAPC_STREAM_SIZE_IN_inStrm_V_keep_V "../tv/stream_size/stream_size_in_inStrm_V_keep_V.dat"
#define WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V "../tv/stream_size/stream_ingress_status_inStrm_V_keep_V.dat"
#define WRAPC_STREAM_SIZE_IN_inStrm_V_strb_V "../tv/stream_size/stream_size_in_inStrm_V_strb_V.dat"
#define WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V "../tv/stream_size/stream_ingress_status_inStrm_V_strb_V.dat"
#define WRAPC_STREAM_SIZE_IN_inStrm_V_last_V "../tv/stream_size/stream_size_in_inStrm_V_last_V.dat"
#define WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V "../tv/stream_size/stream_ingress_status_inStrm_V_last_V.dat"
// wrapc file define:
#define AUTOTB_TVIN_outStrm_V_data_V "../tv/cdatafile/c.pkt_fwd.autotvin_outStrm_V_data_V.dat"
#define AUTOTB_TVOUT_outStrm_V_data_V "../tv/cdatafile/c.pkt_fwd.autotvout_outStrm_V_data_V.dat"
#define AUTOTB_TVIN_outStrm_V_keep_V "../tv/cdatafile/c.pkt_fwd.autotvin_outStrm_V_keep_V.dat"
#define AUTOTB_TVOUT_outStrm_V_keep_V "../tv/cdatafile/c.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
#define AUTOTB_TVIN_outStrm_V_strb_V "../tv/cdatafile/c.pkt_fwd.autotvin_outStrm_V_strb_V.dat"
#define AUTOTB_TVOUT_outStrm_V_strb_V "../tv/cdatafile/c.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
#define AUTOTB_TVIN_outStrm_V_last_V "../tv/cdatafile/c.pkt_fwd.autotvin_outStrm_V_last_V.dat"
#define AUTOTB_TVOUT_outStrm_V_last_V "../tv/cdatafile/c.pkt_fwd.autotvout_outStrm_V_last_V.dat"
#define WRAPC_STREAM_SIZE_OUT_outStrm_V_data_V "../tv/stream_size/stream_size_out_outStrm_V_data_V.dat"
#define WRAPC_STREAM_EGRESS_STATUS_outStrm_V_data_V "../tv/stream_size/stream_egress_status_outStrm_V_data_V.dat"
#define WRAPC_STREAM_SIZE_OUT_outStrm_V_keep_V "../tv/stream_size/stream_size_out_outStrm_V_keep_V.dat"
#define WRAPC_STREAM_EGRESS_STATUS_outStrm_V_keep_V "../tv/stream_size/stream_egress_status_outStrm_V_keep_V.dat"
#define WRAPC_STREAM_SIZE_OUT_outStrm_V_strb_V "../tv/stream_size/stream_size_out_outStrm_V_strb_V.dat"
#define WRAPC_STREAM_EGRESS_STATUS_outStrm_V_strb_V "../tv/stream_size/stream_egress_status_outStrm_V_strb_V.dat"
#define WRAPC_STREAM_SIZE_OUT_outStrm_V_last_V "../tv/stream_size/stream_size_out_outStrm_V_last_V.dat"
#define WRAPC_STREAM_EGRESS_STATUS_outStrm_V_last_V "../tv/stream_size/stream_egress_status_outStrm_V_last_V.dat"

#define INTER_TCL "../tv/cdatafile/ref.tcl"

// tvout file define:
#define AUTOTB_TVOUT_PC_table "../tv/rtldatafile/rtl.pkt_fwd.autotvout_table_r.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_udpDestPort "../tv/rtldatafile/rtl.pkt_fwd.autotvout_udpDestPort.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_0 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_0.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_1 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_1.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_2 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_2.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_3 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_3.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_4 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_4.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_5 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_5.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_6 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_6.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_7 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_7.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_8 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_8.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_9 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_9.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_10 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_10.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_11 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_11.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_12 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_12.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_13 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_13.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_14 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_14.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_latch_15 "../tv/rtldatafile/rtl.pkt_fwd.autotvout_latch_15.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_inStrm_V_data_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_inStrm_V_data_V.dat"
#define AUTOTB_TVOUT_PC_inStrm_V_keep_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_inStrm_V_keep_V.dat"
#define AUTOTB_TVOUT_PC_inStrm_V_strb_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_inStrm_V_strb_V.dat"
#define AUTOTB_TVOUT_PC_inStrm_V_last_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_inStrm_V_last_V.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_outStrm_V_data_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_data_V.dat"
#define AUTOTB_TVOUT_PC_outStrm_V_keep_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_keep_V.dat"
#define AUTOTB_TVOUT_PC_outStrm_V_strb_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_strb_V.dat"
#define AUTOTB_TVOUT_PC_outStrm_V_last_V "../tv/rtldatafile/rtl.pkt_fwd.autotvout_outStrm_V_last_V.dat"

class INTER_TCL_FILE {
  public:
INTER_TCL_FILE(const char* name) {
  mName = name; 
  table_depth = 0;
  udpDestPort_depth = 0;
  latch_0_depth = 0;
  latch_1_depth = 0;
  latch_2_depth = 0;
  latch_3_depth = 0;
  latch_4_depth = 0;
  latch_5_depth = 0;
  latch_6_depth = 0;
  latch_7_depth = 0;
  latch_8_depth = 0;
  latch_9_depth = 0;
  latch_10_depth = 0;
  latch_11_depth = 0;
  latch_12_depth = 0;
  latch_13_depth = 0;
  latch_14_depth = 0;
  latch_15_depth = 0;
  inStrm_V_data_V_depth = 0;
  inStrm_V_keep_V_depth = 0;
  inStrm_V_strb_V_depth = 0;
  inStrm_V_last_V_depth = 0;
  outStrm_V_data_V_depth = 0;
  outStrm_V_keep_V_depth = 0;
  outStrm_V_strb_V_depth = 0;
  outStrm_V_last_V_depth = 0;
  trans_num =0;
}
~INTER_TCL_FILE() {
  mFile.open(mName);
  if (!mFile.good()) {
    cout << "Failed to open file ref.tcl" << endl;
    exit (1); 
  }
  string total_list = get_depth_list();
  mFile << "set depth_list {\n";
  mFile << total_list;
  mFile << "}\n";
  mFile << "set trans_num "<<trans_num<<endl;
  mFile.close();
}
string get_depth_list () {
  stringstream total_list;
  total_list << "{table_r " << table_depth << "}\n";
  total_list << "{udpDestPort " << udpDestPort_depth << "}\n";
  total_list << "{latch_0 " << latch_0_depth << "}\n";
  total_list << "{latch_1 " << latch_1_depth << "}\n";
  total_list << "{latch_2 " << latch_2_depth << "}\n";
  total_list << "{latch_3 " << latch_3_depth << "}\n";
  total_list << "{latch_4 " << latch_4_depth << "}\n";
  total_list << "{latch_5 " << latch_5_depth << "}\n";
  total_list << "{latch_6 " << latch_6_depth << "}\n";
  total_list << "{latch_7 " << latch_7_depth << "}\n";
  total_list << "{latch_8 " << latch_8_depth << "}\n";
  total_list << "{latch_9 " << latch_9_depth << "}\n";
  total_list << "{latch_10 " << latch_10_depth << "}\n";
  total_list << "{latch_11 " << latch_11_depth << "}\n";
  total_list << "{latch_12 " << latch_12_depth << "}\n";
  total_list << "{latch_13 " << latch_13_depth << "}\n";
  total_list << "{latch_14 " << latch_14_depth << "}\n";
  total_list << "{latch_15 " << latch_15_depth << "}\n";
  total_list << "{inStrm_V_data_V " << inStrm_V_data_V_depth << "}\n";
  total_list << "{inStrm_V_keep_V " << inStrm_V_keep_V_depth << "}\n";
  total_list << "{inStrm_V_strb_V " << inStrm_V_strb_V_depth << "}\n";
  total_list << "{inStrm_V_last_V " << inStrm_V_last_V_depth << "}\n";
  total_list << "{outStrm_V_data_V " << outStrm_V_data_V_depth << "}\n";
  total_list << "{outStrm_V_keep_V " << outStrm_V_keep_V_depth << "}\n";
  total_list << "{outStrm_V_strb_V " << outStrm_V_strb_V_depth << "}\n";
  total_list << "{outStrm_V_last_V " << outStrm_V_last_V_depth << "}\n";
  return total_list.str();
}
void set_num (int num , int* class_num) {
  (*class_num) = (*class_num) > num ? (*class_num) : num;
}
void set_string(std::string list, std::string* class_list) {
  (*class_list) = list;
}
  public:
    int table_depth;
    int udpDestPort_depth;
    int latch_0_depth;
    int latch_1_depth;
    int latch_2_depth;
    int latch_3_depth;
    int latch_4_depth;
    int latch_5_depth;
    int latch_6_depth;
    int latch_7_depth;
    int latch_8_depth;
    int latch_9_depth;
    int latch_10_depth;
    int latch_11_depth;
    int latch_12_depth;
    int latch_13_depth;
    int latch_14_depth;
    int latch_15_depth;
    int inStrm_V_data_V_depth;
    int inStrm_V_keep_V_depth;
    int inStrm_V_strb_V_depth;
    int inStrm_V_last_V_depth;
    int outStrm_V_data_V_depth;
    int outStrm_V_keep_V_depth;
    int outStrm_V_strb_V_depth;
    int outStrm_V_last_V_depth;
    int trans_num;
  private:
    ofstream mFile;
    const char* mName;
};

static void RTLOutputCheckAndReplacement(std::string &AESL_token, std::string PortName) {
  bool no_x = false;
  bool err = false;

  no_x = false;
  // search and replace 'X' with '0' from the 3rd char of token
  while (!no_x) {
    size_t x_found = AESL_token.find('X', 0);
    if (x_found != string::npos) {
      if (!err) { 
        cerr << "WARNING: [SIM 212-201] RTL produces unknown value 'X' on port" 
             << PortName << ", possible cause: There are uninitialized variables in the C design."
             << endl; 
        err = true;
      }
      AESL_token.replace(x_found, 1, "0");
    } else
      no_x = true;
  }
  no_x = false;
  // search and replace 'x' with '0' from the 3rd char of token
  while (!no_x) {
    size_t x_found = AESL_token.find('x', 2);
    if (x_found != string::npos) {
      if (!err) { 
        cerr << "WARNING: [SIM 212-201] RTL produces unknown value 'x' on port" 
             << PortName << ", possible cause: There are uninitialized variables in the C design."
             << endl; 
        err = true;
      }
      AESL_token.replace(x_found, 1, "0");
    } else
      no_x = true;
  }
}
struct __cosim_s40__ { char data[64]; };
extern "C" void pkt_fwd_hw_stub_wrapper(volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *, volatile void *);

extern "C" void apatb_pkt_fwd_hw(volatile void * __xlx_apatb_param_table, volatile void * __xlx_apatb_param_udpDestPort, volatile void * __xlx_apatb_param_latch_0, volatile void * __xlx_apatb_param_latch_1, volatile void * __xlx_apatb_param_latch_2, volatile void * __xlx_apatb_param_latch_3, volatile void * __xlx_apatb_param_latch_4, volatile void * __xlx_apatb_param_latch_5, volatile void * __xlx_apatb_param_latch_6, volatile void * __xlx_apatb_param_latch_7, volatile void * __xlx_apatb_param_latch_8, volatile void * __xlx_apatb_param_latch_9, volatile void * __xlx_apatb_param_latch_10, volatile void * __xlx_apatb_param_latch_11, volatile void * __xlx_apatb_param_latch_12, volatile void * __xlx_apatb_param_latch_13, volatile void * __xlx_apatb_param_latch_14, volatile void * __xlx_apatb_param_latch_15, volatile void * __xlx_apatb_param_inStrm_V_data_V, volatile void * __xlx_apatb_param_inStrm_V_keep_V, volatile void * __xlx_apatb_param_inStrm_V_strb_V, volatile void * __xlx_apatb_param_inStrm_V_last_V, volatile void * __xlx_apatb_param_outStrm_V_data_V, volatile void * __xlx_apatb_param_outStrm_V_keep_V, volatile void * __xlx_apatb_param_outStrm_V_strb_V, volatile void * __xlx_apatb_param_outStrm_V_last_V) {
  refine_signal_handler();
  fstream wrapc_switch_file_token;
  wrapc_switch_file_token.open(".hls_cosim_wrapc_switch.log");
  int AESL_i;
  if (wrapc_switch_file_token.good())
  {

    CodeState = ENTER_WRAPC_PC;
    static unsigned AESL_transaction_pc = 0;
    string AESL_token;
    string AESL_num;{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_0);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_0_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_0");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_0_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_0)[0*4+0] = latch_0_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_0)[0*4+1] = latch_0_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_0)[0*4+2] = latch_0_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_0)[0*4+3] = latch_0_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_1);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_1_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_1");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_1_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_1)[0*4+0] = latch_1_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_1)[0*4+1] = latch_1_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_1)[0*4+2] = latch_1_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_1)[0*4+3] = latch_1_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_2);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_2_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_2");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_2_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_2)[0*4+0] = latch_2_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_2)[0*4+1] = latch_2_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_2)[0*4+2] = latch_2_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_2)[0*4+3] = latch_2_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_3);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_3_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_3");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_3_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_3)[0*4+0] = latch_3_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_3)[0*4+1] = latch_3_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_3)[0*4+2] = latch_3_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_3)[0*4+3] = latch_3_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_4);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_4_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_4");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_4_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_4)[0*4+0] = latch_4_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_4)[0*4+1] = latch_4_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_4)[0*4+2] = latch_4_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_4)[0*4+3] = latch_4_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_5);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_5_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_5");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_5_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_5)[0*4+0] = latch_5_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_5)[0*4+1] = latch_5_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_5)[0*4+2] = latch_5_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_5)[0*4+3] = latch_5_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_6);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_6_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_6");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_6_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_6)[0*4+0] = latch_6_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_6)[0*4+1] = latch_6_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_6)[0*4+2] = latch_6_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_6)[0*4+3] = latch_6_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_7);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_7_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_7");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_7_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_7)[0*4+0] = latch_7_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_7)[0*4+1] = latch_7_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_7)[0*4+2] = latch_7_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_7)[0*4+3] = latch_7_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_8);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_8_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_8");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_8_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_8)[0*4+0] = latch_8_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_8)[0*4+1] = latch_8_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_8)[0*4+2] = latch_8_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_8)[0*4+3] = latch_8_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_9);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_9_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_9");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_9_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_9)[0*4+0] = latch_9_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_9)[0*4+1] = latch_9_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_9)[0*4+2] = latch_9_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_9)[0*4+3] = latch_9_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_10);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_10_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_10");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_10_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_10)[0*4+0] = latch_10_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_10)[0*4+1] = latch_10_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_10)[0*4+2] = latch_10_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_10)[0*4+3] = latch_10_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_11);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_11_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_11");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_11_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_11)[0*4+0] = latch_11_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_11)[0*4+1] = latch_11_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_11)[0*4+2] = latch_11_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_11)[0*4+3] = latch_11_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_12);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_12_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_12");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_12_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_12)[0*4+0] = latch_12_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_12)[0*4+1] = latch_12_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_12)[0*4+2] = latch_12_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_12)[0*4+3] = latch_12_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_13);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_13_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_13");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_13_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_13)[0*4+0] = latch_13_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_13)[0*4+1] = latch_13_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_13)[0*4+2] = latch_13_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_13)[0*4+3] = latch_13_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_14);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_14_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_14");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_14_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_14)[0*4+0] = latch_14_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_14)[0*4+1] = latch_14_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_14)[0*4+2] = latch_14_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_14)[0*4+3] = latch_14_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_latch_15);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > latch_15_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "latch_15");
  
            // push token into output port buffer
            if (AESL_token != "") {
              latch_15_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((char*)__xlx_apatb_param_latch_15)[0*4+0] = latch_15_pc_buffer[0].range(7, 0).to_int64();
((char*)__xlx_apatb_param_latch_15)[0*4+1] = latch_15_pc_buffer[0].range(15, 8).to_int64();
((char*)__xlx_apatb_param_latch_15)[0*4+2] = latch_15_pc_buffer[0].range(23, 16).to_int64();
((char*)__xlx_apatb_param_latch_15)[0*4+3] = latch_15_pc_buffer[0].range(31, 24).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  long __xlx_apatb_param_inStrm_stream_buf_final_size;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(WRAPC_STREAM_SIZE_IN_inStrm_V_data_V);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){__xlx_apatb_param_inStrm_stream_buf_final_size = atoi(AESL_token.c_str());

            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  for (long i = 0; i < __xlx_apatb_param_inStrm_stream_buf_final_size; ++i) {
((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->read();
((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->read();
((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->read();
((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->read();
}
{unsigned xlx_stream_outStrm_size = 0;

          std::vector<sc_bv<512> > outStrm_V_data_V_pc_buffer_Copy;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_outStrm_V_data_V);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<512> > outStrm_V_data_V_pc_buffer;
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "outStrm");
  
            // push token into output port buffer
            if (AESL_token != "") {
              outStrm_V_data_V_pc_buffer.push_back(AESL_token.c_str());
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {xlx_stream_outStrm_size=outStrm_V_data_V_pc_buffer.size();
outStrm_V_data_V_pc_buffer_Copy=outStrm_V_data_V_pc_buffer;
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  
          std::vector<sc_bv<512> > outStrm_V_keep_V_pc_buffer_Copy;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_outStrm_V_keep_V);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<512> > outStrm_V_keep_V_pc_buffer;
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "outStrm");
  
            // push token into output port buffer
            if (AESL_token != "") {
              outStrm_V_keep_V_pc_buffer.push_back(AESL_token.c_str());
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {xlx_stream_outStrm_size=outStrm_V_keep_V_pc_buffer.size();
outStrm_V_keep_V_pc_buffer_Copy=outStrm_V_keep_V_pc_buffer;
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  
          std::vector<sc_bv<512> > outStrm_V_strb_V_pc_buffer_Copy;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_outStrm_V_strb_V);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<512> > outStrm_V_strb_V_pc_buffer;
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "outStrm");
  
            // push token into output port buffer
            if (AESL_token != "") {
              outStrm_V_strb_V_pc_buffer.push_back(AESL_token.c_str());
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {xlx_stream_outStrm_size=outStrm_V_strb_V_pc_buffer.size();
outStrm_V_strb_V_pc_buffer_Copy=outStrm_V_strb_V_pc_buffer;
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  
          std::vector<sc_bv<512> > outStrm_V_last_V_pc_buffer_Copy;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_outStrm_V_last_V);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<512> > outStrm_V_last_V_pc_buffer;
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "outStrm");
  
            // push token into output port buffer
            if (AESL_token != "") {
              outStrm_V_last_V_pc_buffer.push_back(AESL_token.c_str());
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {xlx_stream_outStrm_size=outStrm_V_last_V_pc_buffer.size();
outStrm_V_last_V_pc_buffer_Copy=outStrm_V_last_V_pc_buffer;
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  for (int j = 0, e = xlx_stream_outStrm_size; j != e; ++j) {
__cosim_s40__ xlx_stream_elt_data;
((long long*)&xlx_stream_elt_data)[0*8+0] = outStrm_V_data_V_pc_buffer_Copy[j].range(63,0).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+1] = outStrm_V_data_V_pc_buffer_Copy[j].range(127,64).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+2] = outStrm_V_data_V_pc_buffer_Copy[j].range(191,128).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+3] = outStrm_V_data_V_pc_buffer_Copy[j].range(255,192).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+4] = outStrm_V_data_V_pc_buffer_Copy[j].range(319,256).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+5] = outStrm_V_data_V_pc_buffer_Copy[j].range(383,320).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+6] = outStrm_V_data_V_pc_buffer_Copy[j].range(447,384).to_int64();
((long long*)&xlx_stream_elt_data)[0*8+7] = outStrm_V_data_V_pc_buffer_Copy[j].range(511,448).to_int64();
((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->write(xlx_stream_elt_data);
long long xlx_stream_elt_keep;
((long long*)&xlx_stream_elt_keep)[0] = outStrm_V_keep_V_pc_buffer_Copy[j].to_int64();
((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_keep_V)->write(xlx_stream_elt_keep);
long long xlx_stream_elt_strb;
((long long*)&xlx_stream_elt_strb)[0] = outStrm_V_strb_V_pc_buffer_Copy[j].to_int64();
((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_strb_V)->write(xlx_stream_elt_strb);
char xlx_stream_elt_last;
((char*)&xlx_stream_elt_last)[0] = outStrm_V_last_V_pc_buffer_Copy[j].to_uint64();
((hls::stream<char>*)__xlx_apatb_param_outStrm_V_last_V)->write(xlx_stream_elt_last);
}}
    AESL_transaction_pc++;
    return ;
  }
static unsigned AESL_transaction;
static AESL_FILE_HANDLER aesl_fh;
static INTER_TCL_FILE tcl_file(INTER_TCL);
std::vector<char> __xlx_sprintf_buffer(1024);
CodeState = ENTER_WRAPC;
//table
aesl_fh.touch(AUTOTB_TVIN_table);
aesl_fh.touch(AUTOTB_TVOUT_table);
//udpDestPort
aesl_fh.touch(AUTOTB_TVIN_udpDestPort);
aesl_fh.touch(AUTOTB_TVOUT_udpDestPort);
//latch_0
aesl_fh.touch(AUTOTB_TVIN_latch_0);
aesl_fh.touch(AUTOTB_TVOUT_latch_0);
//latch_1
aesl_fh.touch(AUTOTB_TVIN_latch_1);
aesl_fh.touch(AUTOTB_TVOUT_latch_1);
//latch_2
aesl_fh.touch(AUTOTB_TVIN_latch_2);
aesl_fh.touch(AUTOTB_TVOUT_latch_2);
//latch_3
aesl_fh.touch(AUTOTB_TVIN_latch_3);
aesl_fh.touch(AUTOTB_TVOUT_latch_3);
//latch_4
aesl_fh.touch(AUTOTB_TVIN_latch_4);
aesl_fh.touch(AUTOTB_TVOUT_latch_4);
//latch_5
aesl_fh.touch(AUTOTB_TVIN_latch_5);
aesl_fh.touch(AUTOTB_TVOUT_latch_5);
//latch_6
aesl_fh.touch(AUTOTB_TVIN_latch_6);
aesl_fh.touch(AUTOTB_TVOUT_latch_6);
//latch_7
aesl_fh.touch(AUTOTB_TVIN_latch_7);
aesl_fh.touch(AUTOTB_TVOUT_latch_7);
//latch_8
aesl_fh.touch(AUTOTB_TVIN_latch_8);
aesl_fh.touch(AUTOTB_TVOUT_latch_8);
//latch_9
aesl_fh.touch(AUTOTB_TVIN_latch_9);
aesl_fh.touch(AUTOTB_TVOUT_latch_9);
//latch_10
aesl_fh.touch(AUTOTB_TVIN_latch_10);
aesl_fh.touch(AUTOTB_TVOUT_latch_10);
//latch_11
aesl_fh.touch(AUTOTB_TVIN_latch_11);
aesl_fh.touch(AUTOTB_TVOUT_latch_11);
//latch_12
aesl_fh.touch(AUTOTB_TVIN_latch_12);
aesl_fh.touch(AUTOTB_TVOUT_latch_12);
//latch_13
aesl_fh.touch(AUTOTB_TVIN_latch_13);
aesl_fh.touch(AUTOTB_TVOUT_latch_13);
//latch_14
aesl_fh.touch(AUTOTB_TVIN_latch_14);
aesl_fh.touch(AUTOTB_TVOUT_latch_14);
//latch_15
aesl_fh.touch(AUTOTB_TVIN_latch_15);
aesl_fh.touch(AUTOTB_TVOUT_latch_15);
//inStrm
aesl_fh.touch(AUTOTB_TVIN_inStrm_V_data_V);
aesl_fh.touch(AUTOTB_TVOUT_inStrm_V_data_V);
aesl_fh.touch(AUTOTB_TVIN_inStrm_V_keep_V);
aesl_fh.touch(AUTOTB_TVOUT_inStrm_V_keep_V);
aesl_fh.touch(AUTOTB_TVIN_inStrm_V_strb_V);
aesl_fh.touch(AUTOTB_TVOUT_inStrm_V_strb_V);
aesl_fh.touch(AUTOTB_TVIN_inStrm_V_last_V);
aesl_fh.touch(AUTOTB_TVOUT_inStrm_V_last_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_IN_inStrm_V_data_V);
aesl_fh.touch(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_IN_inStrm_V_keep_V);
aesl_fh.touch(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_IN_inStrm_V_strb_V);
aesl_fh.touch(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_IN_inStrm_V_last_V);
aesl_fh.touch(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V);
//outStrm
aesl_fh.touch(AUTOTB_TVIN_outStrm_V_data_V);
aesl_fh.touch(AUTOTB_TVOUT_outStrm_V_data_V);
aesl_fh.touch(AUTOTB_TVIN_outStrm_V_keep_V);
aesl_fh.touch(AUTOTB_TVOUT_outStrm_V_keep_V);
aesl_fh.touch(AUTOTB_TVIN_outStrm_V_strb_V);
aesl_fh.touch(AUTOTB_TVOUT_outStrm_V_strb_V);
aesl_fh.touch(AUTOTB_TVIN_outStrm_V_last_V);
aesl_fh.touch(AUTOTB_TVOUT_outStrm_V_last_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_OUT_outStrm_V_data_V);
aesl_fh.touch(WRAPC_STREAM_EGRESS_STATUS_outStrm_V_data_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_OUT_outStrm_V_keep_V);
aesl_fh.touch(WRAPC_STREAM_EGRESS_STATUS_outStrm_V_keep_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_OUT_outStrm_V_strb_V);
aesl_fh.touch(WRAPC_STREAM_EGRESS_STATUS_outStrm_V_strb_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_OUT_outStrm_V_last_V);
aesl_fh.touch(WRAPC_STREAM_EGRESS_STATUS_outStrm_V_last_V);
CodeState = DUMP_INPUTS;
unsigned __xlx_offset_byte_param_table = 0;
// print table Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_table, __xlx_sprintf_buffer.data());
  {  __xlx_offset_byte_param_table = 0*2;
  if (__xlx_apatb_param_table) {
    for (int j = 0  - 0, e = 256 - 0; j != e; ++j) {
sc_bv<16> __xlx_tmp_lv = ((short*)__xlx_apatb_param_table)[j];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_table, s.append("\n")); 
      }
  }
}
  tcl_file.set_num(256, &tcl_file.table_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_table, __xlx_sprintf_buffer.data());
}
unsigned __xlx_offset_byte_param_udpDestPort = 0;
// print udpDestPort Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_udpDestPort, __xlx_sprintf_buffer.data());
  {  __xlx_offset_byte_param_udpDestPort = 0*2;
  if (__xlx_apatb_param_udpDestPort) {
    for (int j = 0  - 0, e = 4 - 0; j != e; ++j) {
sc_bv<16> __xlx_tmp_lv = ((short*)__xlx_apatb_param_udpDestPort)[j];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_udpDestPort, s.append("\n")); 
      }
  }
}
  tcl_file.set_num(4, &tcl_file.udpDestPort_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_udpDestPort, __xlx_sprintf_buffer.data());
}
// print latch_0 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_0, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_0);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_0, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_0_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_0, __xlx_sprintf_buffer.data());
}
// print latch_1 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_1, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_1);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_1, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_1_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_1, __xlx_sprintf_buffer.data());
}
// print latch_2 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_2, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_2);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_2, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_2_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_2, __xlx_sprintf_buffer.data());
}
// print latch_3 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_3, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_3);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_3, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_3_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_3, __xlx_sprintf_buffer.data());
}
// print latch_4 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_4, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_4);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_4, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_4_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_4, __xlx_sprintf_buffer.data());
}
// print latch_5 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_5, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_5);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_5, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_5_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_5, __xlx_sprintf_buffer.data());
}
// print latch_6 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_6, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_6);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_6, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_6_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_6, __xlx_sprintf_buffer.data());
}
// print latch_7 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_7, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_7);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_7, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_7_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_7, __xlx_sprintf_buffer.data());
}
// print latch_8 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_8, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_8);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_8, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_8_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_8, __xlx_sprintf_buffer.data());
}
// print latch_9 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_9, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_9);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_9, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_9_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_9, __xlx_sprintf_buffer.data());
}
// print latch_10 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_10, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_10);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_10, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_10_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_10, __xlx_sprintf_buffer.data());
}
// print latch_11 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_11, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_11);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_11, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_11_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_11, __xlx_sprintf_buffer.data());
}
// print latch_12 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_12, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_12);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_12, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_12_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_12, __xlx_sprintf_buffer.data());
}
// print latch_13 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_13, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_13);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_13, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_13_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_13, __xlx_sprintf_buffer.data());
}
// print latch_14 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_14, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_14);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_14, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_14_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_14, __xlx_sprintf_buffer.data());
}
// print latch_15 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_latch_15, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_15);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_latch_15, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_15_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_latch_15, __xlx_sprintf_buffer.data());
}
// data
std::vector<__cosim_s40__> __xlx_apatb_param_inStrm_V_data_V_stream_buf;
{
  while (!((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->empty())
    __xlx_apatb_param_inStrm_V_data_V_stream_buf.push_back(((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->read());
  for (int i = 0; i < __xlx_apatb_param_inStrm_V_data_V_stream_buf.size(); ++i)
    ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->write(__xlx_apatb_param_inStrm_V_data_V_stream_buf[i]);
  }
long __xlx_apatb_param_inStrm_stream_buf_size = ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->size();
// keep
std::vector<long long> __xlx_apatb_param_inStrm_V_keep_V_stream_buf;
{
  while (!((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->empty())
    __xlx_apatb_param_inStrm_V_keep_V_stream_buf.push_back(((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->read());
  for (int i = 0; i < __xlx_apatb_param_inStrm_V_keep_V_stream_buf.size(); ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_keep_V)->write(__xlx_apatb_param_inStrm_V_keep_V_stream_buf[i]);
  }
// strb
std::vector<long long> __xlx_apatb_param_inStrm_V_strb_V_stream_buf;
{
  while (!((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->empty())
    __xlx_apatb_param_inStrm_V_strb_V_stream_buf.push_back(((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->read());
  for (int i = 0; i < __xlx_apatb_param_inStrm_V_strb_V_stream_buf.size(); ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_inStrm_V_strb_V)->write(__xlx_apatb_param_inStrm_V_strb_V_stream_buf[i]);
  }
// user
// last
std::vector<char> __xlx_apatb_param_inStrm_V_last_V_stream_buf;
{
  while (!((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->empty())
    __xlx_apatb_param_inStrm_V_last_V_stream_buf.push_back(((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->read());
  for (int i = 0; i < __xlx_apatb_param_inStrm_V_last_V_stream_buf.size(); ++i)
    ((hls::stream<char>*)__xlx_apatb_param_inStrm_V_last_V)->write(__xlx_apatb_param_inStrm_V_last_V_stream_buf[i]);
  }
// id
// dest
// data
std::vector<__cosim_s40__> __xlx_apatb_param_outStrm_V_data_V_stream_buf;
long __xlx_apatb_param_outStrm_stream_buf_size = ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->size();
// keep
std::vector<long long> __xlx_apatb_param_outStrm_V_keep_V_stream_buf;
// strb
std::vector<long long> __xlx_apatb_param_outStrm_V_strb_V_stream_buf;
// user
// last
std::vector<char> __xlx_apatb_param_outStrm_V_last_V_stream_buf;
// id
// dest
CodeState = CALL_C_DUT;
pkt_fwd_hw_stub_wrapper(__xlx_apatb_param_table, __xlx_apatb_param_udpDestPort, __xlx_apatb_param_latch_0, __xlx_apatb_param_latch_1, __xlx_apatb_param_latch_2, __xlx_apatb_param_latch_3, __xlx_apatb_param_latch_4, __xlx_apatb_param_latch_5, __xlx_apatb_param_latch_6, __xlx_apatb_param_latch_7, __xlx_apatb_param_latch_8, __xlx_apatb_param_latch_9, __xlx_apatb_param_latch_10, __xlx_apatb_param_latch_11, __xlx_apatb_param_latch_12, __xlx_apatb_param_latch_13, __xlx_apatb_param_latch_14, __xlx_apatb_param_latch_15, __xlx_apatb_param_inStrm_V_data_V, __xlx_apatb_param_inStrm_V_keep_V, __xlx_apatb_param_inStrm_V_strb_V, __xlx_apatb_param_inStrm_V_last_V, __xlx_apatb_param_outStrm_V_data_V, __xlx_apatb_param_outStrm_V_keep_V, __xlx_apatb_param_outStrm_V_strb_V, __xlx_apatb_param_outStrm_V_last_V);
CodeState = DUMP_OUTPUTS;
// print latch_0 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_0, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_0);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_0, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_0_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_0, __xlx_sprintf_buffer.data());
}
// print latch_1 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_1, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_1);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_1, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_1_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_1, __xlx_sprintf_buffer.data());
}
// print latch_2 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_2, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_2);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_2, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_2_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_2, __xlx_sprintf_buffer.data());
}
// print latch_3 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_3, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_3);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_3, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_3_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_3, __xlx_sprintf_buffer.data());
}
// print latch_4 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_4, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_4);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_4, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_4_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_4, __xlx_sprintf_buffer.data());
}
// print latch_5 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_5, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_5);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_5, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_5_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_5, __xlx_sprintf_buffer.data());
}
// print latch_6 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_6, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_6);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_6, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_6_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_6, __xlx_sprintf_buffer.data());
}
// print latch_7 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_7, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_7);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_7, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_7_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_7, __xlx_sprintf_buffer.data());
}
// print latch_8 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_8, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_8);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_8, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_8_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_8, __xlx_sprintf_buffer.data());
}
// print latch_9 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_9, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_9);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_9, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_9_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_9, __xlx_sprintf_buffer.data());
}
// print latch_10 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_10, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_10);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_10, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_10_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_10, __xlx_sprintf_buffer.data());
}
// print latch_11 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_11, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_11);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_11, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_11_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_11, __xlx_sprintf_buffer.data());
}
// print latch_12 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_12, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_12);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_12, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_12_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_12, __xlx_sprintf_buffer.data());
}
// print latch_13 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_13, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_13);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_13, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_13_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_13, __xlx_sprintf_buffer.data());
}
// print latch_14 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_14, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_14);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_14, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_14_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_14, __xlx_sprintf_buffer.data());
}
// print latch_15 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_latch_15, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_latch_15);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_latch_15, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.latch_15_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_latch_15, __xlx_sprintf_buffer.data());
}
long __xlx_apatb_param_inStrm_stream_buf_final_size = __xlx_apatb_param_inStrm_stream_buf_size - ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_inStrm_V_data_V)->size();

  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_data_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_last_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_inStrm_stream_buf_final_size; j != e; ++j) {
sc_bv<512> __xlx_tmp_0_lv;
{
sc_bv<512> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+0];
__xlx_tmp_lv.range(127,64) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+1];
__xlx_tmp_lv.range(191,128) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+2];
__xlx_tmp_lv.range(255,192) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+3];
__xlx_tmp_lv.range(319,256) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+4];
__xlx_tmp_lv.range(383,320) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+5];
__xlx_tmp_lv.range(447,384) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+6];
__xlx_tmp_lv.range(511,448) = ((long long*)&__xlx_apatb_param_inStrm_V_data_V_stream_buf[j])[0*8+7];
__xlx_tmp_0_lv = __xlx_tmp_lv;
}
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_0_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVIN_inStrm_V_data_V, __xlx_sprintf_buffer.data());
sc_bv<64> __xlx_tmp_1_lv = ((long long*)&__xlx_apatb_param_inStrm_V_keep_V_stream_buf[j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_1_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVIN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
sc_bv<64> __xlx_tmp_2_lv = ((long long*)&__xlx_apatb_param_inStrm_V_strb_V_stream_buf[j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_2_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVIN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
sc_bv<1> __xlx_tmp_4_lv = ((char*)&__xlx_apatb_param_inStrm_V_last_V_stream_buf[j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_4_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVIN_inStrm_V_last_V, __xlx_sprintf_buffer.data());
}
tcl_file.set_num(__xlx_apatb_param_inStrm_stream_buf_final_size, &tcl_file.inStrm_V_data_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_data_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_inStrm_stream_buf_final_size, &tcl_file.inStrm_V_keep_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_inStrm_stream_buf_final_size, &tcl_file.inStrm_V_strb_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_inStrm_stream_buf_final_size, &tcl_file.inStrm_V_last_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_inStrm_V_last_V, __xlx_sprintf_buffer.data());

// dump stream ingress status to file

// dump stream ingress status to file
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V, __xlx_sprintf_buffer.data());
  if (__xlx_apatb_param_inStrm_stream_buf_final_size > 0) {
  long inStrm_V_data_V_stream_ingress_size = __xlx_apatb_param_inStrm_stream_buf_size;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_data_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_inStrm_stream_buf_final_size; j != e; j++) {
    inStrm_V_data_V_stream_ingress_size--;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_data_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V, __xlx_sprintf_buffer.data());
  }
} else {
  long inStrm_V_data_V_stream_ingress_size = 0;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_data_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V, __xlx_sprintf_buffer.data());
}

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_data_V, __xlx_sprintf_buffer.data());
}
// dump stream ingress status to file
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
  if (__xlx_apatb_param_inStrm_stream_buf_final_size > 0) {
  long inStrm_V_keep_V_stream_ingress_size = __xlx_apatb_param_inStrm_stream_buf_size;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_keep_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_inStrm_stream_buf_final_size; j != e; j++) {
    inStrm_V_keep_V_stream_ingress_size--;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_keep_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
  }
} else {
  long inStrm_V_keep_V_stream_ingress_size = 0;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_keep_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
}

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
}
// dump stream ingress status to file
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
  if (__xlx_apatb_param_inStrm_stream_buf_final_size > 0) {
  long inStrm_V_strb_V_stream_ingress_size = __xlx_apatb_param_inStrm_stream_buf_size;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_strb_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_inStrm_stream_buf_final_size; j != e; j++) {
    inStrm_V_strb_V_stream_ingress_size--;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_strb_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
  }
} else {
  long inStrm_V_strb_V_stream_ingress_size = 0;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_strb_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
}

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
}
// dump stream ingress status to file
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V, __xlx_sprintf_buffer.data());
  if (__xlx_apatb_param_inStrm_stream_buf_final_size > 0) {
  long inStrm_V_last_V_stream_ingress_size = __xlx_apatb_param_inStrm_stream_buf_size;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_last_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_inStrm_stream_buf_final_size; j != e; j++) {
    inStrm_V_last_V_stream_ingress_size--;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_last_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V, __xlx_sprintf_buffer.data());
  }
} else {
  long inStrm_V_last_V_stream_ingress_size = 0;
sprintf(__xlx_sprintf_buffer.data(), "%d\n", inStrm_V_last_V_stream_ingress_size);
 aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V, __xlx_sprintf_buffer.data());
}

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_INGRESS_STATUS_inStrm_V_last_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_data_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_inStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_data_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_data_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_inStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_keep_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_inStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_strb_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_last_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_inStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_last_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_IN_inStrm_V_last_V, __xlx_sprintf_buffer.data());
}
//********************** dump C output stream *******************
long __xlx_apatb_param_outStrm_stream_buf_final_size = ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->size() - __xlx_apatb_param_outStrm_stream_buf_size;
{
  while (!((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->empty())
    __xlx_apatb_param_outStrm_V_data_V_stream_buf.push_back(((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->read());
  for (int i = 0; i < __xlx_apatb_param_outStrm_V_data_V_stream_buf.size(); ++i)
    ((hls::stream<__cosim_s40__>*)__xlx_apatb_param_outStrm_V_data_V)->write(__xlx_apatb_param_outStrm_V_data_V_stream_buf[i]);
  }
{
  while (!((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_keep_V)->empty())
    __xlx_apatb_param_outStrm_V_keep_V_stream_buf.push_back(((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_keep_V)->read());
  for (int i = 0; i < __xlx_apatb_param_outStrm_V_keep_V_stream_buf.size(); ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_keep_V)->write(__xlx_apatb_param_outStrm_V_keep_V_stream_buf[i]);
  }
{
  while (!((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_strb_V)->empty())
    __xlx_apatb_param_outStrm_V_strb_V_stream_buf.push_back(((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_strb_V)->read());
  for (int i = 0; i < __xlx_apatb_param_outStrm_V_strb_V_stream_buf.size(); ++i)
    ((hls::stream<long long>*)__xlx_apatb_param_outStrm_V_strb_V)->write(__xlx_apatb_param_outStrm_V_strb_V_stream_buf[i]);
  }
{
  while (!((hls::stream<char>*)__xlx_apatb_param_outStrm_V_last_V)->empty())
    __xlx_apatb_param_outStrm_V_last_V_stream_buf.push_back(((hls::stream<char>*)__xlx_apatb_param_outStrm_V_last_V)->read());
  for (int i = 0; i < __xlx_apatb_param_outStrm_V_last_V_stream_buf.size(); ++i)
    ((hls::stream<char>*)__xlx_apatb_param_outStrm_V_last_V)->write(__xlx_apatb_param_outStrm_V_last_V_stream_buf[i]);
  }

  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());
  
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_outStrm_stream_buf_final_size; j != e; ++j) {
sc_bv<512> __xlx_tmp_0_lv;
{
sc_bv<512> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+0];
__xlx_tmp_lv.range(127,64) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+1];
__xlx_tmp_lv.range(191,128) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+2];
__xlx_tmp_lv.range(255,192) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+3];
__xlx_tmp_lv.range(319,256) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+4];
__xlx_tmp_lv.range(383,320) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+5];
__xlx_tmp_lv.range(447,384) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+6];
__xlx_tmp_lv.range(511,448) = ((long long*)&__xlx_apatb_param_outStrm_V_data_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*8+7];
__xlx_tmp_0_lv = __xlx_tmp_lv;
}
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_0_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVOUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());
sc_bv<64> __xlx_tmp_1_lv = ((long long*)&__xlx_apatb_param_outStrm_V_keep_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_1_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVOUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());
sc_bv<64> __xlx_tmp_2_lv = ((long long*)&__xlx_apatb_param_outStrm_V_strb_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_2_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVOUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());
sc_bv<1> __xlx_tmp_4_lv = ((char*)&__xlx_apatb_param_outStrm_V_last_V_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0];
sprintf(__xlx_sprintf_buffer.data(), "%s\n", __xlx_tmp_4_lv.to_string(SC_HEX).c_str());
aesl_fh.write(AUTOTB_TVOUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());
}
tcl_file.set_num(__xlx_apatb_param_outStrm_stream_buf_final_size, &tcl_file.outStrm_V_data_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_outStrm_stream_buf_final_size, &tcl_file.outStrm_V_keep_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_outStrm_stream_buf_final_size, &tcl_file.outStrm_V_strb_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());
tcl_file.set_num(__xlx_apatb_param_outStrm_stream_buf_final_size, &tcl_file.outStrm_V_last_V_depth);

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_outStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_data_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_outStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_keep_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_outStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_strb_V, __xlx_sprintf_buffer.data());
}{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_outStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V_last_V, __xlx_sprintf_buffer.data());
}CodeState = DELETE_CHAR_BUFFERS;
AESL_transaction++;
tcl_file.set_num(AESL_transaction , &tcl_file.trans_num);
}
