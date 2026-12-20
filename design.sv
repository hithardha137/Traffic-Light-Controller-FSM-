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