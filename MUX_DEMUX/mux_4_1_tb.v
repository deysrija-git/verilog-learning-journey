module mux4_1_tb;
reg [1:0]sel;
reg [3:0]i;
wire y;

mux_4_1 dut(sel,i,y);

integer a,b;

initial begin
for(a=0;a<16;a=a+1)begin
i=a;
for(b=0;b<4;b=b+1)begin
sel=b;

#5;

end
end

$finish;
  
end
endmodule
