module SingleCycleCPU_tb;

  reg clk;
  reg reset;
  wire [31:0] currentPC;
  wire [31:0] instruction;

  SingleCycleCPU uut (
    .clk(clk),
    .reset(reset),
    .currentPC(currentPC),
    .instruction(instruction)
  );

  // Clock generation: toggles every 5ns -> 10ns period (100 MHz)
  always #5 clk = ~clk;

  initial begin
    clk = 0;         // initial clock state
    reset = 1;       // apply reset
    #20 reset = 0;   // release reset after 20ns

    #500 $finish;    // stop simulation after 500ns
  end

endmodule

