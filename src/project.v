`default_nettype none

module tt_um_example (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  reg [3:0] acc;
  wire [3:0] value = ui_in[3:0];
  wire [1:0] op = ui_in[5:4];

  always @(posedge clk)
    if (!rst_n) acc <= 0;
    else case (op)
      2'd0: acc <= value;
      2'd1: acc <= acc + value;
      2'd2: acc <= acc - value;
      2'd3: acc <= acc & value;
    endcase

  assign uo_out  = {4'b0, acc};
  assign uio_out = 0;
  assign uio_oe  = 0;

  wire _unused = &{ena, ui_in[7:6], uio_in, 1'b0};
endmodule
