module ProgramCounter (
    input clk,
    input reset,
    output reg [31:0] PC_Out
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            PC_Out <= 32'b0;
        else
            PC_Out <= PC_Out + 4;
    end
endmodule

