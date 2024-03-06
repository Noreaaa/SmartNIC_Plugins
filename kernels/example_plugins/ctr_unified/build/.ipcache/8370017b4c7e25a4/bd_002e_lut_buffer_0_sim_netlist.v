// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Mon Mar 20 07:15:24 2023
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
