module asps_fsm(
    input clk, reset, entry_p, exit_p,
    input [1:0] car_id,
    input [1:0] current_count,
    input timer_done,
    output reg display_mode, show_cost, empty_flag, full_flag,
    output reg [2:0] alarms,
    output reg up, down, store, restore, start_timer
);
    // storing car state if its in or out
    reg [3:1] cars_inside; 


    wire is_empty = (current_count == 0);
    wire is_full = (current_count == 3);
    wire valid_car = (car_id >= 1 && car_id <= 3);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            display_mode <= 0; 
            show_cost <= 0;
            empty_flag <= 1;
            full_flag <= 0;
            alarms <= 3'b000;
            up <= 0; down <= 0; store <= 0; restore <= 0; start_timer <= 0;
            cars_inside <= 3'b000;
        end else begin
            up <= 0; down <= 0; store <= 0; restore <= 0; start_timer <= 0;
            alarms <= 3'b000; 
            empty_flag <= is_empty;
            full_flag <= is_full;
            
            if (entry_p) begin
                start_timer <= 1;
                display_mode <= 1;
                show_cost <= 0;
                
                if (valid_car && cars_inside[car_id] == 1) begin
                    alarms[2] <= 1;
                end else if (valid_car && !is_full) begin
                    cars_inside[car_id] <= 1;
                    up <= 1;
                    store <= 1; 
                end else if (is_full) begin
                    alarms[1] <= 1;
                end
            end 
            else if (exit_p) begin
                start_timer <= 1;
                display_mode <= 1;
                show_cost <= 1;

                if (valid_car && cars_inside[car_id] == 0) begin
                    alarms[2] <= 1;
                end else if (valid_car && !is_empty) begin
                    cars_inside[car_id] <= 0; 
                    down <= 1; 
                    restore <= 1; 
                end else if (is_empty) begin
                    alarms[0] <= 1;
                end
            end 
            
            else if (timer_done) begin
                display_mode <= 0;
                show_cost <= 0;
            end
        end
    end
endmodule
