module seven_seg_decoder(
    input [3:0] digit,
    output reg [6:0] seg
);
    always @(*) begin
        // الموديول ده شغلته بسيطة: بياخد رقم من 0 لـ 9
        // وبيطلع الكود الخاص بالـ 7-segment عشان ينور الليدات الصح اللي بترسم الرقم ده
        // احنا مفترضين هنا إن الـ 7-segment من النوع Common Anode (الصفر بينور اللمبة والواحد بيطفيها)
        case(digit)
            0: seg = 7'b1000000; 1: seg = 7'b1111001; 2: seg = 7'b0100100;
            3: seg = 7'b0110000; 4: seg = 7'b0011001; 5: seg = 7'b0010010;
            6: seg = 7'b0000010; 7: seg = 7'b1111000; 8: seg = 7'b0000000;
            9: seg = 7'b0010000; default: seg = 7'b1111111; // في حالة الخطأ بنطفي كل حاجة
        endcase
    end
endmodule
