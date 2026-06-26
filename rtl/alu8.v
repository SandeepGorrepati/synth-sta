`timescale 1ns/1ps
// 8-bit registered ALU — real combinational cone (adder/sub) + I/O flops.
// Gives a meaningful critical path for synthesis + STA.
module alu8(input clk, input rstn,
            input  [7:0] a, input [7:0] b, input [2:0] op,
            output reg [7:0] y, output reg zero, output reg cout);
  reg [7:0] ra, rb; reg [2:0] rop;
  always @(posedge clk or negedge rstn)
    if(!rstn) begin ra<=0; rb<=0; rop<=0; end
    else      begin ra<=a; rb<=b; rop<=op; end
  reg [8:0] r;
  always @* begin
    case(rop)
      3'd0: r = ra & rb;
      3'd1: r = ra | rb;
      3'd2: r = ra ^ rb;
      3'd3: r = ra + rb;          // add (critical path: 8-bit ripple)
      3'd4: r = ra - rb;          // sub
      3'd5: r = {7'b0, (ra<rb)};  // set-less-than
      3'd6: r = ra << 1;
      default: r = rb;
    endcase
  end
  always @(posedge clk or negedge rstn)
    if(!rstn) {cout,y,zero} <= 0;
    else begin y<=r[7:0]; cout<=r[8]; zero<=(r[7:0]==8'b0); end
endmodule
