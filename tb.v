
`timescale 1ns / 1ps

module cam_tb;

    reg        clk;
    reg        rst;
    reg        we;
    reg  [1:0] w_addr;
    reg  [7:0] w_data;
    reg  [7:0] search_data;
    wire       match_found;
    wire [1:0] match_addr;

    cam_4x8 uut (
        .clk(clk),
        .rst(rst),
        .we(we),
        .w_addr(w_addr),
        .w_data(w_data),
        .search_data(search_data),
        .match_found(match_found),
        .match_addr(match_addr)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst = 1; we = 0;
        w_addr = 0; w_data = 0; search_data = 0;
        #15 rst = 0;

        // Load CAM entries
        @(posedge clk); we = 1; w_addr = 2'd0; w_data = 8'hAA;
        @(posedge clk); we = 1; w_addr = 2'd1; w_data = 8'hBB;
        @(posedge clk); we = 1; w_addr = 2'd2; w_data = 8'hCC;
        @(posedge clk); we = 1; w_addr = 2'd3; w_data = 8'hDD;
        @(posedge clk); we = 0;

        // Test Search Operations
        #5;
        search_data = 8'hCC; // Should match Address 2
        #2;
        $display("Searching 0xCC -> Match: %b | Address: %d", match_found, match_addr);

        search_data = 8'hFF; // Should fail (No match)
        #2;
        $display("Searching 0xFF -> Match: %b | Address: %d", match_found, match_addr);

        $finish;
    end

endmodule
