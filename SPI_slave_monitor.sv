//!done
//!// change the connections
//!// change the name
package SPI_slave_monitor_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"
import SPI_slave_sequence_item_pkg::*;
import shared_pkg::*;

class SPI_slave_monitor extends uvm_monitor;
    `uvm_component_utils(SPI_slave_monitor);

    virtual SPI_slave_if SPI_slave_vif;
    SPI_slave_sequence_item rsponce_seq_item;
    uvm_analysis_port #(SPI_slave_sequence_item) mon_ap; //analysis port

    function new (string name = "SPI_slave_monitor", uvm_component parent = null);
        super.new(name, parent);
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon_ap = new("mon_ap", this);
    endfunction : build_phase

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin 
            rsponce_seq_item = SPI_slave_sequence_item :: type_id :: create("rsponce_seq_item");
            //! change the connections
            //*******************************
            @(negedge SPI_slave_vif.clk);
            rsponce_seq_item.MOSI = SPI_slave_vif.MOSI;
            rsponce_seq_item.rst_n = SPI_slave_vif.rst_n;
            rsponce_seq_item.SS_n = SPI_slave_vif.SS_n;
            rsponce_seq_item.tx_valid = SPI_slave_vif.tx_valid;
            rsponce_seq_item.tx_data = SPI_slave_vif.tx_data;
            rsponce_seq_item.rx_data = SPI_slave_vif.rx_data;
            rsponce_seq_item.rx_valid = SPI_slave_vif.rx_valid;
            rsponce_seq_item.MISO = SPI_slave_vif.MISO;
            rsponce_seq_item.rx_data_ref = SPI_slave_vif.rx_data_ref;
            rsponce_seq_item.rx_valid_ref = SPI_slave_vif.rx_valid_ref;
            rsponce_seq_item.MISO_ref = SPI_slave_vif.MISO_ref;
            //*******************************
            mon_ap.write(rsponce_seq_item); //! write de heya elle bt3ml el brodcasting 
            `uvm_info("run_phase", rsponce_seq_item.convert2string(), UVM_HIGH);
        end 
    endtask
endclass
endpackage 
