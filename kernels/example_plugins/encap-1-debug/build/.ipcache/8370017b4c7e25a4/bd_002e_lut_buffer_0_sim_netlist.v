// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Apr 12 06:58:10 2023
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
