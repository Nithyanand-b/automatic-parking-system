module decoder(input [1:0] slot_no, input valid, output [3:0] LED);

        reg l0, l1, l2, l3;

        always@(*) begin
            l0 = valid &  ~slot_no[1] & ~slot_no[0];
            l1 = valid &  ~slot_no[1] & slot_no[0];
            l2 = valid &   slot_no[1] & ~slot_no[0];
            l3 = valid &   slot_no[1] & slot_no[0];
        end

        assign LED = {l3,l2,l1,l0};
endmodule 