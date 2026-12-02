//FULL ADDER CODE
module full_adder(
  input a,b,cin,
  output sum, carry
);
  wire w1,w2,w3;
  xor (sum, a,b,cin);
  xor( w1, a,b);
  and ( w2, a, b);
  and (w3, w1,cin);
  or (carry, w2, w3);
endmodule

//RIPPLE CARRY ADDER CODE

module ripple_carry_adder (
  input [4:1] a_rca, b_rca, 
  input cin_rca,
  output [4:1] sum_rca, 
  output cout
);
  wire w1,w2,w3;
  full_adder FA1(.a(a_rca[1]), .b(b_rca[1]), .cin(cin_rca), .sum(sum_rca[1]), .carry(w1));
  
  full_adder FA2(.a(a_rca[2]), .b(b_rca[2]), .cin(w1), .sum(sum_rca[2]), .carry(w2));
                    
  full_adder FA3(.a(a_rca[3]), .b(b_rca[3]), .cin(w2), .sum(sum_rca[3]), .carry(w3));
                    
  full_adder FA4(.a(a_rca[4]), .b(b_rca[4]), .cin(w3), .sum(sum_rca[4]), .carry(cout));
                
endmodule

//BCD ADDER CODE
                  
 module bcd_adder(
   input [4:1] a_bcd,b_bcd,
   input cin_bcd,
   output [4:1] sum_bcd,
   output cout_bcd
 );
   wire [4:1] sum_temp;
   wire cout_temp,a1,a2,o1;
   wire [4:1] b_bcd1;
   
   ripple_carry_adder rca1(.a_rca(a_bcd), .b_rca (b_bcd), .cin_rca(cin_bcd), .cout(cout_temp), .sum_rca(sum_temp));
   
   and (a1, sum_temp[4], sum_temp[3]);
   and (a2, sum_temp[4], sum_temp[2]);
   or (o1, cout_temp, a1,a2);
   
   assign b_bcd1[1]=0;
   assign b_bcd1[2]=o1;
   assign b_bcd1[3]=o1;
   assign b_bcd1[4]=0;
   assign cout_bcd =o1;
   
   ripple_carry_adder rca2(.a_rca(sum_temp), .b_rca (b_bcd1), .cin_rca(0), .cout(), .sum_rca(sum_bcd));
   
 endmodule
                      
                    
                    
                                      
  
  
  
