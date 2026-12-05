module prio_encoder(input [3:0] free_slots, output [1:0] slot_no, output valid);

        wire p1,p2,p3;
        
        assign p1 = free_slots[1] & ~free_slots[0];
        // bug assign p1 = free_slots[1];
        assign p2 = free_slots[2] & ~free_slots[1] & ~free_slots[0];
        assign p3 = free_slots[3] & ~free_slots[2] & ~free_slots[1] & ~free_slots[0];

        assign slot_no = {(p3|p2), (p3|p1)};
        assign valid = |free_slots;

endmodule
