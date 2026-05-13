module cost_calculator(
    input clk, reset,
    input [15:0] current_time,
    input [15:0] entry_time,
    input calculate_en, // enable signal when car exit
    output reg [9:0] cost
);

    parameter UNIT_COST = 1; 
    
    always @(posedge clk or posedge reset) begin
        if (reset)
            cost <= 0;
        else if (calculate_en) begin
            if (current_time >= entry_time)
                cost <= (current_time - entry_time) * UNIT_COST;
            else
                cost <= 0;
        end
    end
endmodule
