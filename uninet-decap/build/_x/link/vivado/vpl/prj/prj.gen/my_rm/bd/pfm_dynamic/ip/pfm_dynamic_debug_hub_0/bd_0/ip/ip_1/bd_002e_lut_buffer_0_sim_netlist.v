// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Mon Dec 12 00:31:54 2022
// Host        : escad-smartnic-000 running 64-bit Ubuntu 20.04.5 LTS
// Command     : write_verilog -force -mode funcsim -rename_top bd_002e_lut_buffer_0 -prefix
//               bd_002e_lut_buffer_0_ bd_002e_lut_buffer_0_sim_netlist.v
// Design      : bd_002e_lut_buffer_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu26-vsva1365-2LV-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_002e_lut_buffer_0,lut_buffer_v2_0_0_lut_buffer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "lut_buffer_v2_0_0_lut_buffer,Vivado 2020.2.2" *) 
(* NotValidForBitStream *)
module bd_002e_lut_buffer_0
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
  bd_002e_lut_buffer_0_lut_buffer_v2_0_0_lut_buffer inst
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2944)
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
