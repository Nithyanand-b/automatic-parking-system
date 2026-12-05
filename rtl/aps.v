module aps(     input [3:0] slot, 
                input show_slot, 
                output full, empty, 
                output [3:0] LED, 
                output [2:0] display, 
                output gate_entry_exit
        );

        wire [1:0] slot_no;
        wire [2:0] available;
        wire valid;

        free_slot_counter free_slot_counter1(.free_slots(slot), .available(available));

        prio_encoder prio_encoder1(.free_slots(slot), .slot_no(slot_no), .valid(valid));
        
        slot_check slot_check1(.a(available), .b(3'd4), .eq(empty));
        slot_check slot_check2(.a(available), .b(3'd0), .eq(full));

        mux mux1(.slot_no(slot_no), .available(available), .show_slot(show_slot), .display(display));

        decoder decoder1(.slot_no(slot_no), .valid(valid), .LED(LED));

        assign gate_entry_exit = valid;
endmodule