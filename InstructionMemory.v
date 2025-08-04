module InstructionMemory (
    input  [31:0] address,         // full-width PC
    output reg [31:0] instruction
);

    reg [31:0] memory [0:255];     // 256 instruction memory locations

    integer i;                     // ? Declare `i` outside of `initial` block

    initial begin
        // Initialize first two instructions
        memory[0] = 32'h00000013;  // NOP
        memory[1] = 32'h00100093;  // ADDI x1, x0, 1

        // Fill the rest with NOP
        for (i = 2; i < 256; i = i + 1) begin
            memory[i] = 32'h00000013;
        end
    end

    always @(*) begin
        instruction = memory[address[9:2]];  // word-aligned access
    end

endmodule

