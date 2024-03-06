// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Mon Mar 20 17:51:19 2023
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
