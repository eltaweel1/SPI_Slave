//!done
//!// change the checking output
//!// change the name
package SPI_slave_scoreboard_pkg;
import uvm_pkg::*;
import SPI_slave_sequence_item_pkg::*;
import shared_pkg::*;
`include "uvm_macros.svh"

class SPI_slave_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(SPI_slave_scoreboard);

    uvm_analysis_export #(SPI_slave_sequence_item) sb_export;
    uvm_tlm_analysis_fifo #(SPI_slave_sequence_item) sb_fifo;
    SPI_slave_sequence_item seq_item_sb;

    int error_count = 0;
    int correct_count = 0;

    function new (string name = "SPI_slave_scoreboard", uvm_component parent = null);
        super.new(name, parent);
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        sb_export = new("sb_export", this);
        sb_fifo = new("sb_fifo", this);
    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        sb_export.connect(sb_fifo.analysis_export);
    endfunction 

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin 
            sb_fifo.get(seq_item_sb);
            //! change the checking output
            //*******************************
            if((seq_item_sb.rx_data != seq_item_sb.rx_data_ref) && 
               (seq_item_sb.rx_valid != seq_item_sb.rx_valid_ref) && 
               (seq_item_sb.MISO != seq_item_sb.MISO_ref)) begin 
                    error_count++;
                    `uvm_error("run_phase", 
                    $sformatf("Comparison faild,Transaction received by the DUT:%s while the reference out: 0b%0b",
                    seq_item_sb.convert2string(), seq_item_sb.rx_data_ref));
            end 
            else begin
                correct_count++;
                `uvm_info("run_phase", $sformatf("Correct out: %s", seq_item_sb.convert2string()), UVM_HIGH);
            end 
            //*******************************
        end 
    endtask

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("report_phase", $sformatf("Total successful transaction : %0d", correct_count), UVM_MEDIUM);
        `uvm_info("report_phase", $sformatf("Total falid transaction : %0d", error_count), UVM_MEDIUM);
    endfunction 
endclass 
endpackage