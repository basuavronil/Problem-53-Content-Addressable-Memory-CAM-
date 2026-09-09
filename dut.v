module cam_4x8 (
    input  wire       clk,
    input  wire       rst,
    
    // Write Port (To populate CAM entries)
    input  wire       we,
    input  wire [1:0] w_addr,
    input  wire [7:0] w_data,
    
    // Search Port (Content-Based Lookup)
    input  wire [7:0] search_data,
    output reg        match_found,
    output reg  [1:0] match_addr
);

    // Memory array: 4 locations x 8 bits
    reg [7:0] cam_array [0:3];
    integer i;

    // 1. Synchronous Write Logic
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 4; i = i + 1) begin
                cam_array[i] <= 8'h00;
            end
        end else if (we) begin
            cam_array[w_addr] <= w_data;
        end
    end

    // 2. Parallel Combinational Search Logic
    always @(*) begin
        match_found = 1'b0;
        match_addr  = 2'b00;

        // Search all locations in parallel
        for (i = 0; i < 4; i = i + 1) begin
            if (cam_array[i] == search_data) begin
                match_found = 1'b1;
                match_addr  = i[1:0]; // Return index of first match
            end
        end
    end

endmodule

// OR if we want to initially load data instead of write port ...
module cam_4x8_file_init (
    input  wire       clk,
    input  wire       rst,

    // Search Port (Content-Based Lookup)
    input  wire [7:0] search_data,
    output reg        match_found,
    output reg  [1:0] match_addr
);

    // Memory array: 4 locations x 8 bits
    reg [7:0] cam_array [0:3];
    integer i;

    // 1. Initial Memory Loading via $readmemh
    initial begin
        // Loads hex values from "cam_init.hex" into cam_array
        $readmemh("cam_init.hex", cam_array);
    end

    // 2. Optional Reset Logic (Re-loads or Clears Memory)
    always @(posedge clk) begin
        if (rst) begin
            // Re-initialize from file on reset, or clear to zero
            $readmemh("cam_init.hex", cam_array);
        end
    end

    // 3. Parallel Combinational Search Logic
    always @(*) begin
        match_found = 1'b0;
        match_addr  = 2'b00;

        for (i = 0; i < 4; i = i + 1) begin
            if (cam_array[i] == search_data) begin
                match_found = 1'b1;
                match_addr  = i[1:0];
            end
        end
    end

endmodule
