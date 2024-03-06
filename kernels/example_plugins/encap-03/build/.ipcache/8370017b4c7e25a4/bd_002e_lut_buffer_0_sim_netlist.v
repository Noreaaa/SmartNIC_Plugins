// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Thu Apr  6 23:53:48 2023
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
