`timescale 1ns / 1ps

module spi_cs_ctrl
    (
        input logic sys_clk,
        input logic sys_rst_n,
        input logic assert_cs,
        input logic deassert_cs,

        output logic cs_n
    );

    always_ff @(posedge sys_clk)
        begin
            if (!sys_rst_n)
                begin
                    cs_n <= 1'b1;
                end

            else if (deassert_cs)
                begin
                    cs_n <= 1'b1;
                end

            else if (assert_cs)
                begin
                    cs_n <= 1'b0;
                end
        end

endmodule
