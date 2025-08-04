module ControlUnit(
    input [6:0] opcode,
    output reg branch,
    output reg memRead,
    output reg memtoReg,
    output reg [1:0] aluOp,
    output reg memWrite,
    output reg aluSrc,
    output reg regWrite
);
    always @(*) begin
        case (opcode)
            7'b0110011: begin // R-type
                branch    = 0;
                memRead   = 0;
                memtoReg  = 0;
                aluOp     = 2'b10;
                memWrite  = 0;
                aluSrc    = 0;
                regWrite  = 1;
            end
            7'b0000011: begin // Load
                branch    = 0;
                memRead   = 1;
                memtoReg  = 1;
                aluOp     = 2'b00;
                memWrite  = 0;
                aluSrc    = 1;
                regWrite  = 1;
            end
            7'b0100011: begin // Store
                branch    = 0;
                memRead   = 0;
                memtoReg  = 0; // Don't care
                aluOp     = 2'b00;
                memWrite  = 1;
                aluSrc    = 1;
                regWrite  = 0;
            end
            7'b1100011: begin // Branch
                branch    = 1;
                memRead   = 0;
                memtoReg  = 0; // Don't care
                aluOp     = 2'b01;
                memWrite  = 0;
                aluSrc    = 0;
                regWrite  = 0;
            end
            7'b0010011: begin // I-type (e.g. addi)
                branch    = 0;
                memRead   = 0;
                memtoReg  = 0;
                aluOp     = 2'b11;
                memWrite  = 0;
                aluSrc    = 1;
                regWrite  = 1;
            end
            default: begin
                branch    = 0;
                memRead   = 0;
                memtoReg  = 0;
                aluOp     = 2'b00;
                memWrite  = 0;
                aluSrc    = 0;
                regWrite  = 0;
            end
        endcase
    end
endmodule

