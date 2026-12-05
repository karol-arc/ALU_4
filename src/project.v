`default_nettype none

module tt_um_ALU
  (
    input [3:0] A,
    input [3:0] B,
    input [2:0] CTRL,
    output [3:0] RESULT
  );
  
  reg [3:0] RES;
  
  
  always @ (*)
    begin
      case(CTRL)
        3'b000: RES = A & B;
        3'b001: RES = A | B;
        3'b010: RES = A + B;
        3'b100: RES = A - B;
        3'b011: RES = A * B;
        3'b101: RES = A / B;
 
        default: RES = 4'b0000;
      endcase
    end
  
  assign RESULT = RES;
endmodule
