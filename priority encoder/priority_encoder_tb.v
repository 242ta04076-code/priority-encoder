`timescale 1ns/1ps

module priority_encoder_tb;

reg [7:0] D;

wire [2:0] Y;
wire Valid;

priority_encoder uut (
    .D(D),
    .Y(Y),
    .Valid(Valid)
);

initial begin

    // Generate waveform
    $dumpfile("waveform.vcd");
    $dumpvars(0, priority_encoder_tb);

    $display("Time\tD\t\tY\tValid");

    // No input active
    D = 8'b00000000;
    #10;

    // D0 active
    D = 8'b00000001;
    #10;

    // D1 active
    D = 8'b00000010;
    #10;

    // D2 active
    D = 8'b00000100;
    #10;

    // D3 active
    D = 8'b00001000;
    #10;

    // D4 active
    D = 8'b00010000;
    #10;

    // D5 active
    D = 8'b00100000;
    #10;

    // D6 active
    D = 8'b01000000;
    #10;

    // D7 active
    D = 8'b10000000;
    #10;

    // Multiple inputs: D5 has priority
    D = 8'b00101010;
    #10;

    // Multiple inputs: D7 has priority
    D = 8'b11010101;
    #10;

    // Multiple inputs: D3 has priority
    D = 8'b00001101;
    #10;

    $finish;

end

initial begin

    $monitor("%0t\t%b\t%b\t%b",
             $time,
             D,
             Y,
             Valid);

end

endmodule