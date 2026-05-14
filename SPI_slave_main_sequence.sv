//!done
//!// change the name only
package SPI_slave_main_sequence_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import SPI_slave_sequence_item_pkg::*;

class SPI_slave_main_sequence extends uvm_sequence #(SPI_slave_sequence_item);
    `uvm_object_utils(SPI_slave_main_sequence);
    SPI_slave_sequence_item seq_item;

    function new (string name = "SPI_slave_main_sequence");
        super.new(name);
    endfunction 

    virtual task body;
        seq_item = SPI_slave_sequence_item :: type_id :: create("seq_item");
        repeat(10000) begin
            start_item(seq_item);
            assert(seq_item.randomize());
            finish_item(seq_item);
        end
    endtask
endclass
endpackage
