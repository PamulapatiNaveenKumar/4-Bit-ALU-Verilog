module tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;
wire carry;
wire zero;
wire overflow;

integer i;

alu4 uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .overflow(overflow)
);

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, tb);

    A = 4'b0011;
    B = 4'b0010;

    for (i = 0; i < 8; i = i + 1) begin
        opcode = i;
        #10;
        $display("A=%b B=%b Opcode=%b Result=%b Carry=%b Zero=%b Overflow=%b",
        A, B, opcode, result, carry, zero, overflow);
    end

    A = 4'b1111;
    B = 4'b0001;
    opcode = 3'b000;
    #10;

    A = 4'b0111;
    B = 4'b0001;
    opcode = 3'b000;
    #10;

    A = 4'b0010;
    B = 4'b0101;
    opcode = 3'b001;
    #10;

    $display("Simulation completed!");

    $finish;

end

endmodule
