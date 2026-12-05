module mux(input [2:0] available, input [1:0] slot_no, input show_slot, output [2:0] display);

        wire d0,d1,d2;
        
        assign d0 = show_slot ? slot_no[0] : available[0];
        assign d1 = show_slot ? slot_no[1] : available[1];
        assign d2 = show_slot ? 1'b0       : available[2];

        assign display = {d2,d1,d0};

endmodule 