`timescale 1ns / 1ps

module tb_spi_master;

    logic sys_clk  = 1'b0;
    logic sys_rst_n = 1'b0;
    logic spi_en = 1'b0;
    logic [7:0] clk_div = 8'd2;
    logic start = 1'b0;
    logic [15:0] tx_data = 16'd0;
    logic miso = 1'b0;

    logic cs_n;
    logic sclk;
    logic mosi;
    logic [15:0] rx_data;
    logic busy;
    logic done;

    spi_master DUT
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .spi_en(spi_en),
            .clk_div(clk_div),
            .start(start),
            .tx_data(tx_data),
            .miso(miso),
            .cs_n(cs_n),
            .sclk(sclk),
            .mosi(mosi),
            .rx_data(rx_data),
            .busy(busy),
            .done(done)
        );

    // 50 MHz system clock.
    always #10 sys_clk = ~sys_clk;

    task automatic pulse_start;
        begin
            @(negedge sys_clk);
            start = 1'b1;

            @(negedge sys_clk);
            start = 1'b0;
        end
    endtask

    task automatic check_idle
        (
            input int cycles
        );
        begin
            repeat (cycles)
                begin
                    @(posedge sys_clk);
                    #1;

                    if (cs_n !== 1'b1 || sclk !== 1'b1 ||
                        busy !== 1'b0 || done !== 1'b0)
                        begin
                            $fatal(1, "Expected idle SPI outputs at %0t", $time);
                        end
                end
        end
    endtask

    task automatic check_transfer
        (
            input logic [15:0] transmit_word,
            input logic [15:0] receive_word,
            input bit retry_while_busy
        );
        
        time cs_asserted_at;

        begin
            tx_data = transmit_word;
            pulse_start();

            @(negedge cs_n);
            cs_asserted_at = $time;

            if (sclk !== 1'b1 || busy !== 1'b1)
                begin
                    $fatal(1, "Expected SCLK high and busy when CS asserted");
                end

            for (int bit_index = 15; bit_index >= 0; bit_index--)
                begin
                    @(negedge sclk);

                    if (cs_n !== 1'b0 || $time <= cs_asserted_at)
                        begin
                            $fatal(1, "CS must assert before the first SCLK fall");
                        end

                    miso = receive_word[bit_index];

                    @(posedge sclk);

                    if (cs_n !== 1'b0 || mosi !== transmit_word[bit_index])
                        begin
                            $fatal(1, "Bit %0d: expected MOSI=%b, got MOSI=%b, CS=%b", bit_index, transmit_word[bit_index], mosi, cs_n);
                        end

                    // Try another start after sampling the fifth MOSI bit.
                    if (retry_while_busy && bit_index == 11)
                        begin
                            if (busy !== 1'b1)
                                begin
                                    $fatal(1, "Expected busy during second start");
                                end

                            pulse_start();
                        end
                end

            // DONE goes high on the final SCLK rise.
            #1;
            if (done !== 1'b1 || cs_n !== 1'b0)
                begin
                    $fatal(1, "Expected DONE with CS low after the 16th rise");
                end

            // The receive word is latched as the FSM leaves DONE.
            @(posedge sys_clk);
            #1;
            if (rx_data !== receive_word || cs_n !== 1'b1 || sclk !== 1'b1 || busy !== 1'b0 || done !== 1'b0)
                begin
                    $fatal(1, "Transfer did not finish correctly: RX=%h, expected=%h", rx_data, receive_word);
                end

            $display("PASS: SPI transfer TX=%h RX=%h", transmit_word, rx_data);
        end
    endtask

    initial
        begin
            // Catch a missing clock edge or a transfer that never starts.
            #10000;
            $fatal(1, "SPI master test timed out");
        end

    initial
        begin
            repeat (5) @(posedge sys_clk);

            @(negedge sys_clk);
            sys_rst_n = 1'b1;
            check_idle(1);

            if (mosi !== 1'b0 || rx_data !== 16'h0000)
                begin
                    $fatal(1, "Unexpected MOSI or RX data after reset");
                end

            spi_en = 1'b1;

            check_transfer(16'hA5C3, 16'h1940, 1'b1);
            check_idle(5);

            // Use a different word with its last bit set.
            check_transfer(16'h3C96, 16'h8001, 1'b0);
            check_idle(5);

            spi_en = 1'b0;
            pulse_start();
            check_idle(5);

            if (rx_data !== 16'h8001)
                begin
                    $fatal(1, "RX data changed after a disabled start");
                end

            $display("PASS: spi_master");
            
            $finish;
        end

endmodule
