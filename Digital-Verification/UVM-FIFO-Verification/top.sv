`include "uvm_macros.svh"
import uvm_pkg::*;
import fifo_test_pkg::*; // Ensure the test package is imported

module top;
  // Clock Generation (Corrected and clean continuous toggle)
  logic clk;
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // 10ns clock period
  end

  // Interface Instance (Passing clock into the interface)
  fifo_if vif(clk);

  // DUT Instance
  FIFO #(
    .FIFO_WIDTH(16),
    .FIFO_DEPTH(8)
  ) DUT (
    .clk(vif.clk),
    .rst_n(vif.rst_n),
    .wr_en(vif.wr_en),
    .rd_en(vif.rd_en),
    .data_in(vif.data_in),
    .data_out(vif.data_out),
    .full(vif.full),
    .empty(vif.empty),
    .almostfull(vif.almostfull),
    .almostempty(vif.almostempty),
    .wr_ack(vif.wr_ack),
    .overflow(vif.overflow),
    .underflow(vif.underflow)
  );

  // Set virtual interface in config_db and kick off the test
  initial begin
    uvm_config_db#(virtual fifo_if)::set(null, "*", "vif", vif);
    run_test("fifo_test");
  end

endmodule