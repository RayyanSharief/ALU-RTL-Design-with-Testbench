`define ADD 4'b0000
`define SUB 4'b0001
`define MUL 4'b0010
`define DIV 4'b0011
`define MOD 4'b0100
`define NOT 4'b0101
`define OR 4'b0110
`define AND 4'b0111
`define NAND 4'b1000
`define NOR 4'b1001
`define XOR 4'b1010
`define XNOR 4'b1011
`define SHR 4'b1100
`define SHL 4'b1101
`define BUFF 4'b1110
`define INC 4'b1111

module ALU(input [7:0]a,b,input [3:0]op,output reg [16:0]y);
always@ (a,b,op)
	begin
		case(op)
			`ADD : y=a+b;
			`SUB : y=a-b;
			`MUL : y=a*b;
			`DIV : y=a/b;
			`MOD : y=a%b;
			`NOT : y=~a;
			`OR : y=a|b;
			`AND : y=a&b;
			`NAND : y=~(a&b);
			`NOR : y=~(a|b);
			`XOR : y=a^b;
			`XNOR : y=a~^b;
			`SHR : y=a>>1'b1;
			`SHL : y=a<<1'b1;
			`BUFF : y=b?a:1'bz;
			`INC : y=a+1;
		endcase
	
	end
endmodule
