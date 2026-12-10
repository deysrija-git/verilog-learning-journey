module demux_4_1_tb;
reg [1:0]sel;
reg i;
wire [3:0]y;
demux_1_4 dut(i,sel,y);

integer a;

initial begin
for(a=0;a<8;a=a+1)begin
{i,sel}=a;
#5;
end
$finish;
end
endmodule
