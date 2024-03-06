// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Fri Apr  7 21:17:31 2023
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
