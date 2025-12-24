//LIFO Made by Sandzhi-Garia Ochirov
module lifo #(parameter DATA_WIDTH = 8, DEPTH = 8)
(
    input wire clk, rst, //clock, reset
    input wire [DATA_WIDTH-1 : 0] data_in, //inputs
    input wire pop, push, // push (wr_en), pop (rd_en)
    output reg [DATA_WIDTH -1 :0] data_out, //outputs
    output wire empty, full //conditions of the stack
);

reg [DATA_WIDTH - 1 : 0] stack [0:DEPTH - 1]; // memory of the stack
reg [$clog2(DEPTH) : 0] st_ptr; // stack pointer

assign empty = (st_ptr == 0); // EMPTY condition: stack pointer is at the top
assign full = (st_ptr == DEPTH); // FULL condition: stack pointer is at the bottom

always @(posedge clk) begin
    if (rst) begin //reset stack pointer and outputs, LIFO is empty
        st_ptr <= 0;
        data_out <= 0;
    end else begin
        if (push && !pop && !full) begin //PUSH to STACK
            stack[st_ptr] <= data_in; //push to the memory cell selected by the stack pointer
            st_ptr <= st_ptr + 1; //pointer incremented
        end else if(pop && !push && !empty) begin 
            data_out <= stack[st_ptr-1]; //pop from the memory cell selected by the stack pointer
            st_ptr <= st_ptr - 1; //pointer decremented
        end
    end
end

endmodule