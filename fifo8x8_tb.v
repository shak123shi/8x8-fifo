`timescale 1ns/1ps

module fifo8x8_tb;

reg clk, rst, we, re;
reg [7:0] data_in;
wire [7:0] data_out;
wire full, empty;

fifo8x8 uut (
    .clk(clk),
    .rst(rst),
    .we(we),
    .re(re),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    we = 0;
    re = 0;
    data_in = 0;

    #10 rst = 0;

    we = 1;
    data_in = 8'h01; #10;
    data_in = 8'h02; #10;
    data_in = 8'h03; #10;
    data_in = 8'h04; #10;
    data_in = 8'h05; #10;
    data_in = 8'h06; #10;
    data_in = 8'h07; #10;
    data_in = 8'h08; #10;
    we = 0;

    re = 1;
    #80;
    re = 0;

    #20 $finish;
end

endmodule