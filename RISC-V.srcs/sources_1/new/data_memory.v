`timescale 1ns / 1ps

module data_memory(
    input clk,
    input mem_read,
    input mem_write,
    input [31:0] address,
    input [31:0] write_data,
    output reg [31:0] read_data
    );
    
    reg [31:0] mem [0:1023];
    integer i;
    initial begin
        for (i=0; i<=1023; i=i+1)
            mem[i] = 8'd0; 
    end
    
    always @(posedge clk) begin
        if (mem_write) begin
            mem[address[11:2]] <= write_data;
        end
    end

    always @(*) begin
        if (mem_read)
            read_data = mem[address[11:2]];
    end
endmodule
