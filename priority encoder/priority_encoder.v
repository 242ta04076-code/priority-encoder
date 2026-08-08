module priority_encoder (
    input  wire [7:0] D,
    output reg  [2:0] Y,
    output reg        Valid
);

always @(*) begin

    // Default values
    Y = 3'b000;
    Valid = 1'b0;

    // D7 has highest priority
    if (D[7]) begin
        Y = 3'b111;
        Valid = 1'b1;
    end

    else if (D[6]) begin
        Y = 3'b110;
        Valid = 1'b1;
    end

    else if (D[5]) begin
        Y = 3'b101;
        Valid = 1'b1;
    end

    else if (D[4]) begin
        Y = 3'b100;
        Valid = 1'b1;
    end

    else if (D[3]) begin
        Y = 3'b011;
        Valid = 1'b1;
    end

    else if (D[2]) begin
        Y = 3'b010;
        Valid = 1'b1;
    end

    else if (D[1]) begin
        Y = 3'b001;
        Valid = 1'b1;
    end

    else if (D[0]) begin
        Y = 3'b000;
        Valid = 1'b1;
    end

end

endmodule