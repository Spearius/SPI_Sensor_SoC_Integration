
`timescale 1ns / 1ps

module spi_controller_v1_0_S00_AXI #(parameter integer C_S_AXI_DATA_WIDTH = 32, parameter integer C_S_AXI_ADDR_WIDTH = 5)
    (
        input wire miso,
        input wire S_AXI_ACLK,
        input wire S_AXI_ARESETN,
        input wire [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_AWADDR,
        input wire [2:0] S_AXI_AWPROT,
        input wire S_AXI_AWVALID,
        input wire [C_S_AXI_DATA_WIDTH-1:0] S_AXI_WDATA,
        input wire [(C_S_AXI_DATA_WIDTH/8)-1:0] S_AXI_WSTRB,
        input wire S_AXI_WVALID,
        input wire S_AXI_BREADY,
        input wire [C_S_AXI_ADDR_WIDTH-1:0] S_AXI_ARADDR,
        input wire [2:0] S_AXI_ARPROT,
        input wire S_AXI_ARVALID,
        input wire S_AXI_RREADY,

        output wire sclk,
        output wire cs_n,
        output wire mosi,
        output wire S_AXI_AWREADY,
        output wire S_AXI_WREADY,
        output wire [1:0] S_AXI_BRESP,
        output wire S_AXI_BVALID,
        output wire S_AXI_ARREADY,
        output wire [C_S_AXI_DATA_WIDTH-1:0] S_AXI_RDATA,
        output wire [1:0] S_AXI_RRESP,
        output wire S_AXI_RVALID
    );

        // Internal AXI signals.
    reg [C_S_AXI_ADDR_WIDTH-1:0] axi_awaddr;
    reg axi_awready;
    reg axi_wready;
    reg [1:0] axi_bresp;
    reg axi_bvalid;
    reg [C_S_AXI_ADDR_WIDTH-1:0] axi_araddr;
    reg axi_arready;
    reg [C_S_AXI_DATA_WIDTH-1:0] axi_rdata;
    reg [1:0] axi_rresp;
    reg axi_rvalid;
    reg [C_S_AXI_DATA_WIDTH-1:0] reg_data_out;
    reg aw_en;

    wire slv_reg_rden;
    wire slv_reg_wren;

    // Address decoding parameters.
    localparam integer ADDR_LSB = (C_S_AXI_DATA_WIDTH/32) + 1;
    localparam integer OPT_MEM_ADDR_BITS = 2;

    // Internal SPI signals.
    reg spi_en;
    reg [7:0] clk_div;
    reg start;
    reg sw_rst;
    reg [15:0] tx_data;
    reg done_d;
    reg done_latched;
    reg [15:0] rx_data_latched;

    wire spi_rst_n;
    wire busy;
    wire done;
    wire [15:0] rx_data_wire;

    // SPI reset logic.
    assign spi_rst_n = S_AXI_ARESETN & ~sw_rst;

    // AXI output connections.
    assign S_AXI_AWREADY = axi_awready;
    assign S_AXI_WREADY = axi_wready;
    assign S_AXI_BRESP = axi_bresp;
    assign S_AXI_BVALID = axi_bvalid;
    assign S_AXI_ARREADY = axi_arready;
    assign S_AXI_RDATA = axi_rdata;
    assign S_AXI_RRESP = axi_rresp;
    assign S_AXI_RVALID = axi_rvalid;

    // AXI write address ready logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_awready <= 1'b0;
                    aw_en <= 1'b1;
                end
                
            else
                begin
                    if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
                        begin
                            axi_awready <= 1'b1;
                            aw_en <= 1'b0;
                        end
                        
                    else if (S_AXI_BREADY && axi_bvalid)
                        begin
                            aw_en <= 1'b1;
                            axi_awready <= 1'b0;
                        end
                        
                    else
                        begin
                            axi_awready <= 1'b0;
                        end
                end
        end

    // AXI write address latching.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_awaddr <= 0;
                end
                
            else
                begin
                    if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
                        begin
                            axi_awaddr <= S_AXI_AWADDR;
                        end
                end
        end

    // AXI write data ready logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_wready <= 1'b0;
                end
                
            else
                begin
                    if (~axi_wready && S_AXI_WVALID && S_AXI_AWVALID && aw_en)
                        begin
                            axi_wready <= 1'b1;
                        end
                        
                    else
                        begin
                            axi_wready <= 1'b0;
                        end
                end
        end

    // AXI register write enable.
    assign slv_reg_wren = axi_wready && S_AXI_WVALID && axi_awready && S_AXI_AWVALID;

    // SPI register write logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    spi_en <= 1'b0;
                    clk_div <= 8'h00;
                    start <= 1'b0;
                    sw_rst <= 1'b0;
                    tx_data <= 16'h0000;
                end
                
            else
                begin
                    // Self-clearing pulses.
                    start <= 1'b0;
                    sw_rst <= 1'b0;
        
                    if (slv_reg_wren)
                        begin
                            case (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])
            
                                // Software Reset Register (0x04).
                                3'h1:
                                    begin
                                        if (S_AXI_WSTRB[0])
                                            sw_rst <= S_AXI_WDATA[0];
                                    end
            
                                // SPI Control Register (0x08).
                                3'h2:
                                    begin
                                        if (S_AXI_WSTRB[0])
                                            begin
                                                spi_en <= S_AXI_WDATA[1];
                                                start <= S_AXI_WDATA[0];
                                            end
                                    end
            
                                // SPI Transmit Data Register (0x10).
                                3'h4:
                                    begin
                                        if (S_AXI_WSTRB[0])
                                            tx_data[7:0] <= S_AXI_WDATA[7:0];
                
                                        if (S_AXI_WSTRB[1])
                                            tx_data[15:8] <= S_AXI_WDATA[15:8];
                                    end
            
                                // SPI Clock Divider Register (0x18).
                                3'h6:
                                    begin
                                        if (S_AXI_WSTRB[0])
                                            clk_div <= S_AXI_WDATA[7:0];
                                    end
            
                                default:
                                    begin
                                        // No write operation
                                    end
                            endcase
                        end
                end
        end

    // AXI write response logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_bvalid <= 0;
                    axi_bresp <= 2'b0;
                end
                
            else
                begin
                    if (axi_awready && S_AXI_AWVALID && ~axi_bvalid && axi_wready && S_AXI_WVALID)
                        begin
                            axi_bvalid <= 1'b1;
                            axi_bresp <= 2'b0;
                        end
                        
                    else
                        begin
                            if (S_AXI_BREADY && axi_bvalid)
                                begin
                                    axi_bvalid <= 1'b0;
                                end
                        end
                end
        end

    // AXI read address ready and latching logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_arready <= 1'b0;
                    axi_araddr <= 32'b0;
                end
                
            else
                begin
                    if (~axi_arready && S_AXI_ARVALID && ~axi_rvalid)
                        begin
                            axi_arready <= 1'b1;
                            axi_araddr <= S_AXI_ARADDR;
                        end
                        
                    else
                        begin
                            axi_arready <= 1'b0;
                        end
                end
        end

    // AXI read response logic.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_rvalid <= 0;
                    axi_rresp <= 0;
                end
                
            else
                begin
                    if (axi_arready && S_AXI_ARVALID && ~axi_rvalid)
                        begin
                            axi_rvalid <= 1'b1;
                            axi_rresp <= 2'b0;
                        end
                        
                    else if (axi_rvalid && S_AXI_RREADY)
                        begin
                            axi_rvalid <= 1'b0;
                        end
                end
        end

    // AXI register read enable.
    assign slv_reg_rden = axi_arready & S_AXI_ARVALID & ~axi_rvalid;

    // SPI register read logic.
    always @(*)
        begin
            case (axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])    
                // FPGA Revision Register (0x00).
                3'h0:
                    reg_data_out = 32'h5200_0006;
    
                // Software Reset Register (0x04).
                3'h1:
                    reg_data_out = 32'h0000_0000;
    
                // SPI Control Register (0x08).
                3'h2:
                    reg_data_out = {30'b0, spi_en, 1'b0};
    
                // SPI Status Register (0x0C).
                3'h3:
                    reg_data_out = {30'b0, done_latched, busy};
    
                // SPI Transmit Data Register (0x10).
                3'h4:
                    reg_data_out = {16'b0, tx_data};
    
                // SPI Receive Data Register (0x14).
                3'h5:
                    reg_data_out = {16'b0, rx_data_latched};
    
                // SPI Clock Divider Register (0x18).
                3'h6:
                    reg_data_out = {24'b0, clk_div};
    
                default:
                    reg_data_out = 32'h0000_0000;    
            endcase
        end

    // AXI read data output.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    axi_rdata <= 0;
                end
                
            else
                begin
                    if (slv_reg_rden)
                        begin
                            axi_rdata <= reg_data_out;
                        end
                end
        end

    // SPI Master instantiation.
    spi_master spi_master_inst
        (
            .sys_clk(S_AXI_ACLK),
            .sys_rst_n(spi_rst_n),
            .spi_en(spi_en),
            .clk_div(clk_div),
            .start(start),
            .tx_data(tx_data),
            .miso(miso),

            .cs_n(cs_n),
            .sclk(sclk),
            .mosi(mosi),
            .rx_data(rx_data_wire),
            .busy(busy),
            .done(done)
        );

    // Latch DONE and received SPI data.
    always @(posedge S_AXI_ACLK)
        begin
            if (S_AXI_ARESETN == 1'b0)
                begin
                    done_d <= 1'b0;
                    done_latched <= 1'b0;
                    rx_data_latched <= 16'h0000;
                end
                
            else if (sw_rst)
                begin
                    done_d <= 1'b0;
                    done_latched <= 1'b0;
                    rx_data_latched <= 16'h0000;
                end
                
            else
                begin
                    // Delay DONE by one clock cycle.
                    done_d <= done;
        
                    if (done_d)
                        begin
                            done_latched <= 1'b1;
                            rx_data_latched <= rx_data_wire;
                        end
                        
                    else if (slv_reg_rden && (axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB] == 3'h3))
                        begin
                            done_latched <= 1'b0;
                        end
                end
        end

endmodule
