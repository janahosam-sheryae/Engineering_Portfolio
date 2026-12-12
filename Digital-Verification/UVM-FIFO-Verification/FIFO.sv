////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem (Corrected & Assertions-Enabled Version)
// Course: Digital Verification using SV & UVM
//
// Description: Synchronous FIFO Design with Concurrent Assertions 
////////////////////////////////////////////////////////////////////////////////

module FIFO(data_in, wr_en, rd_en, clk, rst_n, full, empty, almostfull, almostempty, wr_ack, overflow, underflow, data_out);
parameter FIFO_WIDTH = 16;
parameter FIFO_DEPTH = 8;

input [FIFO_WIDTH-1:0] data_in;
input clk, rst_n, wr_en, rd_en;

output reg [FIFO_WIDTH-1:0] data_out;
output reg wr_ack, overflow;
output full, empty, almostfull, almostempty, underflow;
 
localparam max_fifo_addr = $clog2(FIFO_DEPTH);

reg [FIFO_WIDTH-1:0] mem [FIFO_DEPTH-1:0];

reg [max_fifo_addr-1:0] wr_ptr, rd_ptr;
reg [max_fifo_addr:0] count;

// Write, Write Acknowledge, and Overflow Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        wr_ptr   <= 0;
        wr_ack   <= 0;
        overflow <= 0;
    end
    else begin
        wr_ack   <= 0;
        overflow <= 0;

        if ({wr_en, rd_en} == 2'b11 && full) begin
            // Write ignored when full during simultaneous read/write
        end
        else if (wr_en) begin
            if (count < FIFO_DEPTH) begin
                mem[wr_ptr] <= data_in;
                wr_ack      <= 1;
                wr_ptr      <= wr_ptr + 1;
            end
            else begin
                overflow <= 1;
            end
        end
    end
end

// Read Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        rd_ptr   <= 0;
        data_out <= 0;
    end
    else begin
        if ({wr_en, rd_en} == 2'b11 && empty) begin
            // Read ignored when empty during simultaneous read/write
        end
        else if (rd_en) begin
            if (count != 0) begin
                data_out <= mem[rd_ptr];
                rd_ptr   <= rd_ptr + 1;
            end
        end
    end
end

// Count Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        count <= 0;
    end
    else begin
        case ({wr_en, rd_en})
            2'b10: begin 
                if (count < FIFO_DEPTH)
                    count <= count + 1;
            end
            2'b01: begin 
                if (count > 0)
                    count <= count - 1;
            end
            2'b11: begin 
                if (empty)
                    count <= count + 1; 
                else if (full)
                    count <= count - 1; 
            end
            default: ;
        endcase
    end
end

// Combinational Flag Assignments
assign full         = (count == FIFO_DEPTH);
assign empty        = (count == 0);
assign underflow    = (empty && rd_en); 
assign almostfull   = (count == FIFO_DEPTH - 1); 
assign almostempty  = (count == 1);


// ==========================================
// STEP 5.b: CONCURRENT ASSERTIONS (SIM MACRO)
// ==========================================
`ifdef SIM

  // 1. Reset Behavior: Pointers and counters clear to 0
  property p_rst_behavior;
    @(posedge clk) (!rst_n) |-> (wr_ptr == 0 && rd_ptr == 0 && count == 0);
  endproperty
  assert property (p_rst_behavior) 
    else $error("[ASSERTION ERROR] Reset behavior failed: pointers/counters not zeroed.");

  // 2. Write Acknowledge Check
  property p_wr_ack;
    @(posedge clk) disable iff (!rst_n) (wr_en && !full) |=> wr_ack;
  endproperty
  assert property (p_wr_ack) 
    else $error("[ASSERTION ERROR] Write acknowledge (wr_ack) failed to assert.");

  // 3. Overflow Detection Check
  property p_overflow;
    @(posedge clk) disable iff (!rst_n) (wr_en && full) |=> overflow;
  endproperty
  assert property (p_overflow) 
    else $error("[ASSERTION ERROR] Overflow failed to assert when writing to a full FIFO.");

  // 4. Underflow Detection Check
  property p_underflow;
    @(posedge clk) disable iff (!rst_n) (rd_en && empty) |=> underflow;
  endproperty
  assert property (p_underflow) 
    else $error("[ASSERTION ERROR] Underflow failed to assert when reading from an empty FIFO.");

  // 5. Full Flag Assertion Check
  property p_full_flag;
    @(posedge clk) disable iff (!rst_n) (count == FIFO_DEPTH) |-> full;
  endproperty
  assert property (p_full_flag) 
    else $error("[ASSERTION ERROR] Full flag mismatch with count.");

  // 6. Empty Flag Assertion Check
  property p_empty_flag;
    @(posedge clk) disable iff (!rst_n) (count == 0) |-> empty;
  endproperty
  assert property (p_empty_flag) 
    else $error("[ASSERTION ERROR] Empty flag mismatch with count.");

  // 7. Almost Full Assertion Check
  property p_almostfull_flag;
    @(posedge clk) disable iff (!rst_n) (count == FIFO_DEPTH - 1) |-> almostfull;
  endproperty
  assert property (p_almostfull_flag) 
    else $error("[ASSERTION ERROR] Almost full flag mismatch.");

  // 8. Almost Empty Assertion Check
  property p_almostempty_flag;
    @(posedge clk) disable iff (!rst_n) (count == 1) |-> almostempty;
  endproperty
  assert property (p_almostempty_flag) 
    else $error("[ASSERTION ERROR] Almost empty flag mismatch.");

`endif

endmodule