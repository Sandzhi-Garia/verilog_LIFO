8-bit LIFO (Stack) implemented on Verilog & Icarus in VS Code.

The LIFO supports basic push and pop operations, along with status flags
indicating whether the stack is empty or full. A synchronous testbench is
included to verify correct behavior under normal operating conditions.

It is recommended to look at the schematic to understand the signals and data flow.

Inputs:
- clk      : System clock
- rst      : Reset (resets stack pointer and output)
- push     : Push operation (write enable)
- pop      : Pop operation (read enable)
- data_in  : Input data to be pushed onto the stack

Outputs:
- data_out : Output data popped from the stack
- empty    : empty condition of the stack
- full     : full condition of the stack

Internal:
- stack[]  : Memory array used to store stack data
- st_ptr   : Stack pointer tracking the current stack depth


The stack pointer starts at 0 after reset, indicating an empty stack.
A PUSH operation stores data_in at the current stack pointer location and then increments the pointer.
A POP operation reads data from the top of the stack and then decrements the pointer.
PUSH/POP is ignored when the stack is full/empty respectively.

Empty condition:
empty = 1 when stack pointer == 0

Full condition:
full = 1 when stack pointer == DEPTH



TESTBENCH
The testbench performs the following steps:
1. Initializes all signals and applies reset.
2. Generates a clock with a 10 ns period.
3. Pushes 8 values into the stack with incrementing data.
4. Pops all values from the stack with decrementing the data.
5. Handles errors using assertions:
   - PUSH when full
   - POP when empty
6. Generates a VCD waveform file (lifo.vcd) for inspection.


SIMULATION
To compile and run using Icarus Verilog:

    iverilog -g2012 lifo.v lifo_TB.v -o lifo.vvp
    vvp lifo.vvp

Open the generated waveform with GTKWave:

    gtkwave lifo.vcd



ADDITIONAL NOTES
- This design assumes mutually exclusive push and pop operations.
- Parameters DATA_WIDTH and DEPTH can be adjusted.
- The project is intended for learning and verification practice only.
- Icarus and GTKWave need to be installed prior to running the files.
