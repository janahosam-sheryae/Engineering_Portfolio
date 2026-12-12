package fifo_coverage_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import fifo_transaction_pkg::*;

  class fifo_coverage extends uvm_subscriber #(fifo_seq_item);
    `uvm_component_utils(fifo_coverage)

    fifo_seq_item item;
    covergroup fifo_cg;
      option.per_instance = 1;

      // Cover data inputs to ensure full range is tested
      cp_data_in: coverpoint item.data_in {
        bins low  = {[0:16383]};
        bins high = {[16384:65535]};
      }

      // Cover write enable
      cp_wr_en: coverpoint item.wr_en {
        bins inactive = {0};
        bins active   = {1};
      }

      // Cover read enable
      cp_rd_en: coverpoint item.rd_en {
        bins inactive = {0};
        bins active   = {1};
      }

      // Cross coverage between wr_en and rd_en (crucial for 100% functional coverage)
      cross cp_wr_en, cp_rd_en;

    endgroup

    function new(string name = "fifo_coverage", uvm_component parent);
      super.new(name, parent);
      fifo_cg = new();
    endfunction

    function void write(fifo_seq_item t);
      $cast(item, t);
      fifo_cg.sample();
    endfunction
  endclass
endpackage