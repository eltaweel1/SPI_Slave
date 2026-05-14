//!done
//!// change the connections
//!// change the name
package SPI_slave_reset_sequence_pkg;
`include "uvm_macros.svh"
import uvm_pkg::*;
import shared_pkg::*;
import SPI_slave_sequence_item_pkg::*;

class SPI_slave_reset_sequence extends uvm_sequence #(SPI_slave_sequence_item);
    `uvm_object_utils(SPI_slave_reset_sequence);
    SPI_slave_sequence_item seq_item;

    function new (string name = "SPI_slave_reset_sequence");
        super.new(name);
    endfunction 

    virtual task body;
        seq_item = SPI_slave_sequence_item :: type_id :: create("seq_item");
        start_item(seq_item);
        //! change the connections
        //*******************************
        seq_item.rst_n = 0; //active low
        //*******************************
        finish_item(seq_item);
    endtask
endclass
endpackage
