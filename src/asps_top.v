module asps_top #(
    parameter TICK_MAX = 12499999,
    parameter FAST_MAX = 49999
)(
    input clk, reset,
    input entry_sensor, exit_sensor,
    input [2:0] car_switches,
    output [6:0] hex0, hex1, hex2, hex3,
    output empty_flag, full_flag,
    output [2:0] alarms,
    output display_mode,
    output [1:0] car_count
);
    wire [1:0] active_car_id = (car_switches[0]) ? 2'd1 :
                               (car_switches[1]) ? 2'd2 :
                               (car_switches[2]) ? 2'd3 : 2'd0;

    wire tick, clk_disp, entry_p, exit_p, up, down, store, restore, start_t, t_done;
    wire [1:0] count;
    wire [15:0] g_time, e_time;
    wire [9:0] cost;
    wire show_cost;

    wire [2:0] raw_alarms;
    reg  [2:0] alarm_latch;
    reg  [3:0] alarm_tick_count;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            alarm_latch      <= 3'b000;
            alarm_tick_count <= 4'd0;
        end else begin
            if (raw_alarms != 3'b000) begin
                alarm_latch      <= raw_alarms;
                alarm_tick_count <= 4'd8;
            end else if (alarm_tick_count > 0 && tick) begin
                alarm_tick_count <= alarm_tick_count - 1;
                if (alarm_tick_count == 4'd1)
                    alarm_latch <= 3'b000;
            end
        end
    end
    
    assign alarms = alarm_latch;

    // Global clock counter
    reg [15:0] global_counter;
    always @(posedge clk or posedge reset) begin
        if (reset) global_counter <= 0;
        else if (tick) global_counter <= global_counter + 1;
    end

    // Clock divider
    clock_divider #(.TICK_MAX(TICK_MAX), .FAST_MAX(FAST_MAX)) cd (
        .clk(clk), .reset(reset), 
        .tick_250ms(tick), .clk_display(clk_disp)
    );
    
    // Entry sensor debouncer
    debouncer_edge_detector ed_entry (
        .clk(clk), .reset(reset), .sensor_in(entry_sensor), .pulse_out(entry_p)
    );
    
    // Exit sensor debouncer
    debouncer_edge_detector ed_exit (
        .clk(clk), .reset(reset), .sensor_in(exit_sensor), .pulse_out(exit_p)
    );
    
    // Car counter
    car_counter cc (
        .clk(clk), .reset(reset), .up(up), .down(down), .count(count)
    );
    assign car_count = count;
    
    // Finite State Machine
    asps_fsm fsm (
        .clk(clk), .reset(reset), 
        .entry_p(entry_p), .exit_p(exit_p),
        .car_id(active_car_id),
        .current_count(count), .timer_done(t_done),
        .display_mode(display_mode), .show_cost(show_cost),
        .empty_flag(empty_flag), .full_flag(full_flag), 
        .alarms(raw_alarms), 
        .up(up), .down(down), .store(store), .restore(restore), .start_timer(start_t)
    );
    
    // Timer module
    timer_module tm (
        .clk(clk), .reset(reset), .tick_250ms(tick), .start_timer(start_t), .timer_done(t_done)
    );
    
    // Timestamp buffer
    timestamp_buffer buf1 (
        .clk(clk), .reset(reset), .store_en(store), .car_id(active_car_id), 
        .global_time(global_counter), .entry_time(e_time)
    );
    
    // Cost calculator
    cost_calculator calc (
        .clk(clk), .reset(reset), .current_time(global_counter), 
        .entry_time(e_time), .calculate_en(restore), .cost(cost)
    );

    // Display controller
    display_controller dc (
        .display_en(display_mode), .show_cost(show_cost), 
        .total_cost(cost), .car_id(active_car_id),
        .car_count(count),
        .hex0(hex0), .hex1(hex1), .hex2(hex2), .hex3(hex3)
    );

endmodule
