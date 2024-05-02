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
#define AUTOTB_TVIN_intext "../tv/cdatafile/c.wrapper.autotvin_intext.dat"
#define AUTOTB_TVOUT_intext "../tv/cdatafile/c.wrapper.autotvout_intext.dat"
// wrapc file define:
#define AUTOTB_TVIN_hashsubkey "../tv/cdatafile/c.wrapper.autotvin_hashsubkey.dat"
#define AUTOTB_TVOUT_hashsubkey "../tv/cdatafile/c.wrapper.autotvout_hashsubkey.dat"
// wrapc file define:
#define AUTOTB_TVIN_key "../tv/cdatafile/c.wrapper.autotvin_key.dat"
#define AUTOTB_TVOUT_key "../tv/cdatafile/c.wrapper.autotvout_key.dat"
// wrapc file define:
#define AUTOTB_TVIN_j_0 "../tv/cdatafile/c.wrapper.autotvin_j_0.dat"
#define AUTOTB_TVOUT_j_0 "../tv/cdatafile/c.wrapper.autotvout_j_0.dat"
// wrapc file define:
#define AUTOTB_TVIN_tag "../tv/cdatafile/c.wrapper.autotvin_tag.dat"
#define AUTOTB_TVOUT_tag "../tv/cdatafile/c.wrapper.autotvout_tag.dat"
// wrapc file define:
#define AUTOTB_TVIN_outStrm_V "../tv/cdatafile/c.wrapper.autotvin_outStrm_V.dat"
#define AUTOTB_TVOUT_outStrm_V "../tv/cdatafile/c.wrapper.autotvout_outStrm_V.dat"
#define WRAPC_STREAM_SIZE_OUT_outStrm_V "../tv/stream_size/stream_size_out_outStrm_V.dat"
#define WRAPC_STREAM_EGRESS_STATUS_outStrm_V "../tv/stream_size/stream_egress_status_outStrm_V.dat"

#define INTER_TCL "../tv/cdatafile/ref.tcl"

// tvout file define:
#define AUTOTB_TVOUT_PC_intext "../tv/rtldatafile/rtl.wrapper.autotvout_intext.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_hashsubkey "../tv/rtldatafile/rtl.wrapper.autotvout_hashsubkey.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_key "../tv/rtldatafile/rtl.wrapper.autotvout_key.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_j_0 "../tv/rtldatafile/rtl.wrapper.autotvout_j_0.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_tag "../tv/rtldatafile/rtl.wrapper.autotvout_tag.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_outStrm_V "../tv/rtldatafile/rtl.wrapper.autotvout_outStrm_V.dat"

class INTER_TCL_FILE {
  public:
INTER_TCL_FILE(const char* name) {
  mName = name; 
  intext_depth = 0;
  hashsubkey_depth = 0;
  key_depth = 0;
  j_0_depth = 0;
  tag_depth = 0;
  outStrm_V_depth = 0;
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
  total_list << "{intext " << intext_depth << "}\n";
  total_list << "{hashsubkey " << hashsubkey_depth << "}\n";
  total_list << "{key " << key_depth << "}\n";
  total_list << "{j_0 " << j_0_depth << "}\n";
  total_list << "{tag " << tag_depth << "}\n";
  total_list << "{outStrm_V " << outStrm_V_depth << "}\n";
  return total_list.str();
}
void set_num (int num , int* class_num) {
  (*class_num) = (*class_num) > num ? (*class_num) : num;
}
void set_string(std::string list, std::string* class_list) {
  (*class_list) = list;
}
  public:
    int intext_depth;
    int hashsubkey_depth;
    int key_depth;
    int j_0_depth;
    int tag_depth;
    int outStrm_V_depth;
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
struct __cosim_s10__ { char data[16]; };
extern "C" void wrapper_hw_stub_wrapper(__cosim_s10__*, __cosim_s10__*, __cosim_s10__*, __cosim_s10__*, volatile void *, volatile void *);

extern "C" void apatb_wrapper_hw(__cosim_s10__* __xlx_apatb_param_intext, __cosim_s10__* __xlx_apatb_param_hashsubkey, __cosim_s10__* __xlx_apatb_param_key, __cosim_s10__* __xlx_apatb_param_j_0, volatile void * __xlx_apatb_param_tag, volatile void * __xlx_apatb_param_outStrm) {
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
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_tag);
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
          std::vector<sc_bv<128> > tag_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "tag");
  
            // push token into output port buffer
            if (AESL_token != "") {
              tag_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {((long long*)__xlx_apatb_param_tag)[0*2+0] = tag_pc_buffer[0].range(63,0).to_int64();
((long long*)__xlx_apatb_param_tag)[0*2+1] = tag_pc_buffer[0].range(127,64).to_int64();
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  long __xlx_apatb_param_outStrm_V_stream_buf_final_size;
{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(WRAPC_STREAM_SIZE_OUT_outStrm_V);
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
          while (AESL_token != "[[/transaction]]"){__xlx_apatb_param_outStrm_V_stream_buf_final_size = atoi(AESL_token.c_str());

            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  {
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_outStrm_V);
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
          std::vector<sc_bv<128> > outStrm_V_pc_buffer;
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "outStrm_V");
  
            // push token into output port buffer
            if (AESL_token != "") {
              outStrm_V_pc_buffer.push_back(AESL_token.c_str());
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {for (int j = 0, e = i; j != e; ++j) {
__cosim_s10__ xlx_stream_elt;
((long long*)&xlx_stream_elt)[0*2+0] = outStrm_V_pc_buffer[j].range(63,0).to_int64();
((long long*)&xlx_stream_elt)[0*2+1] = outStrm_V_pc_buffer[j].range(127,64).to_int64();
((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->write(xlx_stream_elt);
}
}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  
    AESL_transaction_pc++;
    return ;
  }
static unsigned AESL_transaction;
static AESL_FILE_HANDLER aesl_fh;
static INTER_TCL_FILE tcl_file(INTER_TCL);
std::vector<char> __xlx_sprintf_buffer(1024);
CodeState = ENTER_WRAPC;
//intext
aesl_fh.touch(AUTOTB_TVIN_intext);
aesl_fh.touch(AUTOTB_TVOUT_intext);
//hashsubkey
aesl_fh.touch(AUTOTB_TVIN_hashsubkey);
aesl_fh.touch(AUTOTB_TVOUT_hashsubkey);
//key
aesl_fh.touch(AUTOTB_TVIN_key);
aesl_fh.touch(AUTOTB_TVOUT_key);
//j_0
aesl_fh.touch(AUTOTB_TVIN_j_0);
aesl_fh.touch(AUTOTB_TVOUT_j_0);
//tag
aesl_fh.touch(AUTOTB_TVIN_tag);
aesl_fh.touch(AUTOTB_TVOUT_tag);
//outStrm_V
aesl_fh.touch(AUTOTB_TVIN_outStrm_V);
aesl_fh.touch(AUTOTB_TVOUT_outStrm_V);
aesl_fh.touch(WRAPC_STREAM_SIZE_OUT_outStrm_V);
aesl_fh.touch(WRAPC_STREAM_EGRESS_STATUS_outStrm_V);
CodeState = DUMP_INPUTS;
// print intext Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_intext, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_intext)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_intext)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_intext, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.intext_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_intext, __xlx_sprintf_buffer.data());
}
// print hashsubkey Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_hashsubkey, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_hashsubkey)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_hashsubkey)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_hashsubkey, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.hashsubkey_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_hashsubkey, __xlx_sprintf_buffer.data());
}
// print key Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_key, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_key)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_key)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_key, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.key_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_key, __xlx_sprintf_buffer.data());
}
// print j_0 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_j_0, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_j_0)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_j_0)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_j_0, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.j_0_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_j_0, __xlx_sprintf_buffer.data());
}
// print tag Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_tag, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_tag)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_tag)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_tag, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.tag_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_tag, __xlx_sprintf_buffer.data());
}
std::vector<__cosim_s10__> __xlx_apatb_param_outStrm_stream_buf;
long __xlx_apatb_param_outStrm_stream_buf_size = ((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->size();
CodeState = CALL_C_DUT;
wrapper_hw_stub_wrapper(__xlx_apatb_param_intext, __xlx_apatb_param_hashsubkey, __xlx_apatb_param_key, __xlx_apatb_param_j_0, __xlx_apatb_param_tag, __xlx_apatb_param_outStrm);
CodeState = DUMP_OUTPUTS;
// print tag Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_tag, __xlx_sprintf_buffer.data());
  {
    sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)__xlx_apatb_param_tag)[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)__xlx_apatb_param_tag)[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_tag, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.tag_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_tag, __xlx_sprintf_buffer.data());
}
long __xlx_apatb_param_outStrm_stream_buf_final_size = ((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->size() - __xlx_apatb_param_outStrm_stream_buf_size;
{
  while (!((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->empty())
    __xlx_apatb_param_outStrm_stream_buf.push_back(((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->read());
  for (int i = 0; i < __xlx_apatb_param_outStrm_stream_buf.size(); ++i)
    ((hls::stream<__cosim_s10__>*)__xlx_apatb_param_outStrm)->write(__xlx_apatb_param_outStrm_stream_buf[i]);
  }
// print outStrm_V Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V, __xlx_sprintf_buffer.data());
  for (int j = 0, e = __xlx_apatb_param_outStrm_stream_buf_final_size; j != e; ++j) {
sc_bv<128> __xlx_tmp_lv;
__xlx_tmp_lv.range(63,0) = ((long long*)&__xlx_apatb_param_outStrm_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*2+0];
__xlx_tmp_lv.range(127,64) = ((long long*)&__xlx_apatb_param_outStrm_stream_buf[__xlx_apatb_param_outStrm_stream_buf_size+j])[0*2+1];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_outStrm_V, s.append("\n")); 
  }

  tcl_file.set_num(__xlx_apatb_param_outStrm_stream_buf_final_size, &tcl_file.outStrm_V_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_outStrm_V, __xlx_sprintf_buffer.data());
}
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V, __xlx_sprintf_buffer.data());
  sprintf(__xlx_sprintf_buffer.data(), "%d\n", __xlx_apatb_param_outStrm_stream_buf_final_size);
 aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V, __xlx_sprintf_buffer.data());

  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(WRAPC_STREAM_SIZE_OUT_outStrm_V, __xlx_sprintf_buffer.data());
}CodeState = DELETE_CHAR_BUFFERS;
AESL_transaction++;
tcl_file.set_num(AESL_transaction , &tcl_file.trans_num);
}
