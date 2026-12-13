`timescale 1ns / 1ps

module spi_clk_div
    (
        input logic sys_clk,
        input logic sys_rst_n,
        input logic [7:0] clk_div,
        input logic en,
        
        output logic fall_en,
        output logic rise_en
    );
    
    logic [7:0] count;
    logic phase;
    logic fall_pulse;
    logic rise_pulse;
    
    assign fall_en = en && fall_pulse;
    assign rise_en = en && rise_pulse;
    
    always_ff @(posedge sys_clk)
        begin
            if (!sys_rst_n || !en)
                begin
                    count <= 8'd0;
                    phase <= 1'b0;
                    fall_pulse <= 1'b0;
                    rise_pulse <= 1'b0;
                end
            
            else
                begin
                    fall_pulse <= 1'b0;
                    rise_pulse <= 1'b0;
                    
                    if (count >= clk_div)
                        begin
                            count <= 8'd0;
                            phase <= ~phase;
                            fall_pulse <= ~phase;
                            rise_pulse <= phase;
                        end
                    
                    else
                        begin
                            count <= count + 8'd1;
                        end
                end
        end
        
endmodule
