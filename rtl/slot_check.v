module slot_check(input [2:0] a,b, output eq);

        wire [2:0] e;

        genvar i;

        generate
            for(i = 0; i < 3 ; i = i + 1) begin : cmp
                    comparator dut(.a(a[i]), .b(b[i]), .eq(e[i]));
            end
        endgenerate

        assign eq = &e;
endmodule