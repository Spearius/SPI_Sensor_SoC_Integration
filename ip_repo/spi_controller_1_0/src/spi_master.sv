`timescale 1ns / 1ps

module spi_master
    (
        input logic sys_clk,
        input logic sys_rst_n,
        input logic spi_en,
        input logic [7:0] clk_div,
        input logic start,
        input logic [15:0] tx_data,
        input logic miso,

        output logic cs_n,
        output logic sclk,
        output logic mosi,
        output logic [15:0] rx_data,
        output logic busy,
        output logic done
    );

    // Internal signals connecting the submodules.
    logic clk_div_en;
    logic fall_en;
    logic rise_en;
    logic load;
    logic latch_rx;
    logic assert_cs;
    logic deassert_cs;

    spi_clk_div clk_div_inst
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .clk_div(clk_div),
            .en(clk_div_en),

            .fall_en(fall_en),
            .rise_en(rise_en)
        );

    spi_shift_reg shift_reg_inst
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

    spi_cs_ctrl cs_ctrl_inst
        (
            .sys_clk(sys_clk),
            .sys_rst_n(sys_rst_n),
            .assert_cs(assert_cs),
            .deassert_cs(deassert_cs),

            .cs_n(cs_n)
        );

    spi_fsm fsm_inst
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
            .deassert_cs(deassert_cs),
            .busy(busy),
            .done(done)
        );

endmodule
