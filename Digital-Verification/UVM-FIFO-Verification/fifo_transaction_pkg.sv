package fifo_transaction_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  class fifo_seq_item extends uvm_sequence_item;
    rand logic [15:0] data_in;
    rand logic        wr_en;
    rand logic        rd_en;
    rand logic        rst_n;

    // Outputs monitored from DUT / tracker fields
    logic [15:0] data_out;
    logic        full;
    logic        empty;
    logic        almostfull;
    logic        almostempty;
    logic        wr_ack;
    logic        overflow;
    logic        underflow;

    int RD_EN_ON_DIST = 30;
    int WR_EN_ON_DIST = 70;

    `uvm_object_utils_begin(fifo_seq_item)
        `uvm_field_int(data_in, UVM_ALL_ON)
        `uvm_field_int(wr_en,   UVM_ALL_ON)
        `uvm_field_int(rd_en,   UVM_ALL_ON)
        `uvm_field_int(rst_n,   UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "fifo_seq_item");
        super.new(name);
    endfunction

    // Method to change weights on the fly during different test phases
    function void set_weights(int wr_dist, int rd_dist);
        WR_EN_ON_DIST = wr_dist;
        RD_EN_ON_DIST = rd_dist;
    endfunction

    constraint c_rst {
        rst_n dist {1 := 98, 0 := 2};
    }

    constraint c_wr_en {
        wr_en dist {1 := WR_EN_ON_DIST, 0 := (100 - WR_EN_ON_DIST)};
    }

    constraint c_rd_en {
        rd_en dist {1 := RD_EN_ON_DIST, 0 := (100 - RD_EN_ON_DIST)};
    }

  endclass

endpackage