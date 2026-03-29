`timescale 1ns / 1ps
module top_tb;
  reg clk = 0;
  wire [5:0] led;

  top uut (
      .clk(clk),
      .led(led)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("top.vcd");
    $dumpvars(0, top_tb);
    #10;
    $finish;
  end
endmodule
