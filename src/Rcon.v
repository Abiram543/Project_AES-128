module Rcon (
    input wire [4:0] round,
    output reg [31:0] Rcon
);
always @(*) begin
        case (round)
        5'd1: Rcon = 32'h01000000;
        5'd2: Rcon = 32'h02000000;
        5'd3: Rcon = 32'h04000000;
        5'd4: Rcon = 32'h08000000;
        5'd5: Rcon = 32'h10000000;
        5'd6: Rcon = 32'h20000000;
        5'd7: Rcon = 32'h40000000;
        5'd8: Rcon = 32'h80000000;
        5'd9: Rcon = 32'h1b000000;
        5'd10: Rcon = 32'h36000000;
        default: Rcon = 32'h00000000;
        endcase
end
    
endmodule
