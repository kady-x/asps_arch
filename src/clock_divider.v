module clock_divider #(
    parameter TICK_MAX = 12499999, 
    parameter FAST_MAX = 49999     
)(
    input clk, reset,
    output reg tick_250ms,
    output reg clk_display
);
    // timers for clock division
    reg [23:0] cnt_slow;
    reg [15:0] cnt_fast;

    always @(posedge clk or posedge reset) begin
        if (reset) begin 
            cnt_slow <= 0; 
            tick_250ms <= 0; 
            cnt_fast <= 0; 
            clk_display <= 0; 
        end else begin
            // generating tick every 250 ms for timer module 
            if (cnt_slow == TICK_MAX) begin 
                cnt_slow <= 0; 
                tick_250ms <= 1; 
            end else begin 
                cnt_slow <= cnt_slow + 1; 
                tick_250ms <= 0; 
            end
            
            // generating fast tick every 1 ms for 7-segment display 
            if (cnt_fast == FAST_MAX) begin 
                cnt_fast <= 0; 
                clk_display <= ~clk_display; 
            end else begin
                cnt_fast <= cnt_fast + 1;
            end
        end
    end
endmodule
