// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Mar 22 00:58:35 2023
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
