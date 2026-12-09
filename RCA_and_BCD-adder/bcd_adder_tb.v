module bcd_tb;
reg [3:0]a,b;
reg cin;
wire [3:0]sum;
wire cout;

bcd_adder dut(a,b,cin,sum,cout);

initial begin


      // Test 2: 5 + 7 = 12
        a= 4'b0101;
        b= 4'b0111;
        cin= 0;
        #10;
        
        // Test 3: 8 + 9 = 17
        a= 4'b1000;
        b= 4'b1001;
        cin= 0;
        #10;
        
        // Test 4: 9 + 9 + 1 = 19
        a= 4'b1001;
        b= 4'b1001;
        cin= 1;
        #10;
        
        // Test 5: 0 + 0 + 1 = 1
        a= 4'b0000;
        b= 4'b0000;
        cin= 1;
        #10;
        $display("A=%b B=%b Cin=%b | Cout=%b Sum=%b",
                 a, b, cin, cout, sum);
                 
                 $finish;
                 end

endmodule
