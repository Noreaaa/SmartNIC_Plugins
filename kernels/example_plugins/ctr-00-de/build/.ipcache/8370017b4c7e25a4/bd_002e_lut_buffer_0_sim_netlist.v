// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Wed Jan 18 09:46:22 2023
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
