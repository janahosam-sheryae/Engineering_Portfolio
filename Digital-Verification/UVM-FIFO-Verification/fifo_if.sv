interface fifo_if (input logic clk);
  logic        rst_n;
  logic        wr_en;
  logic        rd_en;
  logic [15:0] data_in;
  logic [15:0] data_out;
  logic        full;
  logic        empty;
  logic        almostfull;
  logic        almostempty;
  logic        wr_ack;
  logic        overflow;
  logic        underflow;
endinterface