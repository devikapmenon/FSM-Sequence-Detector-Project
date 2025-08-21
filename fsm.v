module seq_detector (
    input clk,
    input reset,
    input in_bit,
    output reg detected
);
    // State encoding
    localparam S0 = 3'd0,
               S1 = 3'd1,
               S2 = 3'd2,
               S3 = 3'd3,
               S4 = 3'd4;

    reg [2:0] state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= S0;
        else
            state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (state)
            S0: next_state = in_bit ? S1 : S0;  
            S1: next_state = in_bit ? S1 : S2;  
            S2: next_state = in_bit ? S3 : S0;  
            S3: next_state = in_bit ? S4 : S2;  
            S4: next_state = in_bit ? S1 : S2;  
            default: next_state = S0;
        endcase
    end

    // Output logic
    always @(*) begin
        detected = (state == S4);  
    end
endmodule
