`timescale 1ns/1ps
// Self-checking testbench: reads practice-data.csv (case_id,reset,enable,input_a,input_b,expected_output)
module tb_gated_and;
    reg  reset, enable, input_a, input_b;
    wire y;

    gated_and dut (.reset(reset), .enable(enable), .input_a(input_a),
                   .input_b(input_b), .y(y));

    integer fd, rc, line_no, pass_cnt, fail_cnt;
    integer id, r, e, a, b, exp;
    reg [8*128-1:0] line;

    initial begin
        pass_cnt = 0; fail_cnt = 0; line_no = 0;
        fd = $fopen("practice-data.csv", "r");
        if (fd == 0) begin
            $display("ERROR: cannot open practice-data.csv");
            $finish;
        end
        rc = $fgets(line, fd);                      // skip header
        while ($fgets(line, fd) != 0) begin         // stops cleanly at EOF
            // case_id like T01: skip the 'T', read id then 5 fields
            rc = $sscanf(line, "T%d,%d,%d,%d,%d,%d", id, r, e, a, b, exp);
            if (rc == 6) begin
                line_no = line_no + 1;
                reset = r; enable = e; input_a = a; input_b = b;
                #10;
                if (y === exp[0]) begin
                    pass_cnt = pass_cnt + 1;
                    $display("PASS T%02d  rst=%b en=%b a=%b b=%b  exp=%0d obs=%b", id, reset, enable, input_a, input_b, exp, y);
                end else begin
                    fail_cnt = fail_cnt + 1;
                    $display("FAIL T%02d  rst=%b en=%b a=%b b=%b  exp=%0d obs=%b", id, reset, enable, input_a, input_b, exp, y);
                end
            end
        end
        $fclose(fd);
        $display("----\nVectors: %0d  Pass: %0d  Fail: %0d", line_no, pass_cnt, fail_cnt);
        if (fail_cnt == 0 && line_no > 0) $display("RESULT: ALL TESTS PASSED");
        else                              $display("RESULT: FAILURES DETECTED");
        $finish;
    end
endmodule
