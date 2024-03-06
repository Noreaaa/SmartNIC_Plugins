// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Tue Jan 10 04:45:56 2023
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
