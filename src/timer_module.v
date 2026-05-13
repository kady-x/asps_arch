module timer_module(
    input clk, reset, tick_250ms, start_timer,
    output reg timer_done
);

    reg [4:0] ticks;
    reg active;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ticks <= 0;
            active <= 0;
            timer_done <= 0;
        end else if (start_timer) begin
            ticks <= 0;
            active <= 1;
            timer_done <= 0;
        end else if (active && tick_250ms) begin
            if (ticks == 19) begin 
                active <= 0;
                timer_done <= 1;
            end else begin
                ticks <= ticks + 1;
                timer_done <= 0;
            end
        end else begin
            timer_done <= 0;
        end
    end
endmodule
