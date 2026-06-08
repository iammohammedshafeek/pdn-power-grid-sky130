module accumulator (
input wire clk,
input wire rst_n,

input wire en,
input wire [7:0] data_in,
output reg [15:0] accum_out,
output reg overflow
);
wire [15:0] sum;
assign sum = accum_out + {8'b0, data_in};
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
accum_out <= 16'b0;
overflow <= 1'b0;
end else if (en) begin
overflow <= sum[15] & ~accum_out[15];
accum_out <= sum;
end
end
endmodule
