module car_counter(
    input clk, reset,
    input up, down,
    output reg [1:0] count
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 2'b00;
        else if (up && count < 3)
            count <= count + 1;
        else if (down && count > 0)
            count <= count - 1;
    end
endmodule