// y = ~reset & enable & input_a & input_b  (reset overrides everything)
module gated_and (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = ~reset & enable & input_a & input_b;
endmodule
