`timescale 1ns / 1ps

module tb_spi_cs_ctrl;

    logic sys_clk = 1'b0;
    logic sys_rst_n = 1'b0;
    logic assert_cs = 1'b0;
    logic deassert_cs = 1'b0;
    logic cs_n;

    spi_cs_ctrl DUT
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .assert_cs(assert_cs),
            .deassert_cs(deassert_cs),
            .cs_n(cs_n)
        );

    // 50 MHz system clock.
    always #10 sys_clk = ~sys_clk;

    task automatic check_cs
        (
            input logic expected_cs_n
        );
        
        begin
            @(posedge sys_clk);
            #1;

            if (cs_n !== expected_cs_n)
                begin
                    $fatal(1, "At %0t: expected cs_n=%b, got %b", $time, expected_cs_n, cs_n);
                end
        end
        
    endtask

    initial
        begin
            // Hold reset for five clock cycles.
            repeat (5) check_cs(1'b1);

            @(negedge sys_clk);
            sys_rst_n = 1'b1;
            check_cs(1'b1);

            // Select the peripheral, then verify cs_n holds low.
            @(negedge sys_clk);
            assert_cs = 1'b1;
            check_cs(1'b0);

            @(negedge sys_clk);
            assert_cs = 1'b0;
            repeat (3) check_cs(1'b0);

            // Release the peripheral, then verify cs_n holds high.
            @(negedge sys_clk);
            deassert_cs = 1'b1;
            check_cs(1'b1);

            @(negedge sys_clk);
            deassert_cs = 1'b0;
            repeat (3) check_cs(1'b1);

            // Select the peripheral again before testing priority.
            @(negedge sys_clk);
            assert_cs = 1'b1;
            check_cs(1'b0);

            // Both requests are high. Release must take priority.
            @(negedge sys_clk);
            deassert_cs = 1'b1;
            check_cs(1'b1);

            @(negedge sys_clk);
            assert_cs   = 1'b0;
            deassert_cs = 1'b0;
            repeat (3) check_cs(1'b1);

            $display("PASS: spi_cs_ctrl");
            
            $finish;
        end

endmodule
