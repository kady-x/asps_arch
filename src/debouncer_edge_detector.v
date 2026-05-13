module debouncer_edge_detector(
    input clk, reset,
    input sensor_in,
    output pulse_out
);
    reg [2:0] shift_reg;
    always @(posedge clk or posedge reset) begin
        if (reset)
            shift_reg <= 3'b111; 
        else
            shift_reg <= {shift_reg[1:0], sensor_in};
    end
    
    assign pulse_out = (shift_reg[2:1] == 2'b10);
endmodule
