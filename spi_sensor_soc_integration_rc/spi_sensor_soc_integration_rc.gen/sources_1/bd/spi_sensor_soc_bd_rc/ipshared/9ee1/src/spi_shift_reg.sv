`timescale 1ns / 1ps

module spi_shift_reg
    (
        input logic sys_clk,
        input logic sys_rst_n,
        input logic fall_en,
        input logic rise_en,
        input logic load,
        input logic [15:0] tx_data,
        input logic miso,
        input logic latch_rx,
    
        output logic mosi,
        output logic [15:0] rx_data
    );

    logic [15:0] tx_shift;
    logic [15:0] rx_shift;

    always_ff @(posedge sys_clk)
        begin
            if (!sys_rst_n)
                begin
                    tx_shift <= 16'd0;
                    rx_shift <= 16'd0;
                    mosi     <= 1'b0;
                    rx_data  <= 16'd0;
                end
            
            else
                begin
                    if (load)
                        begin
                            tx_shift <= tx_data;
                        end
                    
                    else if (fall_en)
                        begin
                            mosi <= tx_shift[15];
                            tx_shift <= {tx_shift[14:0], 1'b0};
                        end
        
                    if (rise_en)
                        begin
                            rx_shift <= {rx_shift[14:0], miso};
                        end
        
                    if (latch_rx)
                        begin
                            rx_data <= rx_shift;
                        end
                end
        end

endmodule
