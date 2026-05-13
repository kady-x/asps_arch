`timescale 1ns / 1ps

module asps_tb();

    reg clk;
    reg reset;
    reg entry_sensor;
    reg exit_sensor;
    reg [2:0] car_switches;

    wire [1:0] car_count;
    wire [6:0] hex0, hex1, hex2, hex3;
    wire empty_flag, full_flag, display_mode;
    wire [2:0] alarms;

    // UUT
    asps_top #(.TICK_MAX(12), .FAST_MAX(4)) uut (
        .clk(clk), 
        .reset(reset), 
        .entry_sensor(entry_sensor), 
        .exit_sensor(exit_sensor), 
        .car_switches(car_switches),
        .car_count(car_count),
        .hex0(hex0),
        .hex1(hex1),
        .hex2(hex2),
        .hex3(hex3),
        .empty_flag(empty_flag),
        .full_flag(full_flag),
        .alarms(alarms),
        .display_mode(display_mode)
    );

    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    initial begin
        reset = 1;
        entry_sensor = 1; 
        exit_sensor = 1;
        car_switches = 3'b000;
        #100;
        reset = 0;
        #100;

        // Car 1 entering
        $display("Time: %t | Car 1 attempting to enter...", $time);
        car_switches = 3'b001; 
        #20 entry_sensor = 0; 
        #100 entry_sensor = 1; 
        #50 car_switches = 3'b000;
        #50;

        // Car 2 entering
        $display("Time: %t | Car 2 attempting to enter...", $time);
        car_switches = 3'b010;  
        #20 entry_sensor = 0;
        #100 entry_sensor = 1;
        #50 car_switches = 3'b000;
        #50;

        // Car 1 entering again (Wrong Direction)
        $display("Time: %t | Car 1 attempting to enter again (Expected: Wrong Direction Alarm)...", $time);
        car_switches = 3'b001; 
        #20 entry_sensor = 0; 
        #100 entry_sensor = 1; 
        #50 car_switches = 3'b000; 
        #50;

        // Car 3 entering (Full)
        $display("Time: %t | Car 3 attempting to enter...", $time);
        car_switches = 3'b100; 
        #20 entry_sensor = 0;
        #100 entry_sensor = 1;
        #50 car_switches = 3'b000; 
        #200;

        // Car 1 exiting
        $display("Time: %t | Car 1 exiting...", $time);
        car_switches = 3'b001; 
        #20 exit_sensor = 0;   
        #100 exit_sensor = 1;
        #50 car_switches = 3'b000; 
        #500;
        
        // Car 1 exiting again (Wrong Direction)
        $display("Time: %t | Car 1 exiting again (Expected: Wrong Direction Alarm)...", $time);
        car_switches = 3'b001; 
        #20 exit_sensor = 0;
        #100 exit_sensor = 1;
        #50 car_switches = 3'b000; 
        #500;

        $display("Simulation Finished.");
        $stop;
    end
endmodule
