`default_nettype none

module tt_um_ALU (
    input  wire [7:0] ui_in,    // Entradas dedicadas
    output wire [7:0] uo_out,   // Salidas dedicadas
    input  wire [7:0] uio_in,   // IOs: Ruta de entrada
    output wire [7:0] uio_out,  // IOs: Ruta de salida
    output wire [7:0] uio_oe,   // IOs: Habilitación de salida (1=salida, 0=entrada)
    input  wire       ena,      // Siempre en 1 cuando el diseño tiene energía
    input  wire       clk,      // Reloj
    input  wire       rst_n     // Reset activo en bajo
);

  // Asignación de pines de entrada:
  // ui_in[3:0] -> Operando A (4 bits)
  // ui_in[7:4] -> Operando B (4 bits)
  // uio_in[2:0] -> Selector CTRL (3 bits)
  wire [3:0] A    = ui_in[3:0];
  wire [3:0] B    = ui_in[7:4];
  wire [2:0] CTRL = uio_in[2:0];

  reg [3:0] RES;

  always @(*) begin
    case (CTRL)
      3'b000: RES = A & B;        // AND
      3'b001: RES = A | B;        // OR
      3'b010: RES = A + B;        // Suma
      3'b100: RES = A - B;        // Resta
      3'b011: RES = A * B;        // Multiplicación (4 bits bajos)
      3'b101: RES = A ^ B;        // XOR (Reemplaza A / B, ya que la división no sintetiza en OpenLane)
      default: RES = 4'b0000;
    endcase
  end

  // Asignación de salidas:
  // uo_out[3:0] entrega RESULT; los bits altos [7:4] se fijan en 0
  assign uo_out  = {4'b0000, RES};
  
  // Configura todos los pines bidireccionales (uio) como entradas
  assign uio_out = 8'b00000000;
  assign uio_oe  = 8'b00000000;

  // Evita advertencias del linter por señales no utilizadas
  wire _unused = &{ena, clk, rst_n, uio_in[7:3], 1'b0};

endmodule
