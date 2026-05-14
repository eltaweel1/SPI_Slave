//!done
//!// change the name
//!// change the ports
interface SPI_slave_if (clk);
  input clk;
  logic MOSI, rst_n, SS_n, tx_valid;
  logic [7:0] tx_data;
  //output
  logic [9:0] rx_data;
  logic rx_valid, MISO;
  //expected
  logic [9:0] rx_data_ref;
  logic rx_valid_ref, MISO_ref;
endinterface : SPI_slave_if