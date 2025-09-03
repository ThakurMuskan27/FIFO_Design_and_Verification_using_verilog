module fifo_tb ();
 
 reg clk, reset, wr_en, re_en;
 reg [7:0] wr_data;
 wire [7:0] re_data;
 wire full_flag, empty_flag;

 integer i,n;
 fifo dut ( .clk(clk), .reset(reset), .wr_en(wr_en), .wr_data(wr_data), .re_en(re_en), .re_data(re_data), .full_flag(full_flag), .empty_flag(empty_flag) );

 task delay ( input n ); 
	 begin  repeat (n) @(negedge clk);
 end 
 endtask 


 initial begin 
	 clk = 1'b0;
	 reset = 1'b1;
	 forever begin
		 #2 clk = !clk;
	 end 
 end 

 always @(negedge clk) begin

	 //if($test$plusargs("READ_AT_EMPTY")) begin
	 delay (1);
	 reset = 1'b0;
	 re_en = 1'b1;                       // verifying empty flag  and  also trying read at empty flag
	 delay(1);
// end 
 	
 	//if ($test$plusargs("SIMULTANEOUSLY")) begin
	 delay (1);
	 re_en = 1'b0;
	 wr_en = 1'b1;
	 wr_data = 8'b1111_1111;
	 delay (1);
	 re_en = 1'b1;
	 delay (1);

	 n=100;
	 for ( i=0; i<16; i=i+1 ) begin 
		 wr_data = {$random ( 2335 + n )};               //also overwrite is covered 
		 n=n+150;
		 delay (1);
	 end 

	 delay (1);
	 wr_en = 1'b0;                          //check empty flag after overwrite 
	 delay(5); 
	
	 //if($test$plusargs("FULL_FLAG")) begin
	 reset = 1'b1;
	 delay(1);
	 reset = 1'b0;
	 wr_en = 1'b1;
	 wr_data = {$random};
	 delay(1);
	 wr_data = {$random (100)};
	 delay(1);
	 wr_data = {$random (500)};
	 delay(1);
	 wr_data = {$random (1000)};
	 delay(1);
	 wr_data = {$random (300)};
	 delay(1);
	 re_en = 1'b1;
	 delay(3);
	 re_en = 1'b0;
	 n=100;
	 for ( i=0; i<16; i=i+1 ) begin 
		 wr_data = {$random ( 3548 + n )};             //writing with full flag
		 n=n+150;
		 delay (1);

	 end


	 $finish;
// end 
 end 
 endmodule
