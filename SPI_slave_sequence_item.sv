//!// change the name
//!// change the ports and data randomize 
//!// change the convert2string()
//!// change the convert2string_stimulus()
//! change constanint block
package SPI_slave_sequence_item_pkg;
import uvm_pkg::*;
import shared_pkg::*;
`include "uvm_macros.svh"

class SPI_slave_sequence_item extends uvm_sequence_item;
    `uvm_object_utils(SPI_slave_sequence_item);

    logic MOSI;
    rand logic [10:0] MOSI_array;
    rand logic  rst_n, SS_n, tx_valid;
    rand logic [7:0] tx_data;
    //output
    logic [9:0] rx_data;
    logic rx_valid, MISO;
    //expected
    logic [9:0] rx_data_ref;
    logic rx_valid_ref, MISO_ref;
    //counter 
    static int counter1 = 0;
    static int counter2 = 0;

    function new (string name = "SPI_slave_sequence_item");
        super.new(name);
    endfunction 

    function string convert2string();
        return $sformatf("%s reset = 0b%0b, SS_n = 0b%0b, tx_valid = 0b%0b, MOSI = 0b%0b, tx_data = 0b%0b, rx_data = 0b%0b, rx_valid = 0b%0b, MISO = 0b%0b",
        super.convert2string(), rst_n, SS_n, tx_valid, MOSI, tx_data, rx_data, rx_valid, MISO);
    endfunction

    function string convert2string_stimulus();
        return $sformatf("reset = 0b%0b, SS_n = 0b%0b, tx_valid = 0b%0b, MOSI = 0b%0b, tx_data = 0b%0b",
        rst_n, SS_n, tx_valid, MOSI, tx_data);
    endfunction
 
    //! constanint block
    
    constraint c1 {
      // 1- The reset signal (rst_n) shall be deasserted most of the time.
      rst_n dist{1 := 95 , 0 := 5};

      // 2- The SS_n signal to be high for one cycle every 13 cycles for all cases except read data to be
      // high for one cycle every 23 cycles.
      
      SS_n == ((counter1 == 0) ? 1 : 0);

      // 3- Declare a randomized array to drive bit by bit the MOSI and the first 3 bits sent serially to the
      // MOSI after the SS_n falls and reach chk_cmd are valid combinations only (000, 001, 110, 111).
      MOSI_array[10:8] inside {3'b000, 3'b001, 3'b110, 3'b111};



      // 4- The tx_valid signal to be high in case of read data.
      if (MOSI_array[10:8] == 3'b111)
          tx_valid == 1;
      else
          tx_valid == 0;
    }
    
    // Pre/Post Randomization
      function void pre_randomize();
        if (counter1 != 0) begin
          counter1--;
          if (counter1 <= 0)
            MOSI_array.rand_mode(1);
          // READ_DATA handling
          if (MOSI_array[10:8] == 3'b111) begin
            if ((counter2 > 0) && (counter1 < 22)) begin
              MOSI = MOSI_array[counter2 - 1];
              counter2--;
            end
          end
          // WRITE or ADD handling
          else if ((counter2 > 0) && (counter1 < 12)) begin
            MOSI = MOSI_array[counter2 - 1];
            counter2--;
          end
        end
      endfunction


      function void post_randomize();
        // Start of a new sequence or after reset
        if ((!rst_n) || (counter1 == 0)) begin
          counter2 = 11;
          // Choose counter1 length based on first bits
          counter1 = (MOSI_array[10:8] == 3'b111) ? 23 : 13;
          // Disable randomization during an operation
          MOSI_array.rand_mode(0);
        end
      endfunction

endclass
endpackage