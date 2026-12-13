`timescale 1ns / 1ps

module tb_spi_fsm;

    logic sys_clk = 1'b0;
    logic sys_rst_n = 1'b0;
    logic spi_en = 1'b0;
    logic start = 1'b0;
    logic fall_en = 1'b0;
    logic rise_en = 1'b0;

    logic sclk;
    logic clk_div_en;
    logic load;
    logic latch_rx;
    logic assert_cs;
    logic deassert_cs;
    logic busy;
    logic done;

    spi_fsm DUT
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .spi_en(spi_en),
            .start(start),
            .fall_en(fall_en),
            .rise_en(rise_en),
            .sclk(sclk),
            .clk_div_en(clk_div_en),
            .load(load),
            .latch_rx(latch_rx),
            .assert_cs(assert_cs),
            .deassert_cs (deassert_cs),
            .busy(busy),
            .done(done)
        );

    // 50 MHz system clock.
    always #10 sys_clk = ~sys_clk;

    task automatic check_idle;
        begin
            if (sclk !== 1'b1 || busy !== 1'b0 || done !== 1'b0 ||
                clk_div_en !== 1'b0 || load !== 1'b0 ||
                assert_cs !== 1'b0 || latch_rx !== 1'b0 ||
                deassert_cs !== 1'b0)
                begin
                    $fatal(1, "Expected FSM to be idle at %0t", $time);
                end
        end
    endtask

    initial
        begin
            // Hold reset for five rising clock edges.
            repeat (5) @(posedge sys_clk);

            @(negedge sys_clk);
            sys_rst_n = 1'b1;

            @(posedge sys_clk);
            #1;
            check_idle();

            // Start one transfer.
            @(negedge sys_clk);
            spi_en = 1'b1;
            start  = 1'b1;

            @(posedge sys_clk);
            #1;
            if  (   
                    (busy !== 1'b1)  ||  (clk_div_en !== 1'b1)  ||  (load !== 1'b1)  ||
                    (assert_cs !== 1'b1)  ||  (sclk !== 1'b1)  ||  (done !== 1'b0)
                )
                
                begin
                    $fatal(1, "FSM did not start the transfer correctly");
                end

            @(negedge sys_clk);
            start = 1'b0;

            // Give the startup requests one cycle before the first SPI edge.
            @(posedge sys_clk);
            #1;
            if (load !== 1'b0 || assert_cs !== 1'b0)
                begin
                    $fatal(1, "load and assert_cs must pulse for one cycle");
                end

            // Use the loop counter to generate 16 pairs of SPI events.
            for (int bit_number = 1; bit_number <= 16; bit_number++)
                begin
                    @(negedge sys_clk);
                    fall_en = 1'b1;
                    rise_en = 1'b0;

                    // Request a second transfer while busy.
                    start = (bit_number == 5);

                    @(posedge sys_clk);
                    #1;
                    if  (   
                            (sclk !== 1'b0)  ||  (busy !== 1'b1)  ||  (clk_div_en !== 1'b1)  ||  (done !== 1'b0)  ||  
                            (load !== 1'b0)  ||  (assert_cs !== 1'b0)  ||  (latch_rx !== 1'b0)  ||  (deassert_cs !== 1'b0)
                        )
                        
                        begin
                            $fatal(1, "Unexpected outputs on falling event %0d", bit_number);
                        end

                    @(negedge sys_clk);
                    start   = 1'b0;
                    fall_en = 1'b0;
                    rise_en = 1'b1;

                    @(posedge sys_clk);
                    #1;
                    if (sclk !== 1'b1 || busy !== 1'b1)
                        begin
                            $fatal(1, "Unexpected SCLK or busy on rising event %0d", bit_number);
                        end

                    if (bit_number < 16)
                        begin
                            if (done !== 1'b0 || latch_rx !== 1'b0 || deassert_cs !== 1'b0 || clk_div_en !== 1'b1)
                                begin
                                    $fatal(1, "Transfer ended early at bit %0d", bit_number);
                                end
                        end

                    else
                        begin
                            if (done !== 1'b1 || latch_rx !== 1'b1 || deassert_cs !== 1'b1 || clk_div_en !== 1'b0)
                                begin
                                    $fatal(1, "Expected DONE on rising event 16");
                                end
                        end
                end

            @(negedge sys_clk);
            rise_en = 1'b0;

            // Check that DONE lasts one cycle and no second transfer starts.
            repeat (5)
                begin
                    @(posedge sys_clk);
                    #1;
                    check_idle();
                end

            $display("PASS: spi_fsm");
            
            $finish;
        end

endmodule
