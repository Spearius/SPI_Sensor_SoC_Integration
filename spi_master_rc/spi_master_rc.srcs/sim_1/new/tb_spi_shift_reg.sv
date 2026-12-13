`timescale 1ns / 1ps

module tb_spi_shift_reg;

    logic sys_clk = 1'b0;
    logic sys_rst_n = 1'b0;
    logic fall_en = 1'b0;
    logic rise_en = 1'b0;
    logic load = 1'b0;
    logic miso = 1'b0;
    logic latch_rx = 1'b0;

    logic [15:0] tx_data = 16'hA5C3;
    logic mosi;
    logic [15:0] rx_data;

    localparam logic [15:0] EXPECTED_RX = 16'hFF00;

    spi_shift_reg DUT
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .fall_en(fall_en),
            .rise_en(rise_en),
            .load(load),
            .tx_data(tx_data),
            .miso(miso),
            .latch_rx(latch_rx),
            .mosi(mosi),
            .rx_data(rx_data)
        );

    // 50 MHz system clock.
    always #10 sys_clk = ~sys_clk;

    initial
        begin
            // Hold reset for five rising clock edges.
            repeat (5) @(posedge sys_clk);

            @(negedge sys_clk);
            sys_rst_n = 1'b1;

            if (mosi !== 1'b0 || rx_data !== 16'h0000)
                begin
                    $fatal(1, "Reset failed: mosi=%b rx_data=%h", mosi, rx_data);
                end

            // Load the transmit word for one clock cycle.
            load = 1'b1;

            @(negedge sys_clk);
            load = 1'b0;

            for (int bit_index = 15; bit_index >= 0; bit_index--)
                begin
                    // Prepare the next MOSI and MISO bits.
                    fall_en = 1'b1;
                    miso = EXPECTED_RX[bit_index];

                    @(negedge sys_clk);
                    fall_en = 1'b0;
                    rise_en = 1'b1;

                    // The peripheral samples MOSI on the rising SPI event.
                    @(posedge sys_clk);
                    if (mosi !== tx_data[bit_index])
                        begin
                            $fatal(1, "MOSI bit %0d: expected %b, got %b", bit_index, tx_data[bit_index], mosi);
                        end

                    @(negedge sys_clk);
                    rise_en = 1'b0;
                end

            // The received word stays private until latch_rx is sampled.
            if (rx_data !== 16'h0000)
                begin
                    $fatal(1, "rx_data changed before latch_rx");
                end

            // The final MISO bit is already in the receive shift register.
            latch_rx = 1'b1;

            @(negedge sys_clk);
            latch_rx = 1'b0;

            if (rx_data !== EXPECTED_RX)
                begin
                    $fatal(1, "Expected rx_data=%h, got %h", EXPECTED_RX, rx_data);
                end

            $display("PASS: spi_shift_reg, rx_data=%h", rx_data);

            // Leave the received word visible in the waveform.
            repeat (3) @(negedge sys_clk);
            
            $finish;
        end

endmodule
