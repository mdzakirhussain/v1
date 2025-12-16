// Ripple Carry Adder using 1-bit Full Adder with Generate Statement

module full_adder (
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module ripple_carry_adder #(parameter WIDTH = 4) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input cin,
    output [WIDTH-1:0] sum,
    output cout
);
    wire [WIDTH:0] carry;
    
    assign carry[0] = cin;
    
    generate
        genvar i;
        for (i = 0; i < WIDTH; i = i + 1) begin : FA
            full_adder fa_inst (
                .a(a[i]),
                .b(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate
    
    assign cout = carry[WIDTH];
endmodule

// Testbench
module tb_ripple_carry_adder;
    parameter WIDTH = 4;
    
    reg [WIDTH-1:0] a, b;
    reg cin;
    wire [WIDTH-1:0] sum;
    wire cout;
    
    ripple_carry_adder #(WIDTH) uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );
    
    initial begin
        $monitor("Time=%0t | a=%b, b=%b, cin=%b | sum=%b, cout=%b", 
                 $time, a, b, cin, sum, cout);
        
        // Test cases
        cin = 0;
        
        a = 4'b0011; b = 4'b0001; #10;  // 3 + 1 = 4
        a = 4'b0101; b = 4'b0011; #10;  // 5 + 3 = 8
        a = 4'b1111; b = 4'b0001; #10;  // 15 + 1 = 16 (overflow)
        a = 4'b1010; b = 4'b0101; #10;  // 10 + 5 = 15
        
        cin = 1;
        a = 4'b0001; b = 4'b0001; #10;  // 1 + 1 + 1 = 3
        
        $finish;
    end
endmodule