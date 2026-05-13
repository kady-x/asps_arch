module timestamp_buffer(
    input clk, reset, store_en,
    input [1:0] car_id,
    input [15:0] global_time,
    output reg [15:0] entry_time
);

    reg [15:0] memory [0:3];

    integer i;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 4; i = i + 1) begin
                memory[i] <= 16'b0;
            end
            entry_time <= 16'b0;
        end else begin
            if (store_en) 
                memory[car_id] <= global_time;
            
            entry_time <= memory[car_id];
        end
    end
endmodule