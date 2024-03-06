// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Thu Apr 13 20:38:50 2023
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_002e_lut_buffer_0_sim_netlist.v
// Design      : bd_002e_lut_buffer_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_002e_lut_buffer_0,lut_buffer_v2_0_0_lut_buffer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "lut_buffer_v2_0_0_lut_buffer,Vivado 2020.2.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (tdi_i,
    tms_i,
    tck_i,
    drck_i,
    sel_i,
    shift_i,
    update_i,
    capture_i,
    runtest_i,
    reset_i,
    bscanid_en_i,
    tdo_o,
    tdi_o,
    tms_o,
    tck_o,
    drck_o,
    sel_o,
    shift_o,
    update_o,
    capture_o,
    runtest_o,
    reset_o,
    bscanid_en_o,
    tdo_i);
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan TDI" *) input tdi_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan TMS" *) input tms_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan TCK" *) input tck_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan DRCK" *) input drck_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan SEL" *) input sel_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan SHIFT" *) input shift_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan UPDATE" *) input update_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan CAPTURE" *) input capture_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan RUNTEST" *) input runtest_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan RESET" *) input reset_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan BSCANID_EN" *) input bscanid_en_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 s_bscan TDO" *) output tdo_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan TDI" *) output tdi_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan TMS" *) output tms_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan TCK" *) output tck_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan DRCK" *) output drck_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan SEL" *) output sel_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan SHIFT" *) output shift_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan UPDATE" *) output update_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan CAPTURE" *) output capture_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan RUNTEST" *) output runtest_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan RESET" *) output reset_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan BSCANID_EN" *) output bscanid_en_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:bscan:1.0 m_bscan TDO" *) input tdo_i;

  wire bscanid_en_i;
  wire bscanid_en_o;
  wire capture_i;
  wire capture_o;
  wire drck_i;
  wire drck_o;
  wire reset_i;
  wire reset_o;
  wire runtest_i;
  wire runtest_o;
  wire sel_i;
  wire sel_o;
  wire shift_i;
  wire shift_o;
  wire tck_i;
  wire tck_o;
  wire tdi_i;
  wire tdi_o;
  wire tdo_i;
  wire tdo_o;
  wire tms_i;
  wire tms_o;
  wire update_i;
  wire update_o;
  wire [31:0]NLW_inst_bscanid_o_UNCONNECTED;

  (* C_EN_BSCANID_VEC = "0" *) 
  (* DONT_TOUCH *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_lut_buffer_v2_0_0_lut_buffer inst
       (.bscanid_en_i(bscanid_en_i),
        .bscanid_en_o(bscanid_en_o),
        .bscanid_i({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .bscanid_o(NLW_inst_bscanid_o_UNCONNECTED[31:0]),
        .capture_i(capture_i),
        .capture_o(capture_o),
        .drck_i(drck_i),
        .drck_o(drck_o),
        .reset_i(reset_i),
        .reset_o(reset_o),
        .runtest_i(runtest_i),
        .runtest_o(runtest_o),
        .sel_i(sel_i),
        .sel_o(sel_o),
        .shift_i(shift_i),
        .shift_o(shift_o),
        .tck_i(tck_i),
        .tck_o(tck_o),
        .tdi_i(tdi_i),
        .tdi_o(tdi_o),
        .tdo_i(tdo_i),
        .tdo_o(tdo_o),
        .tms_i(tms_i),
        .tms_o(tms_o),
        .update_i(update_i),
        .update_o(update_o));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
iBeW7PM0CRC32/PyaKTBD9Nb0GPn2dO8QQ+68whDedex6Tkqy1bXAtryMKhWbVZUWGI5eWkyDD8M
bfQtTjrBEA==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
A9KVnSCrCvLRLr0Se2FJtfQX5CPCiLNIQnQhCE6S1QrzrlPjPv5f1wSDeP+EiZhguCzjDjecKLGv
KkWdDTZhvh9sL7nh1zgFQuAbTsIaJ7ERumn720pG3jniQD1YFs1ecmX/oPD6hKD/9hL2/7Dd7Tz/
pePYpUwQoVKSeofL/cM=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
xyBmV0GBf2ASdUV/+GxfzBpk2JvBHVowerB1n3ZQ6fpMzPszvUCBejxmazFb4QCqaUjmf7WQl8PT
bbYPknTErkwfjphY04MVSBEQOAUponVa3PO18PMDk2zLpf9rfagSmjVxEHJ4FXWjtbrDVJXZj7Dw
lcos3ClgivkmtVV3H3XAod5/GuJzgbc8NGBfM0L7+ow22NkhO6YshPIHKb1K1o6FYFuK3ukxv+Wc
OexbPjFhvmGY7GwvxGukApLDBLz6JI33/mIN4aDypVmOINDVrYagQaIoQYVdHx6+RMP6teI9XxvC
mz4MFe1hOjOAw856/fXlj1dlj2Bae/XskEjDOQ==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
E+GxFs1kbdksQPNIji9YEf35HGIY1GCV5VtnaOccppvHj4qb9Dr1ylQTBxXyRWgbykeyjlzr4IVl
WR6jM7NAXUvK9jUli4xhNjhj12RdUYiSH6ff1gmvROIj9KugfWIF+a5tnTPj3AQ28r9VW8ybBg4S
GLXYi7D2Z1Y7zqr1nq/ldIbYVz9ePfv9wk5cntfUNXM35aWKVmEebPypflL+UyLuzw6tGhLLXiSz
sHSc9fSZeopeFDekPkzAwQ4d95d9RjJ+aJhIXlUAdGUyvc4RU2QC3BzFdjTIC2S4pDus19bqnzJl
/A72P25hKzTRhfcNxKRVvPGwRdhZvslLa/SS7w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
ls1ZkRyWGc+Pzhpg0KfvsabLXepB6qnXmCSudjWzd/oapNCHimurUyk/zABbzkaCOBQsXtXV3H9M
qPCPlG18VWTK0U+2jkek/O2Fn1+l3dpb19Rl7WXU7T309TdbtVsKuYg1vS0d5ujlvjHeNikK4gLK
gqVu3jEi6c11KaB/pUg=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CODAimzI5Z988nDD3GlIWLB4ndv3+NxL+fDUFT3MDQAaSzhhz+YTR06tkl5xLF+kVvKcIXFi/UP4
JnMNUC/gjJ6kS4Ox8F+O/4vcNQpNcMYo3kWPxRcryG56ZEEvuhMZFB7n5LPbULlyIu252UyCmcee
Pbb8ywBqg+O+No1bwl3Yp+KFv16n05uCWFUHVLaddgXmBkp0k8H+Gh8z5hOJpsb7MSkP9PU6+xdj
vAe3wL8CLqUOb+hMZtENCO0PxycsYyLhVzxNB6Bh9cofoBJHYWK06MwQ6+1meobnPSSvjhfPknrN
hYBBsdQ+gzN1I42eOrTsxxDBRf451CrS8CFIEg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
A3jEr8N50Kl51Yn2AFlFvEoPY4veINfpmQ35aaFx4swYec4XLYgaQntG3teMCUKZDULdNmSy3oEf
p/IQYgnPXo73KjuVqqyxK9Zh7dRwYlWhoQHoPkBd1VY1FBBXlY5jHpOFpx7JHpF/cwQ0vyDeHcOS
rQYpYeupk1HQwDSfbtsfkGXy/PBLZs8jRQzm0l9bodncAQio6WX3jDu/V5JsDB2OrHTZtv9RqYCT
Aou/2x78p19vkpT45ppoFeenjREGtevtYfX1Gqd6EUwfYYx3hybJ55rWsQSrQR1aIMmag+jXjb68
JHuzfRPa0gKKuAMK9PO0VUr5a72EivIkM30elA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TWebfsxvxY0p0s2EfSaBLU/jTcaHWH1r3gWDB/9bXtjErwzHe8HkJBHlLptM7l7Glx6qRmbjaD9b
vPQvYw14hiLzsZ500IMzZdN/wL56CI/z1Y654YPSZD79bTcMjxI6XfN/fUeO78MDtGpZEzDcYyxJ
+gD3qanEUCLVY7Y6ZooZVxCzGX1tYWYdzUkqRBI4H+lNW7P0142nZp2cpO7jzb8YsN50Ik4kkWYS
4eYNDyDSj1gH3/YYdM3G8MIertW85AHPvgBL1KSGBhTC0eTintuPynDIx5f70+K6JObdWA9bbLjq
Fv9hUkvsW48S9rD3gJcpW6F0cKUiwbVaqgzprA==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
T5KR4C+HnneOJroYzBjywZaqWPZZDtvy0gEi4l0xhrOC4NByRF1DuMA8c2PCrZLIUd6VBxp0f3Az
hWhNvXhHBpsdXXxmNHvs5GpBEWT+N7XTkpQRNtsZsQg4vs+vm6D0BIF8/NTZZShVLlm5uvlkHmTg
YZBvKlWYMo9I/cRSUEi2LRKEXoLZmb0tT3q3oNu3x2VDOpSxsaKIwpbWb2MmzPp55hrPhcr+5jpQ
dMOrwpe1zbtxDsYpDTliXXjpLadKTCzWysmvYGn9E7Xuu+UpXv/efUna8VEnGXktJIJPG5UuDFX5
9txZSbUPkE9ArhCeBkyu/TcTAM3VeC7zXSo1Qg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2960)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
