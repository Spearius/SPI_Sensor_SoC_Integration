`timescale 1ns / 1ps

module tb_spi_controller_v1_0;

    // AXI clock and reset
    logic s00_axi_aclk = 0;
    logic s00_axi_aresetn;

    // AXI write address signals
    logic [4:0] s00_axi_awaddr;
    logic [2:0] s00_axi_awprot;
    logic s00_axi_awvalid;
    wire s00_axi_awready;

    // AXI write data signals
    logic [31:0] s00_axi_wdata;
    logic [3:0] s00_axi_wstrb;
    logic s00_axi_wvalid;
    wire s00_axi_wready;

    // AXI write response signals
    wire [1:0] s00_axi_bresp;
    wire s00_axi_bvalid;
    logic s00_axi_bready;

    // AXI read address signals
    logic [4:0] s00_axi_araddr;
    logic [2:0] s00_axi_arprot;
    logic s00_axi_arvalid;
    wire s00_axi_arready;

    // AXI read data signals
    wire [31:0] s00_axi_rdata;
    wire [1:0] s00_axi_rresp;
    wire s00_axi_rvalid;
    logic s00_axi_rready;

    // SPI signals
    wire sclk;
    wire cs_n;
    wire mosi;
    logic miso = 0;

    // Register addresses
    localparam FPGA_REV_REG    = 5'h00;
    localparam SW_RST_REG      = 5'h04;
    localparam SPI_CTRL_REG    = 5'h08;
    localparam SPI_STATUS_REG  = 5'h0C;
    localparam SPI_TX_REG      = 5'h10;
    localparam SPI_RX_REG      = 5'h14;
    localparam SPI_CLK_DIV_REG = 5'h18;

    // Testbench variables
    logic [31:0] read_data;
    logic [15:0] miso_pattern = 16'h1940;
    integer bit_index = 0;
    integer test_count = 0;

    // 50 MHz clock generation
    always #10 s00_axi_aclk = ~s00_axi_aclk;

    // Device under test
    spi_controller_v1_0 DUT
        (
            .sclk(sclk),
            .cs_n(cs_n),
            .mosi(mosi),
            .miso(miso),

            .s00_axi_aclk(s00_axi_aclk),
            .s00_axi_aresetn(s00_axi_aresetn),
            .s00_axi_awaddr(s00_axi_awaddr),
            .s00_axi_awprot(s00_axi_awprot),
            .s00_axi_awvalid(s00_axi_awvalid),
            .s00_axi_awready(s00_axi_awready),
            .s00_axi_wdata(s00_axi_wdata),
            .s00_axi_wstrb(s00_axi_wstrb),
            .s00_axi_wvalid(s00_axi_wvalid),
            .s00_axi_wready(s00_axi_wready),
            .s00_axi_bresp(s00_axi_bresp),
            .s00_axi_bvalid(s00_axi_bvalid),
            .s00_axi_bready(s00_axi_bready),
            .s00_axi_araddr(s00_axi_araddr),
            .s00_axi_arprot(s00_axi_arprot),
            .s00_axi_arvalid(s00_axi_arvalid),
            .s00_axi_arready(s00_axi_arready),
            .s00_axi_rdata(s00_axi_rdata),
            .s00_axi_rresp(s00_axi_rresp),
            .s00_axi_rvalid(s00_axi_rvalid),
            .s00_axi_rready(s00_axi_rready)
        );

    // AXI write task
    task automatic axi_write
        (
            input logic [4:0] address,
            input logic [31:0] data
        );
        begin
            @(negedge s00_axi_aclk);

            s00_axi_awaddr = address;
            s00_axi_wdata = data;
            s00_axi_wstrb = 4'b1111;
            s00_axi_awvalid = 1;
            s00_axi_wvalid = 1;
            s00_axi_bready = 1;

            do
                @(posedge s00_axi_aclk);
            while (!(s00_axi_awready && s00_axi_wready));

            @(negedge s00_axi_aclk);

            s00_axi_awvalid = 0;
            s00_axi_wvalid = 0;

            do
                @(posedge s00_axi_aclk);
            while (!s00_axi_bvalid);

            if (s00_axi_bresp !== 2'b00)
                $fatal(1, "AXI write response error");

            @(negedge s00_axi_aclk);
            s00_axi_bready = 0;

            $display("WRITE: Address = 0x%h, Data = 0x%h", address, data);
        end
    endtask

    // AXI read task
    task automatic axi_read
        (
            input logic [4:0] address,
            output logic [31:0] data
        );
        begin
            @(negedge s00_axi_aclk);

            s00_axi_araddr = address;
            s00_axi_arvalid = 1;
            s00_axi_rready = 1;

            do
                @(posedge s00_axi_aclk);
            while (!s00_axi_arready);

            @(negedge s00_axi_aclk);
            s00_axi_arvalid = 0;

            do
                @(posedge s00_axi_aclk);
            while (!s00_axi_rvalid);

            data = s00_axi_rdata;

            if (s00_axi_rresp !== 2'b00)
                $fatal(1, "AXI read response error");

            @(negedge s00_axi_aclk);
            s00_axi_rready = 0;

            $display("READ:  Address = 0x%h, Data = 0x%h", address, data);
        end
    endtask

    // Compare expected and actual results
    task automatic check_data(input logic [31:0] actual, input logic [31:0] expected);
        begin
            if (actual !== expected)
                $fatal(1,
                    "FAIL: Expected 0x%h, Received 0x%h", expected, actual);
        end
    endtask

    // Simulated SPI slave
    // Send MISO data on falling SCLK edges
    always @(negedge sclk or posedge cs_n)
        begin
            if (cs_n)
                begin
                    bit_index = 0;
                    miso = 0;
                end
                
            else if (bit_index < 16)
                begin
                    miso = miso_pattern[15-bit_index];
                    bit_index = bit_index + 1;
                end
        end

    // Simulation timeout
    initial
        begin
            #1000000;
            $fatal(1, "Simulation timeout");
        end

    // Main test sequence
    initial
        begin
            // Initialize all AXI inputs
            s00_axi_aresetn = 0;
            s00_axi_awaddr = 0;
            s00_axi_awprot = 0;
            s00_axi_awvalid = 0;
            s00_axi_wdata = 0;
            s00_axi_wstrb = 0;
            s00_axi_wvalid = 0;
            s00_axi_bready = 0;
            s00_axi_araddr = 0;
            s00_axi_arprot = 0;
            s00_axi_arvalid = 0;
            s00_axi_rready = 0;
    
            repeat (5) @(negedge s00_axi_aclk);
    
            s00_axi_aresetn = 1;
    
            repeat (5) @(negedge s00_axi_aclk);
    
            // TEST 1: FPGA revision register
            $display("\nTEST 1: FPGA Revision Register");
            axi_read(FPGA_REV_REG, read_data);
            check_data(read_data, 32'h52000006);
            test_count = test_count + 1;
            $display("TEST 1 PASSED");
    
    
            // TEST 2: SPI clock divider
            $display("\nTEST 2: SPI Clock Divider");
            axi_write(SPI_CLK_DIV_REG, 32'h00000006);
            axi_read(SPI_CLK_DIV_REG, read_data);
            check_data(read_data, 32'h00000006);
            test_count = test_count + 1;
            $display("TEST 2 PASSED");
    
    
            // TEST 3: Start SPI transfer
            $display("\nTEST 3: Start SPI Transfer");
            axi_write(SPI_TX_REG, 32'h00000000);
            axi_write(SPI_CTRL_REG, 32'h00000003);
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data & 32'h00000001, 32'h00000001);
            test_count = test_count + 1;
            $display("TEST 3 PASSED");
    
    
            // TEST 4: Received SPI data
            $display("\nTEST 4: SPI Receive Data");
            wait (DUT.spi_controller_v1_0_S00_AXI_inst.busy == 0);
            repeat (5) @(negedge s00_axi_aclk);
            axi_read(SPI_RX_REG, read_data);
            check_data(read_data, 32'h00001940);
            test_count = test_count + 1;
            $display("TEST 4 PASSED");
    
    
            // TEST 5: DONE clear-on-read
            $display("\nTEST 5: DONE Clear-on-Read");
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data, 32'h00000002);
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data, 32'h00000000);
            test_count = test_count + 1;
            $display("TEST 5 PASSED");
    
    
            // TEST 6: START self-clearing
            $display("\nTEST 6: START Self-Clearing");
            axi_read(SPI_CTRL_REG, read_data);
            check_data(read_data, 32'h00000002);
            test_count = test_count + 1;
            $display("TEST 6 PASSED");
    
    
            // TEST 7: Disabled SPI controller
            $display("\nTEST 7: Disabled SPI Controller");
            axi_write(SPI_CTRL_REG, 32'h00000000);
            axi_write(SPI_CTRL_REG, 32'h00000001);
            repeat (20) @(negedge s00_axi_aclk);
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data, 32'h00000000);
    
            if (cs_n !== 1'b1)
                $fatal(1, "FAIL: Chip select is active");
    
            test_count = test_count + 1;
            $display("TEST 7 PASSED");
    
    
            // TEST 8: Software reset
            $display("\nTEST 8: Software Reset");
            // Perform another transfer
            axi_write(SPI_TX_REG, 32'h0000A5C3);
            axi_write(SPI_CTRL_REG, 32'h00000003);
            wait (cs_n == 0);
            wait (DUT.spi_controller_v1_0_S00_AXI_inst.busy == 0);
            repeat (5) @(negedge s00_axi_aclk);
            // Confirm data exists before reset
            axi_read(SPI_RX_REG, read_data);
            check_data(read_data, 32'h00001940);
    
            if (DUT.spi_controller_v1_0_S00_AXI_inst.done_latched !== 1'b1)
                $fatal(1, "FAIL: DONE was not latched");
    
            // Initiate software reset
            axi_write(SW_RST_REG, 32'h00000001);
            repeat (5) @(negedge s00_axi_aclk);
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_RX_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_CLK_DIV_REG, read_data);
            check_data(read_data, 32'h00000006);
            axi_read(SPI_CTRL_REG, read_data);
            check_data(read_data, 32'h00000002);
            axi_read(SPI_TX_REG, read_data);
            check_data(read_data, 32'h0000A5C3);
            axi_read(SW_RST_REG, read_data);
            check_data(read_data, 32'h00000000);
            test_count = test_count + 1;
            $display("TEST 8 PASSED");
    
    
            // TEST 9: Reserved bits
            $display("\nTEST 9: Reserved Bits");
            // Attempt to write reserved and read-only bits
            axi_write(FPGA_REV_REG, 32'hFFFFFFFF);
            axi_write(SW_RST_REG, 32'hFFFFFFFE);
            axi_write(SPI_CTRL_REG, 32'hFFFFFFFC);
            axi_write(SPI_STATUS_REG, 32'hFFFFFFFF);
            axi_write(SPI_TX_REG, 32'hFFFFFFFF);
            axi_write(SPI_RX_REG, 32'hFFFFFFFF);
            axi_write(SPI_CLK_DIV_REG, 32'hFFFFFF06);
            axi_read(FPGA_REV_REG, read_data);
            check_data(read_data, 32'h52000006);
            axi_read(SW_RST_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_CTRL_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_STATUS_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_TX_REG, read_data);
            check_data(read_data, 32'h0000FFFF);
            axi_read(SPI_RX_REG, read_data);
            check_data(read_data, 32'h00000000);
            axi_read(SPI_CLK_DIV_REG, read_data);
            check_data(read_data, 32'h00000006);
            test_count = test_count + 1;
            $display("TEST 9 PASSED");
    
    
            // Final simulation results
            $display("ALL TESTS COMPLETED");
            $display("Tests Passed: %0d / 9", test_count);
    
            #200;
            
            $finish;
        end

endmodule
