//! change the covergroups
//!// change the name
package SPI_slave_coverage_pkg;
import uvm_pkg::*;
import SPI_slave_sequence_item_pkg::*;
`include "uvm_macros.svh"

class SPI_slave_coverage extends uvm_component;
    `uvm_component_utils(SPI_slave_coverage);

    uvm_analysis_export #(SPI_slave_sequence_item) cov_export;
    uvm_tlm_analysis_fifo #(SPI_slave_sequence_item) cov_fifo;
    SPI_slave_sequence_item seq_item_cov;

    //! change the covergroups
    covergroup cg;
        // 1- Add coverpoints on rx_data[9:8] to take all possible values and all possible transitions.
        rx_data_cp: coverpoint seq_item_cov.rx_data[9 : 8]{
            bins CMD_00 = {2'b00};
            bins CMD_01 = {2'b01};
            bins CMD_10 = {2'b10};
            bins CMD_11 = {2'b11};
        }
        SS_pattern_cp : coverpoint seq_item_cov.SS_n {
            bins normal_txn  = (1 => 0 [*12] => 1);
            bins long_txn    = (1 => 0 [*22] => 1);
        }

        // MOSI: coverpoint seq_item_cov.MOSI {
        //     bins write_address = (0 => 0 => 0);
        //     bins write_DATA    = (0 => 0 => 1);
        //     bins read_ADDRESS  = (1 => 1 => 0);
        //     bins read_DATA     = (1 => 1 => 1);
        // }

        MOSI: coverpoint seq_item_cov.rx_data[9:8] {
            bins write_address = {3'b00};
            bins write_DATA    = {3'b01};
            bins read_ADDRESS  = {3'b10};
            bins read_DATA     = {3'b11};
        }

        MOSI_SS_pattern_cp: cross SS_pattern_cp , MOSI {
            option.cross_auto_bin_max = 0 ;
            bins write_add_normal   = binsof (MOSI.write_address) && binsof (SS_pattern_cp.normal_txn);
            bins write_data_normal  = binsof (MOSI.write_DATA   ) && binsof (SS_pattern_cp.normal_txn);
            bins read_add_normal    = binsof (MOSI.read_ADDRESS ) && binsof (SS_pattern_cp.normal_txn);
            bins read_data_extended = binsof (MOSI.read_DATA    ) && binsof (SS_pattern_cp.long_txn  );
        }
        
    endgroup


    function new (string name = "SPI_slave_coverage", uvm_component parent = null);
        super.new(name, parent);
        //! create the covergroups 
        cg = new();
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        cov_export = new("cov_export", this);
        cov_fifo = new("cov_fifo", this);
    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        cov_export.connect(cov_fifo.analysis_export);
    endfunction 

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin 
            cov_fifo.get(seq_item_cov);
            //! covergroups sample();
            cg.sample();
        end 
    endtask
endclass 
endpackage