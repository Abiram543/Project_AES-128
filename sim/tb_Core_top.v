`timescale 1ns / 1ps

module tb_core_top();
reg crypto_clk, crypto_rstn;
reg start, mode;
reg zeroize, fifo_empty_flag;
reg [127:0] private_key;
reg [127:0] Data_in;
wire [127:0] Data_out;
wire busy_flag, done_flag;

Core_top dut(
    .crypto_clk(crypto_clk), 
    .crypto_rstn(crypto_rstn),
    .start(start), 
    .mode(mode),
    // .key_lock(key_lock), 
    .zeroize(zeroize), 
    .fifo_empty_flag(fifo_empty_flag), 
    .private_key(private_key),
    .Data_in(Data_in),
    .Data_out(Data_out),
    .busy_flag(busy_flag), 
    .done_flag(done_flag)
);

always #5 crypto_clk = ~crypto_clk;

initial begin
    crypto_clk = 0; crypto_rstn = 0; mode = 0; zeroize = 0; fifo_empty_flag = 1;
    start = 0; private_key = 128'h0; Data_in = 128'h0;
    #7;
    crypto_rstn = 1;
    @(negedge crypto_clk);
    mode = 1; zeroize = 1; fifo_empty_flag = 0; start = 0;
    @(negedge crypto_clk);
    zeroize = 0;
    @(negedge crypto_clk);
    private_key = 128'h2B7E151628AED2A6ABF7158809CF4F3C;
    #10;
    start = 0;
    Data_in = 128'hF69F2445DF4F9B17AD2B417BE66C3710;
    start = 1;
    #10;
    start = 0;
    #125;
    #130;
    Data_in = 128'h6BC1BEE22E409F96E93D7E117393172A;
    #1500;
    $finish;
end

initial begin
    $monitor(" Data_out = %h | busy_flag = %b | done_flag = %h ", Data_out, busy_flag, done_flag);
end

initial begin
    #435;
    #20;
    mode = 0;
    Data_in = 128'h3ad77bb40d7a3660a89ecaf32466ef97;
    #10;
    fifo_empty_flag = 1;
    // #140;
    // zeroize = 1;
end

initial begin
    $dumpfile("../sim/tb_core_top1.vcd");
    $dumpvars(0, tb_core_top);
end
endmodule
