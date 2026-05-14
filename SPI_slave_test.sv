//!done
//!// change the name only
package SPI_slave_test_pkg;
import SPI_slave_env_pkg::*;
import SPI_slave_config_pkg::*;
import SPI_slave_main_sequence_pkg::*;
import SPI_slave_reset_sequence_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh"


class SPI_slave_test extends uvm_test;
  `uvm_component_utils(SPI_slave_test)

  SPI_slave_env env;
  SPI_slave_config SPI_slave_cfg;
  virtual SPI_slave_if SPI_slave_vif;
  SPI_slave_main_sequence main_sequence;
  SPI_slave_reset_sequence reset_sequence;

  function new (string name = "SPI_slave_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction 

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    env = SPI_slave_env :: type_id :: create("env", this);
    SPI_slave_cfg = SPI_slave_config :: type_id :: create("SPI_slave_cfg");
    main_sequence = SPI_slave_main_sequence :: type_id :: create("main_sequence");
    reset_sequence = SPI_slave_reset_sequence :: type_id :: create("reset_sequence");

    if(!uvm_config_db #(virtual SPI_slave_if) :: get(this ,"", "IF", SPI_slave_cfg.SPI_slave_vif))
      `uvm_fatal("build_phase", "test - unable to get the virtual interface");

    uvm_config_db #(SPI_slave_config) ::set (this, "*", "CFG", SPI_slave_cfg);
  endfunction 

  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);
    
    //reset_sequence
    `uvm_info("run_phase", "reset asserted", UVM_LOW);
    reset_sequence.start(env.agt.sqr);
    `uvm_info("run_phase", "reset deasserted", UVM_LOW);

    //main_sequence
    `uvm_info("run_phase", "stimulus generated started", UVM_LOW);
    main_sequence.start(env.agt.sqr);
    `uvm_info("run_phase", "stimulus generated ended", UVM_LOW);
    
    phase.drop_objection(this);
  endtask :run_phase
endclass: SPI_slave_test
endpackage