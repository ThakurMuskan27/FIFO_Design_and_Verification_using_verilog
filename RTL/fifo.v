module fifo ( clk, reset, wr_en, wr_data, re_en, re_data, full_flag, empty_flag );

 input clk, reset, wr_en, re_en;
 input [7:0] wr_data;
 output reg [7:0] re_data;
 output full_flag, empty_flag;

 reg [7:0] fifo [0:15];
 reg [4:0] w_ptr, r_ptr;

 integer i; 

 always @(posedge clk) begin 

	 if ( reset ) begin             // reset 
		 w_ptr <= 5'b00000;
		 r_ptr <= 5'b00000;

		 for ( i=0; i<16; i=i+1 ) begin 
			 fifo [ i ] = 8'b0000_0000;  //initializing the memory
		 end 
	 end

	 else if( wr_en && !full_flag ) begin       // writing operation 
		 fifo [ w_ptr[3:0] ] <= wr_data; 
		 w_ptr <= w_ptr + 1'b1; 

	 end 
 end

always @(posedge clk) begin

	if( !reset && re_en && !empty_flag ) begin       // reading operation 
		 re_data <= fifo [r_ptr[3:0]] ;
		 r_ptr <= r_ptr + 1'b1;
	 end 
 end 

 assign full_flag = ( w_ptr[4] != r_ptr[4] ) && ( w_ptr[3:0] == r_ptr[3:0] );         //full flag

 assign empty_flag = ( w_ptr == r_ptr );              // empty flag


 endmodule 
