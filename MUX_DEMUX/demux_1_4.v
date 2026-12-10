module demux_1_4(
input i,
input [1:0]sel,
output reg[3:0]y
);
always@(*) begin
case (sel)
2'b00: y = {1'b0, 1'b0, 1'b0, i};
2'b01: y = {1'b0, 1'b0, i, 1'b0};
2'b10: y = {1'b0, i, 1'b0, 1'b0};
2'b11: y = {i, 1'b0, 1'b0, 1'b0};
default: y = 4'b0000;
endcase
end
endmodule
