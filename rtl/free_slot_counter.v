module free_slot_counter(input [3:0] free_slots, output [2:0] available);

        wire s1,s2,s3,s4,s5,c1,c2,c3,c4,c5;

        half_adder ha1(.a(free_slots[0]), .b(free_slots[1]), .sum(s1), .carry(c1));
        half_adder ha2(.a(free_slots[2]), .b(free_slots[3]), .sum(s2), .carry(c2));
        half_adder ha3(.a(s1), .b(s2), .sum(s3), .carry(c3));
        half_adder ha4(.a(c1), .b(c2), .sum(s4), .carry(c4));
        half_adder ha5(.a(c3), .b(s4), .sum(s5), .carry(c5));

        assign available = {(c5 | c4), s5, s3}; 
        
endmodule