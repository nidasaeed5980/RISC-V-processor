module SingleCycleCPU(
    input clk,
    input reset,
    output [31:0] currentPC,
    output [31:0] instruction
);
    // internal wires
    wire [31:0] pc;
    wire [31:0] instr;

    // Instantiate PC
    ProgramCounter PC (
        .clk(clk),
        .reset(reset),
        .PC_Out(pc)
    );

    // Instruction memory
    InstructionMemory IM (
    .address(pc),           // full 32-bit PC
    .instruction(instr)
);


    // assign outputs
    assign currentPC = pc;
    assign instruction = instr;
endmodule

