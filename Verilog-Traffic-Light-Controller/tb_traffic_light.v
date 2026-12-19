
`timescale 1ns/1ps

module tb_traffic_light;

    reg clk;
    reg reset;

    wire red, green, yellow;

    traffic_light dut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .green(green),
        .yellow(yellow)
    );

    // Generate a clock with a 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Check the one-hot output
    task check_output;
        input expected_red;
        input expected_green;
        input expected_yellow;
        begin
            if ({red, green, yellow} ===
                {expected_red, expected_green, expected_yellow})
                $display("PASS at time %0t: R=%b G=%b Y=%b",
                         $time, red, green, yellow);
            else begin
                $display("FAIL at time %0t: R=%b G=%b Y=%b",
                         $time, red, green, yellow);
                $finish;
            end
        end
    endtask

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light);

        // Apply synchronous reset
        reset = 1;
        @(posedge clk);
        #1;
        check_output(1, 0, 0);  // RED

        // Release reset away from the rising edge
        @(negedge clk);
        reset = 0;

        // Cycle 1
        @(posedge clk); #1;
        check_output(0, 1, 0);  // GREEN

        @(posedge clk); #1;
        check_output(0, 0, 1);  // YELLOW

        @(posedge clk); #1;
        check_output(1, 0, 0);  // RED

        // Cycle 2
        @(posedge clk); #1;
        check_output(0, 1, 0);  // GREEN

        @(posedge clk); #1;
        check_output(0, 0, 1);  // YELLOW

        @(posedge clk); #1;
        check_output(1, 0, 0);  // RED

        $display("All tests passed!");
        $finish;
    end

endmodule
