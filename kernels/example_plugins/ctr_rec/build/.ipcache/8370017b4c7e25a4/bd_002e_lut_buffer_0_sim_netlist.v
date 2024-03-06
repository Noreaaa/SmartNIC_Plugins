// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Thu Mar  2 21:13:49 2023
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
