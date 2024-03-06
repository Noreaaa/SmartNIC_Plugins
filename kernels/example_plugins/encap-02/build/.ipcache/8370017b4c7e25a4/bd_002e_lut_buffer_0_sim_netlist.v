// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Apr  5 01:55:56 2023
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
