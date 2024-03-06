// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 09:46:01 2023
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
