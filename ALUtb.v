module ALUtb();
reg [7:0]a,b;
reg [3:0]op;
wire [16:0]y;
integer i=0;
ALU dut(a,b,op,y);
initial
	begin
	a=8'b00000101;
	b=8'b00000011;
	for(i=0;i<16;i=i+1)
		begin
		#1;
		op=i;
		#1;
		end
	$finish;
	end
endmodule
