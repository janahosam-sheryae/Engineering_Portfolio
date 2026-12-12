package fifo_sequences_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_transaction_pkg::*;

  // 1. Write Only Sequence (Overfills the FIFO to trigger FULL and OVERFLOW)
  class fifo_write_only_sequence extends uvm_sequence #(fifo_seq_item);
    `uvm_object_utils(fifo_write_only_sequence)
    function new(string name = "fifo_write_only_sequence"); super.new(name); endfunction

    virtual task body();
      fifo_seq_item req;
      // FIFO depth is 8, loop 12 times to guarantee overflowing the FIFO!
      repeat (12) begin
        req = fifo_seq_item::type_id::create("req");
        start_item(req);
        assert(req.randomize() with { wr_en == 1; rd_en == 0; });
        finish_item(req);
      end
    endtask
  endclass

  // 2. Read Only Sequence (Drains the FIFO to trigger EMPTY and UNDERFLOW)
  class fifo_read_only_sequence extends uvm_sequence #(fifo_seq_item);
    `uvm_object_utils(fifo_read_only_sequence)
    function new(string name = "fifo_read_only_sequence"); super.new(name); endfunction

    virtual task body();
      fifo_seq_item req;
      repeat (12) begin
        req = fifo_seq_item::type_id::create("req");
        start_item(req);
        assert(req.randomize() with { wr_en == 0; rd_en == 1; });
        finish_item(req);
      end
    endtask
  endclass

  // 3. Constrained Random Mixed Sequence (Hits all cross-coverage bins)
  class fifo_write_read_sequence extends uvm_sequence #(fifo_seq_item);
    `uvm_object_utils(fifo_write_read_sequence)
    function new(string name = "fifo_write_read_sequence"); super.new(name); endfunction

    virtual task body();
      fifo_seq_item req;
      repeat (100) begin
        req = fifo_seq_item::type_id::create("req");
        start_item(req);
        assert(req.randomize()); // Randomly hits all combinations of wr_en, rd_en, and data
        finish_item(req);
      end
    endtask
  endclass

endpackage