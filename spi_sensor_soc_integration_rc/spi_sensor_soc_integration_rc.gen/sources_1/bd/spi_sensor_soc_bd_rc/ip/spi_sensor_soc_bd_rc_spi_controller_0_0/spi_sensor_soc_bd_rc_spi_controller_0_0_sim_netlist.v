// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Sat Dec 12 19:08:42 2026
// Host        : CuestasStudio running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/SOC_Class/spi_sensor_soc_integration_rc/spi_sensor_soc_integration_rc.gen/sources_1/bd/spi_sensor_soc_bd_rc/ip/spi_sensor_soc_bd_rc_spi_controller_0_0/spi_sensor_soc_bd_rc_spi_controller_0_0_sim_netlist.v
// Design      : spi_sensor_soc_bd_rc_spi_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "spi_sensor_soc_bd_rc_spi_controller_0_0,spi_controller_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "spi_controller_v1_0,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module spi_sensor_soc_bd_rc_spi_controller_0_0
   (miso,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_rready,
    sclk,
    cs_n,
    mosi,
    s00_axi_awready,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid);
  input miso;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN spi_sensor_soc_bd_rc_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [4:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;
  output sclk;
  output cs_n;
  output mosi;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 7, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN spi_sensor_soc_bd_rc_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output s00_axi_rvalid;

  wire \<const0> ;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [28:0]\^s00_axi_rdata ;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rdata[31] = \<const0> ;
  assign s00_axi_rdata[30] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[29] = \<const0> ;
  assign s00_axi_rdata[28] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[27] = \<const0> ;
  assign s00_axi_rdata[26] = \<const0> ;
  assign s00_axi_rdata[25] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[24] = \<const0> ;
  assign s00_axi_rdata[23] = \<const0> ;
  assign s00_axi_rdata[22] = \<const0> ;
  assign s00_axi_rdata[21] = \<const0> ;
  assign s00_axi_rdata[20] = \<const0> ;
  assign s00_axi_rdata[19] = \<const0> ;
  assign s00_axi_rdata[18] = \<const0> ;
  assign s00_axi_rdata[17] = \<const0> ;
  assign s00_axi_rdata[16] = \<const0> ;
  assign s00_axi_rdata[15:0] = \^s00_axi_rdata [15:0];
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0 inst
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .axi_rvalid_reg(s00_axi_rvalid),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata({\^s00_axi_rdata [28],\^s00_axi_rdata [15:0]}),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_clk_div" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div
   (CO,
    fall_pulse,
    rise_pulse_reg_0,
    s00_axi_aclk,
    clk_div_en,
    s00_axi_aresetn,
    phase_reg_0,
    Q,
    SR);
  output [0:0]CO;
  output fall_pulse;
  output rise_pulse_reg_0;
  input s00_axi_aclk;
  input clk_div_en;
  input s00_axi_aresetn;
  input phase_reg_0;
  input [7:0]Q;
  input [0:0]SR;

  wire [0:0]CO;
  wire [7:0]Q;
  wire [0:0]SR;
  wire clk_div_en;
  wire \count0_inferred__0/i__carry_n_1 ;
  wire \count0_inferred__0/i__carry_n_2 ;
  wire \count0_inferred__0/i__carry_n_3 ;
  wire \count[7]_i_3_n_0 ;
  wire [7:0]count_reg;
  wire fall_pulse;
  wire fall_pulse_i_1_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [7:0]p_0_in;
  wire phase;
  wire phase_i_1_n_0;
  wire phase_reg_0;
  wire rise_pulse_i_1_n_0;
  wire rise_pulse_reg_0;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [3:0]\NLW_count0_inferred__0/i__carry_O_UNCONNECTED ;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \count0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({CO,\count0_inferred__0/i__carry_n_1 ,\count0_inferred__0/i__carry_n_2 ,\count0_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_count0_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(count_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count[1]_i_1 
       (.I0(count_reg[0]),
        .I1(count_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count[2]_i_1 
       (.I0(count_reg[0]),
        .I1(count_reg[1]),
        .I2(count_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count[3]_i_1 
       (.I0(count_reg[1]),
        .I1(count_reg[0]),
        .I2(count_reg[2]),
        .I3(count_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count[4]_i_1 
       (.I0(count_reg[2]),
        .I1(count_reg[0]),
        .I2(count_reg[1]),
        .I3(count_reg[3]),
        .I4(count_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count[5]_i_1 
       (.I0(count_reg[3]),
        .I1(count_reg[1]),
        .I2(count_reg[0]),
        .I3(count_reg[2]),
        .I4(count_reg[4]),
        .I5(count_reg[5]),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count[6]_i_1 
       (.I0(\count[7]_i_3_n_0 ),
        .I1(count_reg[6]),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count[7]_i_2 
       (.I0(\count[7]_i_3_n_0 ),
        .I1(count_reg[6]),
        .I2(count_reg[7]),
        .O(p_0_in[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \count[7]_i_3 
       (.I0(count_reg[5]),
        .I1(count_reg[3]),
        .I2(count_reg[1]),
        .I3(count_reg[0]),
        .I4(count_reg[2]),
        .I5(count_reg[4]),
        .O(\count[7]_i_3_n_0 ));
  FDRE \count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[0]),
        .Q(count_reg[0]),
        .R(SR));
  FDRE \count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[1]),
        .Q(count_reg[1]),
        .R(SR));
  FDRE \count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(count_reg[2]),
        .R(SR));
  FDRE \count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(count_reg[3]),
        .R(SR));
  FDRE \count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[4]),
        .Q(count_reg[4]),
        .R(SR));
  FDRE \count_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[5]),
        .Q(count_reg[5]),
        .R(SR));
  FDRE \count_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[6]),
        .Q(count_reg[6]),
        .R(SR));
  FDRE \count_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in[7]),
        .Q(count_reg[7]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h04000000)) 
    fall_pulse_i_1
       (.I0(phase),
        .I1(CO),
        .I2(phase_reg_0),
        .I3(s00_axi_aresetn),
        .I4(clk_div_en),
        .O(fall_pulse_i_1_n_0));
  FDRE fall_pulse_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(fall_pulse_i_1_n_0),
        .Q(fall_pulse),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_1
       (.I0(count_reg[6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(count_reg[7]),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_2
       (.I0(count_reg[4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(count_reg[5]),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_3
       (.I0(count_reg[2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(count_reg[3]),
        .O(i__carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    i__carry_i_4
       (.I0(count_reg[0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(count_reg[1]),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_5
       (.I0(count_reg[6]),
        .I1(Q[6]),
        .I2(count_reg[7]),
        .I3(Q[7]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_6
       (.I0(count_reg[4]),
        .I1(Q[4]),
        .I2(count_reg[5]),
        .I3(Q[5]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_7
       (.I0(count_reg[2]),
        .I1(Q[2]),
        .I2(count_reg[3]),
        .I3(Q[3]),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_8
       (.I0(count_reg[0]),
        .I1(Q[0]),
        .I2(count_reg[1]),
        .I3(Q[1]),
        .O(i__carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00006000)) 
    phase_i_1
       (.I0(phase),
        .I1(CO),
        .I2(clk_div_en),
        .I3(s00_axi_aresetn),
        .I4(phase_reg_0),
        .O(phase_i_1_n_0));
  FDRE phase_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(phase_i_1_n_0),
        .Q(phase),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h08000000)) 
    rise_pulse_i_1
       (.I0(phase),
        .I1(CO),
        .I2(phase_reg_0),
        .I3(s00_axi_aresetn),
        .I4(clk_div_en),
        .O(rise_pulse_i_1_n_0));
  FDRE rise_pulse_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rise_pulse_i_1_n_0),
        .Q(rise_pulse_reg_0),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0
   (S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    axi_rvalid_reg,
    s00_axi_rdata,
    cs_n,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output axi_rvalid_reg;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire axi_rvalid_reg;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI spi_controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0_S00_AXI" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI
   (S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    axi_rvalid_reg_0,
    s00_axi_rdata,
    cs_n,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output axi_rvalid_reg_0;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [4:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0;
  wire [7:0]clk_div;
  wire clk_div_1;
  wire cs_n;
  wire [1:1]data1;
  wire done_d;
  wire done_latched0__2;
  wire done_latched_i_1_n_0;
  wire miso;
  wire mosi;
  wire [2:0]p_0_in_0;
  wire [1:1]p_5_in;
  wire [15:0]reg_data_out;
  wire [15:0]rx_data;
  wire [15:0]rx_data_latched;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire slv_reg_rden;
  wire slv_reg_wren__2;
  wire spi_en_i_1_n_0;
  wire spi_en_i_2_n_0;
  wire spi_master_inst_n_3;
  wire spi_master_inst_n_5;
  wire start;
  wire start_i_1_n_0;
  wire sw_rst_i_1_n_0;
  wire sw_rst_i_2_n_0;
  wire sw_rst_reg_n_0;
  wire [15:0]tx_data;
  wire \tx_data[15]_i_1_n_0 ;
  wire \tx_data[7]_i_1_n_0 ;

  LUT6 #(
    .INIT(64'hBFFF8CCC8CCC8CCC)) 
    aw_en_i_1
       (.I0(S_AXI_AWREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_bvalid),
        .I5(s00_axi_bready),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(S_AXI_ARREADY),
        .I4(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(S_AXI_ARREADY),
        .I4(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(S_AXI_ARREADY),
        .I4(axi_araddr[4]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(axi_araddr[4]),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h04)) 
    axi_arready_i_1
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in_0[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in_0[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in_0[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(p_0_in_0[2]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_awready_i_2
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_AWREADY),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h00008000FFFF8000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_wvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_bvalid),
        .I5(s00_axi_bready),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[0]_i_2 
       (.I0(clk_div[0]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[0]),
        .I3(axi_araddr[2]),
        .I4(tx_data[0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[10]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[10]),
        .I3(axi_araddr[2]),
        .I4(tx_data[10]),
        .O(reg_data_out[10]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[11]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[11]),
        .I3(axi_araddr[2]),
        .I4(tx_data[11]),
        .O(reg_data_out[11]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[12]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[12]),
        .I3(axi_araddr[2]),
        .I4(tx_data[12]),
        .O(reg_data_out[12]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[13]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[13]),
        .I3(axi_araddr[2]),
        .I4(tx_data[13]),
        .O(reg_data_out[13]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[14]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[14]),
        .I3(axi_araddr[2]),
        .I4(tx_data[14]),
        .O(reg_data_out[14]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[15]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[15]),
        .I3(axi_araddr[2]),
        .I4(tx_data[15]),
        .O(reg_data_out[15]));
  LUT6 #(
    .INIT(64'hB8B88888BB88BBBB)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(axi_araddr[4]),
        .I2(data1),
        .I3(p_5_in),
        .I4(axi_araddr[3]),
        .I5(axi_araddr[2]),
        .O(reg_data_out[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_2 
       (.I0(clk_div[1]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[1]),
        .I3(axi_araddr[2]),
        .I4(tx_data[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000CC00AA00F0FF)) 
    \axi_rdata[2]_i_1 
       (.I0(clk_div[2]),
        .I1(rx_data_latched[2]),
        .I2(tx_data[2]),
        .I3(axi_araddr[4]),
        .I4(axi_araddr[3]),
        .I5(axi_araddr[2]),
        .O(reg_data_out[2]));
  LUT3 #(
    .INIT(8'h40)) 
    \axi_rdata[30]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .O(slv_reg_rden));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \axi_rdata[30]_i_2 
       (.I0(axi_araddr[2]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .O(\axi_rdata[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[3]_i_1 
       (.I0(axi_araddr[4]),
        .I1(tx_data[3]),
        .I2(axi_araddr[2]),
        .I3(rx_data_latched[3]),
        .I4(axi_araddr[3]),
        .I5(clk_div[3]),
        .O(reg_data_out[3]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[4]_i_1 
       (.I0(axi_araddr[4]),
        .I1(tx_data[4]),
        .I2(axi_araddr[2]),
        .I3(rx_data_latched[4]),
        .I4(axi_araddr[3]),
        .I5(clk_div[4]),
        .O(reg_data_out[4]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[5]_i_1 
       (.I0(axi_araddr[4]),
        .I1(tx_data[5]),
        .I2(axi_araddr[2]),
        .I3(rx_data_latched[5]),
        .I4(axi_araddr[3]),
        .I5(clk_div[5]),
        .O(reg_data_out[5]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[6]_i_1 
       (.I0(axi_araddr[4]),
        .I1(tx_data[6]),
        .I2(axi_araddr[2]),
        .I3(rx_data_latched[6]),
        .I4(axi_araddr[3]),
        .I5(clk_div[6]),
        .O(reg_data_out[6]));
  LUT6 #(
    .INIT(64'h0A0AA8080000A808)) 
    \axi_rdata[7]_i_1 
       (.I0(axi_araddr[4]),
        .I1(tx_data[7]),
        .I2(axi_araddr[2]),
        .I3(rx_data_latched[7]),
        .I4(axi_araddr[3]),
        .I5(clk_div[7]),
        .O(reg_data_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[8]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[8]),
        .I3(axi_araddr[2]),
        .I4(tx_data[8]),
        .O(reg_data_out[8]));
  LUT5 #(
    .INIT(32'h20222000)) 
    \axi_rdata[9]_i_1 
       (.I0(axi_araddr[4]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[9]),
        .I3(axi_araddr[2]),
        .I4(tx_data[9]),
        .O(reg_data_out[9]));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(\axi_rdata[30]_i_2_n_0 ),
        .Q(s00_axi_rdata[16]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h0F88)) 
    axi_rvalid_i_1
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(s00_axi_rready),
        .I3(axi_rvalid_reg_0),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_wready_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_WREADY),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h00800000)) 
    \clk_div[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[1]),
        .I2(s00_axi_wstrb[0]),
        .I3(p_0_in_0[0]),
        .I4(p_0_in_0[2]),
        .O(clk_div_1));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \clk_div[7]_i_2 
       (.I0(s00_axi_wvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_awvalid),
        .O(slv_reg_wren__2));
  FDRE \clk_div_reg[0] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[0]),
        .Q(clk_div[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[1] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[1]),
        .Q(clk_div[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[2] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[2]),
        .Q(clk_div[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[3] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[3]),
        .Q(clk_div[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[4] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[4]),
        .Q(clk_div[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[5] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[5]),
        .Q(clk_div[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[6] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[6]),
        .Q(clk_div[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[7] 
       (.C(s00_axi_aclk),
        .CE(clk_div_1),
        .D(s00_axi_wdata[7]),
        .Q(clk_div[7]),
        .R(axi_awready_i_1_n_0));
  FDRE done_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_master_inst_n_5),
        .Q(done_d),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h0000F200)) 
    done_latched_i_1
       (.I0(data1),
        .I1(done_latched0__2),
        .I2(done_d),
        .I3(s00_axi_aresetn),
        .I4(sw_rst_reg_n_0),
        .O(done_latched_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000008000000)) 
    done_latched_i_2
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[2]),
        .I5(axi_araddr[4]),
        .O(done_latched0__2));
  FDRE done_latched_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(done_latched_i_1_n_0),
        .Q(data1),
        .R(1'b0));
  FDRE \rx_data_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[0]),
        .Q(rx_data_latched[0]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[10]),
        .Q(rx_data_latched[10]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[11]),
        .Q(rx_data_latched[11]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[12]),
        .Q(rx_data_latched[12]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[13]),
        .Q(rx_data_latched[13]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[14]),
        .Q(rx_data_latched[14]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[15]),
        .Q(rx_data_latched[15]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[1]),
        .Q(rx_data_latched[1]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[2]),
        .Q(rx_data_latched[2]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[3]),
        .Q(rx_data_latched[3]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[4]),
        .Q(rx_data_latched[4]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[5]),
        .Q(rx_data_latched[5]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[6]),
        .Q(rx_data_latched[6]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[7]),
        .Q(rx_data_latched[7]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[8]),
        .Q(rx_data_latched[8]),
        .R(spi_master_inst_n_3));
  FDRE \rx_data_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data[9]),
        .Q(rx_data_latched[9]),
        .R(spi_master_inst_n_3));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    spi_en_i_1
       (.I0(s00_axi_wdata[1]),
        .I1(slv_reg_wren__2),
        .I2(s00_axi_wstrb[0]),
        .I3(p_0_in_0[1]),
        .I4(spi_en_i_2_n_0),
        .I5(p_5_in),
        .O(spi_en_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    spi_en_i_2
       (.I0(p_0_in_0[2]),
        .I1(p_0_in_0[0]),
        .O(spi_en_i_2_n_0));
  FDRE spi_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_en_i_1_n_0),
        .Q(p_5_in),
        .R(axi_awready_i_1_n_0));
  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master spi_master_inst
       (.D(reg_data_out[0]),
        .\FSM_onehot_state_reg[1] (spi_master_inst_n_5),
        .Q(clk_div),
        .SR(spi_master_inst_n_3),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[0] (\axi_rdata[0]_i_2_n_0 ),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .p_5_in(p_5_in),
        .\rx_data_reg[15] (rx_data),
        .\rx_shift_reg[0] (sw_rst_reg_n_0),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .start(start),
        .\tx_shift_reg[15] (tx_data));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    start_i_1
       (.I0(s00_axi_wdata[0]),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in_0[1]),
        .I3(p_0_in_0[2]),
        .I4(p_0_in_0[0]),
        .I5(sw_rst_i_2_n_0),
        .O(start_i_1_n_0));
  FDRE start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(start_i_1_n_0),
        .Q(start),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    sw_rst_i_1
       (.I0(s00_axi_wdata[0]),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(p_0_in_0[1]),
        .I5(sw_rst_i_2_n_0),
        .O(sw_rst_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    sw_rst_i_2
       (.I0(s00_axi_aresetn),
        .I1(s00_axi_awvalid),
        .I2(S_AXI_WREADY),
        .I3(S_AXI_AWREADY),
        .I4(s00_axi_wvalid),
        .O(sw_rst_i_2_n_0));
  FDRE sw_rst_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sw_rst_i_1_n_0),
        .Q(sw_rst_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \tx_data[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(s00_axi_wstrb[1]),
        .O(\tx_data[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \tx_data[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in_0[1]),
        .I2(p_0_in_0[0]),
        .I3(p_0_in_0[2]),
        .I4(s00_axi_wstrb[0]),
        .O(\tx_data[7]_i_1_n_0 ));
  FDRE \tx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(tx_data[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(tx_data[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(tx_data[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(tx_data[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(tx_data[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(tx_data[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(tx_data[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(tx_data[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(tx_data[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(tx_data[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(tx_data[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(tx_data[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(tx_data[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(tx_data[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(tx_data[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(tx_data[9]),
        .R(axi_awready_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "spi_cs_ctrl" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl
   (cs_n,
    cs_n_reg_0,
    s00_axi_aclk);
  output cs_n;
  input cs_n_reg_0;
  input s00_axi_aclk;

  wire cs_n;
  wire cs_n_reg_0;
  wire s00_axi_aclk;

  FDRE cs_n_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(cs_n_reg_0),
        .Q(cs_n),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_fsm" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm
   (assert_cs,
    sclk,
    clk_div_en,
    \FSM_onehot_state_reg[2]_0 ,
    done,
    E,
    \FSM_onehot_state_reg[2]_1 ,
    load_reg_0,
    D,
    \axi_araddr_reg[4] ,
    \FSM_onehot_state_reg[1]_0 ,
    s00_axi_aclk,
    SR,
    s00_axi_aresetn,
    cs_n_reg,
    CO,
    start,
    p_5_in,
    sclk_reg_0,
    fall_pulse,
    cs_n,
    \tx_shift_reg[15] ,
    Q,
    \axi_rdata_reg[0] ,
    axi_araddr);
  output assert_cs;
  output sclk;
  output clk_div_en;
  output [0:0]\FSM_onehot_state_reg[2]_0 ;
  output done;
  output [0:0]E;
  output [0:0]\FSM_onehot_state_reg[2]_1 ;
  output load_reg_0;
  output [15:0]D;
  output [0:0]\axi_araddr_reg[4] ;
  output \FSM_onehot_state_reg[1]_0 ;
  input s00_axi_aclk;
  input [0:0]SR;
  input s00_axi_aresetn;
  input cs_n_reg;
  input [0:0]CO;
  input start;
  input [0:0]p_5_in;
  input sclk_reg_0;
  input fall_pulse;
  input cs_n;
  input [15:0]\tx_shift_reg[15] ;
  input [14:0]Q;
  input \axi_rdata_reg[0] ;
  input [2:0]axi_araddr;

  wire [0:0]CO;
  wire [15:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  wire \FSM_onehot_state[2]_i_3_n_0 ;
  wire \FSM_onehot_state[2]_i_4_n_0 ;
  wire \FSM_onehot_state_reg[1]_0 ;
  wire [0:0]\FSM_onehot_state_reg[2]_0 ;
  wire [0:0]\FSM_onehot_state_reg[2]_1 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire [0:0]\axi_araddr_reg[4] ;
  wire \axi_rdata_reg[0] ;
  wire [4:0]bit_count;
  wire \bit_count[0]_i_1_n_0 ;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[2]_i_1_n_0 ;
  wire \bit_count[3]_i_1_n_0 ;
  wire \bit_count[4]_i_2_n_0 ;
  wire bit_count_0;
  wire clk_div_en;
  wire cs_n;
  wire cs_n_reg;
  wire done;
  wire fall_pulse;
  wire load_i_1_n_0;
  wire load_reg_0;
  wire [0:0]p_5_in;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire sclk_i_2_n_0;
  wire sclk_reg_0;
  wire start;
  wire [15:0]\tx_shift_reg[15] ;

  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(done),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(clk_div_en),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(done),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(clk_div_en),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFAEAAAAAA)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(done),
        .I1(clk_div_en),
        .I2(fall_pulse),
        .I3(sclk_reg_0),
        .I4(\FSM_onehot_state[2]_i_3_n_0 ),
        .I5(\FSM_onehot_state[2]_i_4_n_0 ),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h40000000)) 
    \FSM_onehot_state[2]_i_3 
       (.I0(bit_count[4]),
        .I1(bit_count[3]),
        .I2(bit_count[2]),
        .I3(bit_count[0]),
        .I4(bit_count[1]),
        .O(\FSM_onehot_state[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \FSM_onehot_state[2]_i_4 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(p_5_in),
        .I2(start),
        .O(\FSM_onehot_state[2]_i_4_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(done),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:100,DONE:010," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(clk_div_en),
        .R(SR));
  LUT5 #(
    .INIT(32'h88B88888)) 
    \axi_rdata[0]_i_1 
       (.I0(\axi_rdata_reg[0] ),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[1]),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .I4(axi_araddr[0]),
        .O(\axi_araddr_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \bit_count[0]_i_1 
       (.I0(clk_div_en),
        .I1(bit_count[0]),
        .O(\bit_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \bit_count[1]_i_1 
       (.I0(clk_div_en),
        .I1(bit_count[1]),
        .I2(bit_count[0]),
        .O(\bit_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \bit_count[2]_i_1 
       (.I0(clk_div_en),
        .I1(bit_count[2]),
        .I2(bit_count[0]),
        .I3(bit_count[1]),
        .O(\bit_count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \bit_count[3]_i_1 
       (.I0(clk_div_en),
        .I1(bit_count[3]),
        .I2(bit_count[2]),
        .I3(bit_count[0]),
        .I4(bit_count[1]),
        .O(\bit_count[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8080FF8080808080)) 
    \bit_count[4]_i_1 
       (.I0(start),
        .I1(p_5_in),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(sclk_reg_0),
        .I4(fall_pulse),
        .I5(clk_div_en),
        .O(bit_count_0));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \bit_count[4]_i_2 
       (.I0(clk_div_en),
        .I1(bit_count[4]),
        .I2(bit_count[3]),
        .I3(bit_count[1]),
        .I4(bit_count[0]),
        .I5(bit_count[2]),
        .O(\bit_count[4]_i_2_n_0 ));
  FDRE \bit_count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(bit_count_0),
        .D(\bit_count[0]_i_1_n_0 ),
        .Q(bit_count[0]),
        .R(SR));
  FDRE \bit_count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(bit_count_0),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(bit_count[1]),
        .R(SR));
  FDRE \bit_count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(bit_count_0),
        .D(\bit_count[2]_i_1_n_0 ),
        .Q(bit_count[2]),
        .R(SR));
  FDRE \bit_count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(bit_count_0),
        .D(\bit_count[3]_i_1_n_0 ),
        .Q(bit_count[3]),
        .R(SR));
  FDRE \bit_count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(bit_count_0),
        .D(\bit_count[4]_i_2_n_0 ),
        .Q(bit_count[4]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFFF7)) 
    \count[7]_i_1 
       (.I0(clk_div_en),
        .I1(s00_axi_aresetn),
        .I2(cs_n_reg),
        .I3(CO),
        .O(\FSM_onehot_state_reg[2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFFF4F)) 
    cs_n_i_1
       (.I0(assert_cs),
        .I1(cs_n),
        .I2(s00_axi_aresetn),
        .I3(cs_n_reg),
        .I4(done),
        .O(load_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h08)) 
    done_d_i_1
       (.I0(done),
        .I1(s00_axi_aresetn),
        .I2(cs_n_reg),
        .O(\FSM_onehot_state_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h00008000)) 
    load_i_1
       (.I0(start),
        .I1(p_5_in),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(s00_axi_aresetn),
        .I4(cs_n_reg),
        .O(load_i_1_n_0));
  FDRE load_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(load_i_1_n_0),
        .Q(assert_cs),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_shift[15]_i_1 
       (.I0(clk_div_en),
        .I1(sclk_reg_0),
        .O(\FSM_onehot_state_reg[2]_1 ));
  LUT6 #(
    .INIT(64'hFFFFBBFFFFFFAAEA)) 
    sclk_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(clk_div_en),
        .I2(sclk_reg_0),
        .I3(fall_pulse),
        .I4(done),
        .I5(sclk),
        .O(sclk_i_2_n_0));
  FDSE sclk_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sclk_i_2_n_0),
        .Q(sclk),
        .S(SR));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_shift[0]_i_1 
       (.I0(assert_cs),
        .I1(\tx_shift_reg[15] [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[10]_i_1 
       (.I0(\tx_shift_reg[15] [10]),
        .I1(assert_cs),
        .I2(Q[9]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[11]_i_1 
       (.I0(\tx_shift_reg[15] [11]),
        .I1(assert_cs),
        .I2(Q[10]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[12]_i_1 
       (.I0(\tx_shift_reg[15] [12]),
        .I1(assert_cs),
        .I2(Q[11]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[13]_i_1 
       (.I0(\tx_shift_reg[15] [13]),
        .I1(assert_cs),
        .I2(Q[12]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[14]_i_1 
       (.I0(\tx_shift_reg[15] [14]),
        .I1(assert_cs),
        .I2(Q[13]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \tx_shift[15]_i_1 
       (.I0(assert_cs),
        .I1(fall_pulse),
        .I2(clk_div_en),
        .O(E));
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[15]_i_2 
       (.I0(\tx_shift_reg[15] [15]),
        .I1(assert_cs),
        .I2(Q[14]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[1]_i_1 
       (.I0(\tx_shift_reg[15] [1]),
        .I1(assert_cs),
        .I2(Q[0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[2]_i_1 
       (.I0(\tx_shift_reg[15] [2]),
        .I1(assert_cs),
        .I2(Q[1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[3]_i_1 
       (.I0(\tx_shift_reg[15] [3]),
        .I1(assert_cs),
        .I2(Q[2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[4]_i_1 
       (.I0(\tx_shift_reg[15] [4]),
        .I1(assert_cs),
        .I2(Q[3]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[5]_i_1 
       (.I0(\tx_shift_reg[15] [5]),
        .I1(assert_cs),
        .I2(Q[4]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[6]_i_1 
       (.I0(\tx_shift_reg[15] [6]),
        .I1(assert_cs),
        .I2(Q[5]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[7]_i_1 
       (.I0(\tx_shift_reg[15] [7]),
        .I1(assert_cs),
        .I2(Q[6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[8]_i_1 
       (.I0(\tx_shift_reg[15] [8]),
        .I1(assert_cs),
        .I2(Q[7]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[9]_i_1 
       (.I0(\tx_shift_reg[15] [9]),
        .I1(assert_cs),
        .I2(Q[8]),
        .O(D[9]));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master
   (mosi,
    cs_n,
    sclk,
    SR,
    D,
    \FSM_onehot_state_reg[1] ,
    \rx_data_reg[15] ,
    s00_axi_aclk,
    \rx_shift_reg[0] ,
    s00_axi_aresetn,
    start,
    p_5_in,
    Q,
    \tx_shift_reg[15] ,
    \axi_rdata_reg[0] ,
    axi_araddr,
    miso);
  output mosi;
  output cs_n;
  output sclk;
  output [0:0]SR;
  output [0:0]D;
  output \FSM_onehot_state_reg[1] ;
  output [15:0]\rx_data_reg[15] ;
  input s00_axi_aclk;
  input \rx_shift_reg[0] ;
  input s00_axi_aresetn;
  input start;
  input [0:0]p_5_in;
  input [7:0]Q;
  input [15:0]\tx_shift_reg[15] ;
  input \axi_rdata_reg[0] ;
  input [2:0]axi_araddr;
  input miso;

  wire [0:0]D;
  wire \FSM_onehot_state_reg[1] ;
  wire [7:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire \axi_rdata_reg[0] ;
  wire clk_div_en;
  wire clk_div_inst_n_0;
  wire clk_div_inst_n_2;
  wire cs_n;
  wire done;
  wire fall_pulse;
  wire fsm_inst_n_3;
  wire fsm_inst_n_5;
  wire fsm_inst_n_7;
  wire miso;
  wire mosi;
  wire [15:0]p_2_in;
  wire [0:0]p_5_in;
  wire rise_en;
  wire [15:0]\rx_data_reg[15] ;
  wire \rx_shift_reg[0] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire shift_reg_inst_n_10;
  wire shift_reg_inst_n_11;
  wire shift_reg_inst_n_12;
  wire shift_reg_inst_n_13;
  wire shift_reg_inst_n_14;
  wire shift_reg_inst_n_15;
  wire shift_reg_inst_n_16;
  wire shift_reg_inst_n_2;
  wire shift_reg_inst_n_3;
  wire shift_reg_inst_n_4;
  wire shift_reg_inst_n_5;
  wire shift_reg_inst_n_6;
  wire shift_reg_inst_n_7;
  wire shift_reg_inst_n_8;
  wire shift_reg_inst_n_9;
  wire start;
  wire [15:0]\tx_shift_reg[15] ;

  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div clk_div_inst
       (.CO(clk_div_inst_n_0),
        .Q(Q),
        .SR(fsm_inst_n_3),
        .clk_div_en(clk_div_en),
        .fall_pulse(fall_pulse),
        .phase_reg_0(\rx_shift_reg[0] ),
        .rise_pulse_reg_0(clk_div_inst_n_2),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl cs_ctrl_inst
       (.cs_n(cs_n),
        .cs_n_reg_0(fsm_inst_n_7),
        .s00_axi_aclk(s00_axi_aclk));
  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm fsm_inst
       (.CO(clk_div_inst_n_0),
        .D(p_2_in),
        .E(fsm_inst_n_5),
        .\FSM_onehot_state_reg[1]_0 (\FSM_onehot_state_reg[1] ),
        .\FSM_onehot_state_reg[2]_0 (fsm_inst_n_3),
        .\FSM_onehot_state_reg[2]_1 (rise_en),
        .Q({shift_reg_inst_n_2,shift_reg_inst_n_3,shift_reg_inst_n_4,shift_reg_inst_n_5,shift_reg_inst_n_6,shift_reg_inst_n_7,shift_reg_inst_n_8,shift_reg_inst_n_9,shift_reg_inst_n_10,shift_reg_inst_n_11,shift_reg_inst_n_12,shift_reg_inst_n_13,shift_reg_inst_n_14,shift_reg_inst_n_15,shift_reg_inst_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .axi_araddr(axi_araddr),
        .\axi_araddr_reg[4] (D),
        .\axi_rdata_reg[0] (\axi_rdata_reg[0] ),
        .clk_div_en(clk_div_en),
        .cs_n(cs_n),
        .cs_n_reg(\rx_shift_reg[0] ),
        .done(done),
        .fall_pulse(fall_pulse),
        .load_reg_0(fsm_inst_n_7),
        .p_5_in(p_5_in),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .sclk_reg_0(clk_div_inst_n_2),
        .start(start),
        .\tx_shift_reg[15] (\tx_shift_reg[15] ));
  spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg shift_reg_inst
       (.D(p_2_in),
        .E(fsm_inst_n_5),
        .Q({shift_reg_inst_n_2,shift_reg_inst_n_3,shift_reg_inst_n_4,shift_reg_inst_n_5,shift_reg_inst_n_6,shift_reg_inst_n_7,shift_reg_inst_n_8,shift_reg_inst_n_9,shift_reg_inst_n_10,shift_reg_inst_n_11,shift_reg_inst_n_12,shift_reg_inst_n_13,shift_reg_inst_n_14,shift_reg_inst_n_15,shift_reg_inst_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .clk_div_en(clk_div_en),
        .fall_pulse(fall_pulse),
        .miso(miso),
        .mosi(mosi),
        .\rx_data_reg[15]_0 (\rx_data_reg[15] ),
        .\rx_data_reg[15]_1 (done),
        .\rx_shift_reg[0]_0 (\rx_shift_reg[0] ),
        .\rx_shift_reg[15]_0 (rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
endmodule

(* ORIG_REF_NAME = "spi_shift_reg" *) 
module spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg
   (mosi,
    SR,
    Q,
    \rx_data_reg[15]_0 ,
    s00_axi_aclk,
    \rx_shift_reg[0]_0 ,
    s00_axi_aresetn,
    assert_cs,
    clk_div_en,
    fall_pulse,
    E,
    D,
    \rx_shift_reg[15]_0 ,
    miso,
    \rx_data_reg[15]_1 );
  output mosi;
  output [0:0]SR;
  output [14:0]Q;
  output [15:0]\rx_data_reg[15]_0 ;
  input s00_axi_aclk;
  input \rx_shift_reg[0]_0 ;
  input s00_axi_aresetn;
  input assert_cs;
  input clk_div_en;
  input fall_pulse;
  input [0:0]E;
  input [15:0]D;
  input [0:0]\rx_shift_reg[15]_0 ;
  input miso;
  input [0:0]\rx_data_reg[15]_1 ;

  wire [15:0]D;
  wire [0:0]E;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire clk_div_en;
  wire fall_pulse;
  wire miso;
  wire mosi;
  wire mosi_i_1_n_0;
  wire p_1_in;
  wire [15:0]\rx_data_reg[15]_0 ;
  wire [0:0]\rx_data_reg[15]_1 ;
  wire [15:0]rx_shift;
  wire \rx_shift_reg[0]_0 ;
  wire [0:0]\rx_shift_reg[15]_0 ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;

  LUT6 #(
    .INIT(64'h00000000BAAA8AAA)) 
    mosi_i_1
       (.I0(mosi),
        .I1(assert_cs),
        .I2(clk_div_en),
        .I3(fall_pulse),
        .I4(p_1_in),
        .I5(SR),
        .O(mosi_i_1_n_0));
  FDRE mosi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_i_1_n_0),
        .Q(mosi),
        .R(1'b0));
  FDRE \rx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[0]),
        .Q(\rx_data_reg[15]_0 [0]),
        .R(SR));
  FDRE \rx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[10]),
        .Q(\rx_data_reg[15]_0 [10]),
        .R(SR));
  FDRE \rx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[11]),
        .Q(\rx_data_reg[15]_0 [11]),
        .R(SR));
  FDRE \rx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[12]),
        .Q(\rx_data_reg[15]_0 [12]),
        .R(SR));
  FDRE \rx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[13]),
        .Q(\rx_data_reg[15]_0 [13]),
        .R(SR));
  FDRE \rx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[14]),
        .Q(\rx_data_reg[15]_0 [14]),
        .R(SR));
  FDRE \rx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[15]),
        .Q(\rx_data_reg[15]_0 [15]),
        .R(SR));
  FDRE \rx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[1]),
        .Q(\rx_data_reg[15]_0 [1]),
        .R(SR));
  FDRE \rx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[2]),
        .Q(\rx_data_reg[15]_0 [2]),
        .R(SR));
  FDRE \rx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[3]),
        .Q(\rx_data_reg[15]_0 [3]),
        .R(SR));
  FDRE \rx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[4]),
        .Q(\rx_data_reg[15]_0 [4]),
        .R(SR));
  FDRE \rx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[5]),
        .Q(\rx_data_reg[15]_0 [5]),
        .R(SR));
  FDRE \rx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[6]),
        .Q(\rx_data_reg[15]_0 [6]),
        .R(SR));
  FDRE \rx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[7]),
        .Q(\rx_data_reg[15]_0 [7]),
        .R(SR));
  FDRE \rx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[8]),
        .Q(\rx_data_reg[15]_0 [8]),
        .R(SR));
  FDRE \rx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[9]),
        .Q(\rx_data_reg[15]_0 [9]),
        .R(SR));
  FDRE \rx_shift_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(miso),
        .Q(rx_shift[0]),
        .R(SR));
  FDRE \rx_shift_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[9]),
        .Q(rx_shift[10]),
        .R(SR));
  FDRE \rx_shift_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[10]),
        .Q(rx_shift[11]),
        .R(SR));
  FDRE \rx_shift_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[11]),
        .Q(rx_shift[12]),
        .R(SR));
  FDRE \rx_shift_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[12]),
        .Q(rx_shift[13]),
        .R(SR));
  FDRE \rx_shift_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[13]),
        .Q(rx_shift[14]),
        .R(SR));
  FDRE \rx_shift_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[14]),
        .Q(rx_shift[15]),
        .R(SR));
  FDRE \rx_shift_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[0]),
        .Q(rx_shift[1]),
        .R(SR));
  FDRE \rx_shift_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[1]),
        .Q(rx_shift[2]),
        .R(SR));
  FDRE \rx_shift_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[2]),
        .Q(rx_shift[3]),
        .R(SR));
  FDRE \rx_shift_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[3]),
        .Q(rx_shift[4]),
        .R(SR));
  FDRE \rx_shift_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[4]),
        .Q(rx_shift[5]),
        .R(SR));
  FDRE \rx_shift_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[5]),
        .Q(rx_shift[6]),
        .R(SR));
  FDRE \rx_shift_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[6]),
        .Q(rx_shift[7]),
        .R(SR));
  FDRE \rx_shift_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[7]),
        .Q(rx_shift[8]),
        .R(SR));
  FDRE \rx_shift_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[8]),
        .Q(rx_shift[9]),
        .R(SR));
  LUT2 #(
    .INIT(4'hB)) 
    sclk_i_1
       (.I0(\rx_shift_reg[0]_0 ),
        .I1(s00_axi_aresetn),
        .O(SR));
  FDRE \tx_shift_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE \tx_shift_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[10]),
        .Q(Q[10]),
        .R(SR));
  FDRE \tx_shift_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[11]),
        .Q(Q[11]),
        .R(SR));
  FDRE \tx_shift_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[12]),
        .Q(Q[12]),
        .R(SR));
  FDRE \tx_shift_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[13]),
        .Q(Q[13]),
        .R(SR));
  FDRE \tx_shift_reg[14] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[14]),
        .Q(Q[14]),
        .R(SR));
  FDRE \tx_shift_reg[15] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[15]),
        .Q(p_1_in),
        .R(SR));
  FDRE \tx_shift_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE \tx_shift_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE \tx_shift_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE \tx_shift_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE \tx_shift_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE \tx_shift_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE \tx_shift_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  FDRE \tx_shift_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[8]),
        .Q(Q[8]),
        .R(SR));
  FDRE \tx_shift_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[9]),
        .Q(Q[9]),
        .R(SR));
endmodule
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
