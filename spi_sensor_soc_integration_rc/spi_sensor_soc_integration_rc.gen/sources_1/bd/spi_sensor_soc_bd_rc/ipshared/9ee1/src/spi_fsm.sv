`timescale 1ns / 1ps

module spi_fsm
    (
        input logic sys_clk,
        input logic sys_rst_n,
        input logic spi_en,
        input logic start,
        input logic fall_en,
        input logic rise_en,

        output logic sclk,
        output logic clk_div_en,
        output logic load,
        output logic latch_rx,
        output logic assert_cs,
        output logic deassert_cs,
        output logic busy,
        output logic done
    );

    typedef enum logic [1:0]
        {
            IDLE,
            TRANSFER,
            DONE
        } state_t;

    state_t state;
    
    logic [4:0] bit_count;

    assign clk_div_en = (state == TRANSFER);
    assign busy = (state != IDLE);
    assign done = (state == DONE);
    assign latch_rx = (state == DONE);
    assign deassert_cs = (state == DONE);

    always_ff @(posedge sys_clk)
        begin
            if (!sys_rst_n)
                begin
                    state <= IDLE;
                    bit_count <= 5'd0;
                    sclk <= 1'b1;
                    load <= 1'b0;
                    assert_cs <= 1'b0;
                end

            else
                begin
                    // Clear the start-of-transfer pulses after one cycle.
                    load <= 1'b0;
                    assert_cs <= 1'b0;

                    case (state)
                        IDLE:
                            begin
                                sclk <= 1'b1;

                                if (start && spi_en)
                                    begin
                                        bit_count <= 5'd0;
                                        load <= 1'b1;
                                        assert_cs <= 1'b1;
                                        state <= TRANSFER;
                                    end
                            end

                        TRANSFER:
                            begin
                                if (fall_en)
                                    begin
                                        sclk <= 1'b0;
                                    end

                                else if (rise_en)
                                    begin
                                        sclk <= 1'b1;
                                        bit_count <= bit_count + 5'd1;

                                        // The count is 15 before the 16th bit.
                                        if (bit_count == 5'd15)
                                            begin
                                                state <= DONE;
                                            end
                                    end
                            end

                        DONE:
                            begin
                                sclk <= 1'b1;
                                state <= IDLE;
                            end

                        default:
                            begin
                                sclk <= 1'b1;
                                state <= IDLE;
                            end
                    endcase
                end
        end

endmodule
