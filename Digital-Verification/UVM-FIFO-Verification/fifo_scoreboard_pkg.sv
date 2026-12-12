package fifo_scoreboard_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_transaction_pkg::*;

  class fifo_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(fifo_scoreboard)

    // Using fifo_seq_item (or FIFO_transaction depending on your transaction definition)
    uvm_analysis_imp #(fifo_seq_item, fifo_scoreboard) scoreboard_export;

    logic [15:0] data_out_ref;
    logic        full_ref;
    logic        almostfull_ref;
    logic        empty_ref;
    logic        almostempty_ref;
    logic        overflow_ref;
    logic        underflow_ref;
    logic        wr_ack_ref;

    logic [15:0] ref_fifo [$];
    int          fifo_depth = 8;
    int          correct_count = 0;
    int          error_count = 0;

    function new(string name = "fifo_scoreboard", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        scoreboard_export = new("scoreboard_export", this);
    endfunction

    function void reference_model(fifo_seq_item txn);
      if (!txn.rst_n) begin
        ref_fifo.delete();
        empty_ref       = 1'b1;
        almostempty_ref = 1'b0;
        full_ref        = 1'b0;
        almostfull_ref  = 1'b0;
        overflow_ref    = 1'b0;
        underflow_ref   = 1'b0;
        wr_ack_ref      = 1'b0;
      end else begin
        overflow_ref  = 1'b0;
        underflow_ref = 1'b0;
        wr_ack_ref    = 1'b0;

        case ({txn.wr_en, txn.rd_en})
          2'b10: begin // Write only
            if (ref_fifo.size() < fifo_depth) begin
              ref_fifo.push_back(txn.data_in);
              wr_ack_ref = 1'b1;
            end else begin
              overflow_ref = 1'b1;
            end
          end
          2'b01: begin // Read only
            if (ref_fifo.size() > 0) begin
              data_out_ref = ref_fifo.pop_front();
            end else begin
              underflow_ref = 1'b1;
            end
          end
          2'b11: begin // Simultaneous read and write
            if (ref_fifo.size() == 0) begin
              ref_fifo.push_back(txn.data_in);
              wr_ack_ref = 1'b1;
            end else if (ref_fifo.size() == fifo_depth) begin
              data_out_ref = ref_fifo.pop_front();
            end else begin
              data_out_ref = ref_fifo.pop_front();
              ref_fifo.push_back(txn.data_in);
              wr_ack_ref = 1'b1;
            end
          end
          default: ;
        endcase

        empty_ref       = (ref_fifo.size() == 0);
        almostempty_ref = (ref_fifo.size() == 1);
        full_ref        = (ref_fifo.size() == fifo_depth);
        almostfull_ref  = (ref_fifo.size() == fifo_depth - 1);
      end
    endfunction

    virtual function void write(fifo_seq_item txn);
      reference_model(txn);
      
      if (txn.rd_en && !empty_ref) begin
        if (txn.data_out === data_out_ref) begin
          correct_count++;
        end else begin
          error_count++;
          `uvm_error("SB_MISMATCH", $sformatf("Mismatch! Expected data_out: %0h, Actual data_out: %0h", data_out_ref, txn.data_out))
        end
      end
    endfunction

    function void report_phase(uvm_phase phase);
      super.report_phase(phase);
      `uvm_info("SB_REPORT", $sformatf("Test Finished! Correct: %0d, Errors: %0d", correct_count, error_count), UVM_NONE)
    endfunction

  endclass
endpackage