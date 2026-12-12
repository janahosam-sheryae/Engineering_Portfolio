package fifo_driver_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_transaction_pkg::*;

  class fifo_driver extends uvm_driver #(fifo_seq_item);
    `uvm_component_utils(fifo_driver)

    virtual fifo_if vif;

    function new(string name = "fifo_driver", uvm_component parent);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      if (!uvm_config_db#(virtual fifo_if)::get(this, "", "vif", vif))
        `uvm_fatal("DRV", "Virtual interface not found in config_db!")
    endfunction

    virtual task run_phase(uvm_phase phase);
      vif.rst_n   = 0;
      vif.wr_en   = 0;
      vif.rd_en   = 0;
      vif.data_in = 0;

      repeat(3) @(negedge vif.clk);
      vif.rst_n = 1;
      @(negedge vif.clk);

      forever begin
        seq_item_port.get_next_item(req);
        @(negedge vif.clk);
        vif.rst_n   = req.rst_n;
        vif.wr_en   = req.wr_en;
        vif.rd_en   = req.rd_en;
        vif.data_in = req.data_in;
        seq_item_port.item_done();
      end
    endtask
  endclass

endpackage