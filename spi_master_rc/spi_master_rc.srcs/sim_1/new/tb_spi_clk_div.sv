`timescale 1ns / 1ps

module tb_spi_clk_div();

    logic sys_clk = 1'b0;
    logic sys_rst_n = 1'b0;
    logic [7:0] clk_div = 8'd2;
    logic en = 1'b0;

    logic fall_en;
    logic rise_en;

    spi_clk_div DUT
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .clk_div(clk_div),
            .en(en),
            .fall_en(fall_en),
            .rise_en(rise_en)
        );

    // A 20 ns period gives a 50 MHz system clock.
    always #10 sys_clk = ~sys_clk;

    task automatic check_pulses
        (
            input logic expected_fall,
            input logic expected_rise
        );
        
        begin
            @(posedge sys_clk);
            #1;

            if ({fall_en, rise_en} !== {expected_fall, expected_rise})
                begin
                    $fatal(1, "At %0t: expected fall/rise=%b%b, got %b%b", $time, expected_fall, expected_rise, fall_en, rise_en);
                end
        end
        
    endtask

    initial
        begin
            // Hold reset for five clock cycles.
            repeat (5) check_pulses(1'b0, 1'b0);

            @(negedge sys_clk);
            sys_rst_n = 1'b1;
            check_pulses(1'b0, 1'b0);

            // clk_div = 2: one edge event every three cycles.
            @(negedge sys_clk);
            en = 1'b1;

            repeat (2)
                begin
                    repeat (2) check_pulses(1'b0, 1'b0);
                    check_pulses(1'b1, 1'b0);
                    repeat (2) check_pulses(1'b0, 1'b0);
                    check_pulses(1'b0, 1'b1);
                end

            // Disable while rise_en is still high.
            @(negedge sys_clk);
            en = 1'b0;
            #1;

            if ({fall_en, rise_en} !== 2'b00)
                begin
                    $fatal(1, "Divider outputs must clear when en goes low");
                end

            repeat (3)
                begin
                    check_pulses(1'b0, 1'b0);

                    if (dut.count !== 8'd0)
                        begin
                            $fatal(1, "Counter must stay at zero while disabled");
                        end
                end

            // clk_div = 0: an edge event on every cycle.
            @(negedge sys_clk);
            clk_div = 8'd0;
            en      = 1'b1;

            repeat (3)
                begin
                    check_pulses(1'b1, 1'b0);
                    check_pulses(1'b0, 1'b1);
                end

            $display("PASS: spi_clk_div");
            
            $finish;
        end

endmodule
