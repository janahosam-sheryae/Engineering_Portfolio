package fifo_monitor_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_transaction_pkg::*;

  class fifo_monitor extends uvm_monitor;
    `uvm_component_utils(fifo_monitor)

    virtual fifo_if vif;
    uvm_analysis_port #(fifo_seq_item) item_collected_port;

    function new(string name = "fifo_monitor", uvm_component parent);
      super.new(name, parent);
      item_collected_port = new("item_collected_port", this);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      if (!uvm_config_db#(virtual fifo_if)::get(this, "", "vif", vif))
        `uvm_fatal("MON", "Virtual interface not found in config_db!")
    endfunction

    virtual task run_phase(uvm_phase phase);
      fifo_seq_item cloned_tr;
      @(posedge vif.rst_n);

      forever begin
        @(negedge vif.clk);
        cloned_tr = fifo_seq_item::type_id::create("cloned_tr");
        
        cloned_tr.rst_n       = vif.rst_n;
        cloned_tr.wr_en       = vif.wr_en;
        cloned_tr.rd_en       = vif.rd_en;
        cloned_tr.data_in     = vif.data_in;
        cloned_tr.data_out    = vif.data_out;
        cloned_tr.full        = vif.full;
        cloned_tr.empty       = vif.empty;
        cloned_tr.almostfull  = vif.almostfull;
        cloned_tr.almostempty = vif.almostempty;
        cloned_tr.wr_ack      = vif.wr_ack;
        cloned_tr.overflow    = vif.overflow;
        cloned_tr.underflow   = vif.underflow;

        item_collected_port.write(cloned_tr);
      end
    endtask
  endclass

endpackage