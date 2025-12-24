//Made by Sandzhi-Garia Ochirov
`timescale 1ns/1ns

module lifo_TB #(parameter DATA_WIDTH = 8, DEPTH = 8);

reg clk, rst, pop, push;
reg [DATA_WIDTH - 1 : 0] data_in;
wire [DATA_WIDTH - 1 : 0] data_out;
wire empty, full;

lifo #( // Instantiate the LIFO module and connect testbench signals
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH(DEPTH)
) dut( //Device Under Test
    .clk(clk),
    .rst(rst),
    .pop(pop),
    .push(push),
    .empty(empty),
    .full(full),
    .data_in(data_in),
    .data_out(data_out)
);

always #5 clk = ~clk; //clock step of 5ns

always @(posedge clk) begin // Assertions (error handling)
    if (push && full)
        $fatal(1, "PUSH when LIFO FULL");  // cannot push when full
    if (pop && empty)
        $fatal(1, "POP when LIFO EMPTY"); // cannot pop when empty
end

initial begin 
    $dumpfile("lifo.vcd");
    $dumpvars(0, lifo_TB);

    clk = 0;
    rst = 1; //reset
    pop = 0;
    push = 0;
    data_in = 0;

    #20;
    rst = 0;

    repeat(8) begin @(posedge clk); //PUSH
        push = 1; //enable
        data_in = data_in + 8'h11; // increment input by 11 in hex
        @(negedge clk); //hold push for half cycle
        push = 0; //disable
    end

    repeat(8) begin @(posedge clk); //POP
        pop = !empty; // pop if not empty
        @(negedge clk); //hold pop for half cycle
        pop = 0; //disable
    end

    @(posedge clk);
    pop = 0;
    push = 0;

    #20;
    $finish;

end
endmodule