package fifo_test_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_env_pkg::*;
  import fifo_sequences_pkg::*;

  class fifo_test extends uvm_test;
    `uvm_component_utils(fifo_test)

    fifo_env env;

    function new(string name = "fifo_test", uvm_component parent);
      super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env = fifo_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
      fifo_write_only_sequence wr_seq = fifo_write_only_sequence::type_id::create("wr_seq");
      fifo_read_only_sequence  rd_seq = fifo_read_only_sequence::type_id::create("rd_seq");
      fifo_write_read_sequence wr_rd_seq = fifo_write_read_sequence::type_id::create("wr_rd_seq");

      phase.raise_objection(this);
      
      `uvm_info("TEST", "Starting Write Only Sequence...", UVM_LOW)
      wr_seq.start(env.agt.sequencer);

      `uvm_info("TEST", "Starting Read Only Sequence...", UVM_LOW)
      rd_seq.start(env.agt.sequencer);

      `uvm_info("TEST", "Starting Write/Read Sequence...", UVM_LOW)
      wr_rd_seq.start(env.agt.sequencer);

      #100;
      phase.drop_objection(this);
    endtask
  endclass
endpackage