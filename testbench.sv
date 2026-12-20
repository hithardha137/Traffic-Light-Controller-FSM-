module tb;
  reg clk = 0, reset = 0;
  wire [1:0] l1, l2;

  Traffic_Light dut (.res(reset), .clk(clk), .l1(l1), .l2(l2));

  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
    #20 reset = 1;
    #1000 $finish;
  end

  always @(posedge clk)
    $display("t=%0t l1=%b l2=%b", $time, l1, l2);
endmodule