//!done
//!// change the name
//!// change the DUT
import uvm_pkg::*;
`include "uvm_macros.svh"
import SPI_slave_test_pkg::*;

module top();
  bit clk;
  initial begin 
    clk = 0;
    forever #1 clk = ~clk;
  end 
  SPI_slave_if SPI_slaveif (clk);
  
  SPI_slave DUT (
    SPI_slaveif.MOSI, SPI_slaveif.MISO, SPI_slaveif.SS_n, clk, SPI_slaveif.rst_n,
    SPI_slaveif.rx_data, SPI_slaveif.rx_valid, SPI_slaveif.tx_data, SPI_slaveif.tx_valid
  );
  
  SPI_slave_Golden golden (
    SPI_slaveif.MOSI, SPI_slaveif.MISO_ref, SPI_slaveif.SS_n, clk, SPI_slaveif.rst_n,
    SPI_slaveif.rx_data_ref, SPI_slaveif.rx_valid_ref, SPI_slaveif.tx_data, SPI_slaveif.tx_valid
  );

  bind SPI_slave slave_sva sva_inst (
  .MOSI(SPI_slaveif.MOSI),
  .MISO(SPI_slaveif.MISO),
  .SS_n(SPI_slaveif.SS_n),
  .clk(clk),
  .rst_n(SPI_slaveif.rst_n),
  .rx_data(SPI_slaveif.rx_data),
  .rx_valid(SPI_slaveif.rx_valid),
  .tx_data(SPI_slaveif.tx_data)
  );

  initial begin 
    uvm_config_db #(virtual SPI_slave_if) ::set (null, "uvm_test_top", "IF", SPI_slaveif);
    run_test("SPI_slave_test");
  end 

endmodule