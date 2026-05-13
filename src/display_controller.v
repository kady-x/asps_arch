module display_controller(
    input display_en,
    input show_cost,       
    input [9:0] total_cost, 
    input [1:0] car_id,     
    input [1:0] car_count, 
    output [6:0] hex0,      
    output [6:0] hex1,      
    output [6:0] hex2,      
    output [6:0] hex3       
);
    
    wire [3:0] hundreds = (total_cost / 100);
    wire [3:0] tens = (total_cost % 100) / 10;
    wire [3:0] ones = total_cost % 10;

    wire [6:0] seg_id, seg_count, seg_hundreds, seg_tens, seg_ones;

    seven_seg_decoder dec_id    (.digit({2'b00, car_id}),   .seg(seg_id));    
    seven_seg_decoder dec_count (.digit({2'b00, car_count}), .seg(seg_count)); 
    seven_seg_decoder dec_o     (.digit(ones),              .seg(seg_ones));
    seven_seg_decoder dec_t     (.digit(tens),              .seg(seg_tens));
    seven_seg_decoder dec_h     (.digit(hundreds),          .seg(seg_hundreds));

    assign hex0 = display_en ? (show_cost ? seg_id : seg_count) : 7'b1111111;
    assign hex1 = (display_en && show_cost) ? seg_ones     : 7'b1111111;
    assign hex2 = (display_en && show_cost) ? seg_tens     : 7'b1111111;
    assign hex3 = (display_en && show_cost) ? seg_hundreds : 7'b1111111;

endmodule
