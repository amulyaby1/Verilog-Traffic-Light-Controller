
module traffic_light (
    input  wire clk,
    input  wire reset,
    output wire red,
    output wire green,
    output wire yellow
);

    // Two flip-flops store the current state
    reg [1:0] state;

    wire S1 = state[1];
    wire S0 = state[0];

    wire D1, D0;

    // K-map-derived next-state equations
    assign D1 = S0;
    assign D0 = ~S1 & ~S0;

    // Moore output equations
    assign red    = ~S1 & ~S0;
    assign green  = ~S1 &  S0;
    assign yellow =  S1 & ~S0;

    // Synchronous, active-high reset
    always @(posedge clk) begin
        if (reset)
            state <= 2'b00;       // RED
        else
            state <= {D1, D0};
    end

endmodule
