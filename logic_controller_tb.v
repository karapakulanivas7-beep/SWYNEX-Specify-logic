
module logic_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

reg expected_output;

integer i;
integer pass_count;
integer fail_count;

logic_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    pass_count = 0;
    fail_count = 0;

    $display("R E A B | EXPECTED OBSERVED STATUS");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        expected_output = (i == 7);

        #10;

        if (output_y === expected_output) begin
            pass_count = pass_count + 1;
            $display("%b %b %b %b | %b       %b        PASS",
            reset, enable, input_a, input_b,
            expected_output, output_y);
        end
        else begin
            fail_count = fail_count + 1;
            $display("FAIL at test %0d", i);
        end

    end

    $display("------------------------------");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);

    if (fail_count == 0)
        $display("VERIFICATION SUCCESSFUL");
    else
        $display("VERIFICATION FAILED");

    $finish;

end

endmodule