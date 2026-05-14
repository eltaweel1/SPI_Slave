//!done
//!// change the name only
package SPI_slave_config_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"

class SPI_slave_config extends uvm_object;
  `uvm_object_utils(SPI_slave_config);

  // Virtual interface handle
  virtual SPI_slave_if SPI_slave_vif;

  function new (string name = "SPI_slave_config");
    super.new(name);
  endfunction 
endclass    
endpackage