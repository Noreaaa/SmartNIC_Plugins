// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Mon Dec 12 00:31:54 2022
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
T2Ka822YZ2nLE6+4GuA0EfGBJwQHqCeA5dc22vBp58crep/PnbKHcIMmqP28e9rDQzYNECTOby9C
6hgCAr6S7Svs1j7yK1RSM2mUO/VDX2Qj2vVmdA2VGtup7356wS5e0B2/n28K7FcEXeSX7LRY2+E0
0db3odlVOJKRPz8kCYy/YFctnAvZ0aXsL5E37IhQgbn1D150aF/7GdBdWT7eucgcmErJo2l7Mk2B
s0aaaY4HXan2fZuQA1mH1p2a4DMqDwW3n+u4//10Eif1dx0Tf6JIlQhjD/hV5yoV7QEsWklWjLpt
usjrfgqXH2EfC+ptRiSofFrRq0iNh19MMgOyTRNzIjGjIOGN8m4UmXkTI/9xKPpCyf2dme+2dFFL
e3Ku8uaq7iaX46pAgDqY8dYdS5L/WcHsMDYAWKPT0YXY0xNQOnZjKN/3yH8gCp3XEwv8P91Houip
xXyXj5OAQo60E8u9sTdRECNpy+aU2WhRglpG0UvS4M+fbtElhoKGmfn0nevG0HP6LY+C9Dmw1+zr
usObbwmEYknOL5+GPyAYz6xztZFQuunlaDGHmY5tPIDkHKU7YMIin3894EKBVXyNE/FcaQ7OqM9z
dWLlHOU63ztOkNWlGd6fYro7XRPm/DlFQYB83RzEmS145YO5l2O8OQYskb5VrqYkcetW47xpxREK
/3zl4Md0g2FBvY0ZvbYzoA+0I0kkyThvlxOCaV5iM+q9Rh8Bfjl1mB4//l5stwDvIwmuwF9K/T9t
U8xJGy5WQt1IOXoUE4InHQffBV+8FhXhKfjjT7j7M23Y0ndHFJLsl/pg91ZY/1/vrsiQy7dn9Tnx
3BsMys+tNfjghOtqQUGS36GUk9ECkI45CZnHTqYl8ECppX9WIoBh6HjNF51PaZpRtFi4JWspR0ii
kqaix2AQu3HDQf130EfDNthxO6p8CiyMIRAFVV5mwz3mdForeFvsvkaG+Maycx43unmHdTe7Bnac
w0ci9b12MMXQ2TfjM0ykqGDu5Fm3owOt2QlleKBXInpoXCVPDb6dVRFakOLqv9XDOuap1bNCBvqM
ElTQxFhQg64HW8MVLPWzA8NuseWNnf1uD93W8jBW3JQ1SIWjq+tG2K3m3mXueELrGDZy7apfxlwM
oF2CqhbpHKB6a2MQYGmgL7HfSxkOHXVjnXhqXOVhiLfhd72eVuB9dMdAQGfDxqSAaFfrTzobsl8b
nwshWAA/tsJNlfziEInbTqZX8JDkr4bg3QdW2ONn2/tWkoEpBFhNLb2FLLB3IffC8lgcxl5Qjt12
zOYX0gkd1bhUA4Pur/XMeP8/5wyOlLt1KwzP6OOTLx/qojKwWjMCM5Z9aKzcSrlwqGtg/Vj4e6KL
r224hHhR079HB+HGfsR3HGdaSKbDb+FPKNehTfGf7Xz2/OhUWUtasLRat3YPW0DKMSStLbYMIP74
Zoh8hxDoqg49vwliaL9q5/cpETfWNc0iYH8/1qucoAPfRhk9lIoi4vd60gkSQI15VJRvTmvyRqv7
s2/v2Uy5ml9lgXbk/9bVA+GpoannxJJE2FHiaR9xiBV4ukFR6gzMJhSwJx0XPKjf/mFnR8TUNvaL
25COMcawMxM0ZhxPrWFCK8lfGBMe5jd5FbXzMFCOknJVn5EYK/YwkersDknj4frdSP2sGJ7Q3RqX
I1ZllZbsfC7flQ0mTLQ55xuKTmQwbp7N6y2lfzP36ndK5ZrLllqqzYNOQgNU0u34Y7i7wqhyCHR0
d+2AYekY4Ov57ZsD6ch4OCEZJThS5FXIEP67Q8Wva5f5GU7bUG5nfvaY/ggvUzWjDCL2BCLUGfl1
QMXTzpb7g9Z1/QpxKeCx81i5XSRiR5m/lPgvsRDTrApKIXHT46L2PA8o7mQ9TZ+DdKOi9hNrz60i
0l5Zpuw9obLSwGm0VfPUJSbQrJclIUkwrDY/ftfqDko/nn2qyDnR5V3jEIOfsyx+zgSSrsdDTiK+
Xdp1w+nmG4wM/0UAcRhvk8wVxe5ZoyOX3tH74etCEsv1jbDCVYc8r2OfaZT247BBUgzqx/vOhxLP
mIrMo+LPNpIPBYC/NTS+RS55WboFJsdpzxnVdkZ7KF9N3B2BI0Iw5vpl0Fk/r2PiMVuQVk6+X38s
0vp+mdkBJjcADoPa3Y9ZkJggTgoFx7PuKvEj7RMnYVejA/pgaMvJaoXsnVlavqmtL7KChZlF0hCc
EHSyGyYodth85E+kTFNOEBvzXb9U4Yzt2IL5Rgs3h09sEmFz60bGI6PEmGTV3lz0dFv/zt0uwlG9
Fopmpp/BfbksGGgHBltF8wY8342xJlIlIMTPKXyj9euL5mSWbPFMHWLR++v9+SSv240B8lpl592P
zXNTkyvjjDbhyuiPuJQZk+hXSyGOL9L8NHsGUy0tSplCmw1/PmPzq2DjlO3151nGHE6P1t9LPSgc
5AE/UGAeYv9gPNYS77RqvUsdBuq+aLSWZ+/SZt5GiCJmzpgb8L9P8OBUd0DaaM04QY7QX/WmfWE1
oDPjVI+3S6DxA+1WVC6rUgTV/Jdkq0EaFexPPA50mHB7cI43BJZv76yhm73djatNgA0AlzHuKIM9
iFuKU5+3UCqT6zXyQOox+WbVyP4Sq5iM/Ye3lY4B0oGuiAynQfrb/vTUK4iJwpQv74TRPfJwLFXt
UhRmaPMtxLLIo0HihmRVxRmw98YPBKbNS6zrKIVbz57GcD3f6SOVLhtydK/0CJzRHKLb9BMx//m5
PReE4FjWZJnangrseVssfAzQWbIy4YV2bEoP6N2JtIPH1cGY/rz/cAFSrISoPPSK9eQzctSRrfF4
J5Z3/xgoq2dp/4AxOaNmE4CVpNfesKEnXhgHlPMRRZka86v7xEtVdKF2PXzm0rDXEJ6frUfr0Q10
W1kBGiWugwjkHvRlnm5AOY+H96c19FFocAFkndoUU4CD7X/e22XICQexx5hp0r1bIuNPJc4wOYr9
2BzzdH9RirDSPJfSpTvP8p6zihFLCdkkHfkKFcZod2B//+M8Xr18B4Bmss3MgMBCiK+Gt4v8Rom9
SjSMWztzE/RyrGoi2wd/QqO2mbi2PmOjojuRScq81mdrOKBEYJInFDysFVS79WhefQTIO7TWIfZW
yarpZqiHO6g/Ru15pvJHqc6xyEvGGt5+82zx5cPw+tcXXVAnQSQaPDJ6X3qUrpJVjptH59P0LPLt
sTbCiAHfeX7cc6mIHVFOonsKTnaEJDzErJfFBK+KrC6KBjug0IXvb/O6zpM2tNuLwWYnUqJc0MmF
2w9rDZVi/Hr8n+mblqgv8ACXBJSGawJ+8aZMQuIXpIFwehSlv4xSzGU8qbG2NgzX+TTU4I5pwuXt
lsQx0XuQcAZkN3zU68sJUDbw5EneEt4JUASfY8tkvU1DNb5qjnFNIfENUiyOtDh4hm/8zN+kZKiw
Krhaf1M3QWS8IKpwKoMTLMHzb63qfDdH6PHQpw4PP78SHCq/5JL/lhqbvzsfKykNSdiTUrQIE6sV
jbr9+8m5kOpb4oL9uC1q2tpAiTLm220J+2ATcR4C801wmz4G9/qrkjJxyn9d7612oq/g8xXl8y72
MVvR88FmEblYUULVGb9FKwoauIUxvLcvl6MZNveUMkdFu9cv6H1oVRIIHsn22MwrBZ+nc1epDEta
ZXbk0Iyzkjqtj2ir1jhJQSPLfOqANIAsiOgwdZrJNh2b2G9QHIcgSUejywknYdyC2uwKb9TGT2+O
y/CTBIj5/sQToVPXDRDUu0ZrbIQSnsRYw35kBfcPwWmg2ONVCRnJzw+V039gedkuufRo3LHHW74V
sXAaz7WbT3LAjj6XJUaRmHUhpdzrBuijZ27eMJV7JV6iqCjo7GBMiAl3WsP7GvusQcPapBXf/+7Y
BwkNQCi+XVexM5TjHfjeq05LPIUL6hMjTJZNhpqyXiQ3hPYff75RqQ5MDHHG2lV2uykJ3Ew=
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
