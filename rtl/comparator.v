module comparator(input a, b, output eq);
        xnor g1(eq, a, b);
endmodule 