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
