module tb;
    reg  [3:0] slot;
    reg        show_slot;
    wire       full, empty;
    wire [3:0] LED;
    wire [2:0] display;
    wire       gate_entry_exit;

    aps dut(.slot(slot), .show_slot(show_slot),
            .full(full), .empty(empty),
            .LED(LED), .display(display),
            .gate_entry_exit(gate_entry_exit));

    integer i, j, k, errors, passed;
    reg [2:0] expected_available;
    reg [1:0] expected_slot_no;
    reg       expected_valid, expected_full, expected_empty;
    reg [3:0] expected_LED;
    reg [2:0] expected_display;
    reg       fail;

    initial begin
        errors = 0;
        passed = 0;

        $display("%4s | %9s | %4s | %5s | %3s | %7s | %15s | %6s",
                 "SLOT", "SHOW_SLOT", "FULL", "EMPTY", "LED",
                 "DISPLAY", "GATE_ENTRY_EXIT", "RESULT");

        for (k = 0; k < 2; k = k + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                slot      = i;
                show_slot = k;
                #10;

                
                expected_available = 0;
                expected_slot_no   = 0;

                for (j = 0; j < 4; j = j + 1)
                    if (slot[j]) expected_available = expected_available + 1;

                for (j = 3; j >= 0; j = j - 1)
                    if (slot[j]) expected_slot_no = j;

                expected_valid   = |slot;
                expected_full    = (expected_available == 3'd0);
                expected_empty   = (expected_available == 3'd4);
                expected_display = show_slot ? expected_slot_no : expected_available;
                expected_LED     = expected_valid ? (4'b0001 << expected_slot_no) : 4'b0000;

                
                fail = (dut.available   !== expected_available) ||
                       (dut.slot_no     !== expected_slot_no)   ||
                       (dut.valid       !== expected_valid)     ||
                       (full            !== expected_full)      ||
                       (empty           !== expected_empty)     ||
                       (LED             !== expected_LED)       ||
                       (display         !== expected_display)   ||
                       (gate_entry_exit !== expected_valid);

                $display("%4b | %9b | %4b | %5b | %4b | %7d | %15b | %6s",
                         slot, show_slot, full, empty, LED, display,
                         gate_entry_exit, fail ? "FAIL" : "PASS");

                if (fail) errors = errors + 1;
                else      passed = passed + 1;
            end
        end

        $display("ERRORS : %0d", errors);
        $display("PASSED : %0d", passed);
        $display("PASS PERCENTAGE : %0.1f%%", (100.0 * passed) / 32);
        $display("FAIL PERCENTAGE : %0.1f%%", (100.0 * errors) / 32);
        $finish;
    end
endmodule