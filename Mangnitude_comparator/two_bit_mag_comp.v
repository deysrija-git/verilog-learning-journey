//gate level modeling of two bit magnitude commparator
module two_bit_mag_comp (
  input [1:0]a,b,
  output gt, eq,ls
);
  wire [12:1]w; 
  
  not n1(w[1],a[0]);
  not n2(w[2],a[1]);
  not n3(w[3],b[0]);
  not n4(w[4],b[1]);
  
  and (w[5], a[1],w[4]);
  and (w[6], a[1],a[0],w[3]);
  and (w[7], a[0],w[3],w[4]);
  or(gt, w[5],w[6],w[7]);
  
  xnor(w[8], a[1],b[1]);
  xnor(w[9], a[0],b[0]);
  and(eq, w[8],w[9]);
  
  and(w[10],w[2], b[1]);
  and(w[11], w[1], w[2], b[0]);
  and(w[12], w[1], b[1],b[0]);
  or(ls,w[10],w[11],w[12]);
  
endmodule
  
  
