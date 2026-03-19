module fifo8x8(
    input clk, rst, we, re,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output full, empty
);

reg [3:0] wr_ptr, rd_ptr;
reg [7:0] mem [7:0];
integer i;

always @(posedge clk)
begin
    if(rst)
    begin
        wr_ptr <= 0;
        rd_ptr <= 0;

        for(i=0;i<8;i=i+1)
            mem[i] <= 0;
    end
    
    else begin

        if(we && !full)
        begin
            mem[wr_ptr[2:0]] <= data_in;
            wr_ptr <= wr_ptr + 1'b1;
        end
        
        if(re && !empty)
        begin
            data_out <= mem[rd_ptr[2:0]];
            rd_ptr <= rd_ptr + 1'b1;
        end
        
    end
end

assign empty = (wr_ptr == rd_ptr);

assign full =(wr_ptr[3] != rd_ptr[3]) && (wr_ptr[2:0] == rd_ptr[2:0]);

endmodule