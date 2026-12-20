# Traffic-Light Controller FSM

## Week 1: Design Specification

- **FSM Type:** Moore Machine (Outputs depend only on the current state)
- **Clock:** Assumed 1 Hz (1 cycle = 1 second for simulation)

### States and Timers
- `S_RESET` (All Red): 10 cycles
- `S_0` (Road A Green, Road B Red): 16  cycles
- `S_1` (Road A Yellow, Road B Red): 6 cycles
- `S_2` (Road A Red, Road B Green): 16 cycles
- `S_3` (Road A Red, Road B Yellow): 6 cycles

### State Transitions
- `reset == 0` => `S_RESET`
- `S_RESET` => `S_0` (after 10 cycles)
- `S_0` => `S_1` (after 16 cycles)
- `S_1` => `S_2` (after 6 cycles)
- `S_2` => `S_3` (after 16 cycles)
- `S_3` => `S_0` (after 6 cycles)
- <img width="1280" height="720" alt="56374e71-5d34-4725-8f61-4bf17dc52d82" src="https://github.com/user-attachments/assets/6741ee17-01c9-4bf8-9452-94a32d685042" />
# design code
```verilog
module Traffic_Light (
  input res, clk,
  output reg [1:0] l1, l2
);

  parameter red = 2'b00, yellow = 2'b01, green = 2'b11;
  parameter s0 = 3'b000, s1 = 3'b001, s2 = 3'b010, s3 = 3'b011, sres = 3'b111;
  parameter t_sres = 10, t_s0 = 16, t_s1 = 6, t_s2 = 16, t_s3 = 6;

  reg [2:0] ps;
  reg [4:0] timer;

  always @(posedge clk or negedge res) begin
    if (!res) begin
      ps    <= sres;
      timer <= 0;
    end
    else begin
      timer <= timer + 1;
      case (ps)
        sres: if (timer == t_sres-1) begin ps <= s0; timer <= 0; end
        s0:   if (timer == t_s0-1)   begin ps <= s1; timer <= 0; end
        s1:   if (timer == t_s1-1)   begin ps <= s2; timer <= 0; end
        s2:   if (timer == t_s2-1)   begin ps <= s3; timer <= 0; end
        s3:   if (timer == t_s3-1)   begin ps <= s0; timer <= 0; end
        default: begin ps <= sres; timer <= 0; end
      endcase
    end
  end

  
  always @(*) begin
    case (ps)
      sres:begin l1 = red;l2 = red;end
      s0:begin l1 = green;  l2 = red;    end
      s1:begin l1 = yellow; l2 = red;    end
      s2:begin l1 = red;l2 = green;  end
      s3:begin l1 = red;l2 = yellow; end
      default: begin l1 = red;    l2 = red;    end
    endcase
  end

endmodule
```

# Test bench
```verilog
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
```
# Wave forms
<img width="2080" height="676" alt="traffic_light_vivado_style" src="https://github.com/user-attachments/assets/0042fc4d-cc88-4452-a6ce-52d492fddb69" />

