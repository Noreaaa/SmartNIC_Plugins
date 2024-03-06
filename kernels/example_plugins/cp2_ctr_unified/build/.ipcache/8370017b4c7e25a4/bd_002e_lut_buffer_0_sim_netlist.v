// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Mar 22 13:54:29 2023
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
