module slave_sva (
    input logic clk,
    input logic rst_n,
    input logic SS_n,
    input logic MOSI,
    input logic MISO,
    input logic rx_valid,
    input logic [7:0] rx_data,
    input logic tx_valid,
    input logic [7:0] tx_data
);
// 1. RESET ASSERTION + COVERAGE

  property reset_output;
    @(posedge clk)
      !rst_n |=> (MISO == 0 && rx_valid == 0 && rx_data == 0);
  endproperty
  assert_reset_output: assert property(reset_output)
    else $error("Output not properly reset!");
  cover_reset_output: cover property(reset_output);

// 2. RX_VALID TIMING ASSERTION + COVERAGE
property p_rx_valid_timing;
  @(posedge clk)
  disable iff (!rst_n)
  $rose(rx_valid) |-> (SS_n == 0);
endproperty

assert_rx_valid_timing : assert property (p_rx_valid_timing)
  else $error("rx_valid asserted while SS_n high!");

cover_rx_valid_timing : cover property (
  @(posedge clk)
  disable iff (!rst_n)
  $rose(rx_valid) ##[1:2] (SS_n == 0 && rx_valid)
);


// 3. SS_n → RX_VALID DEASSERTION ASSERTION + COVERAGE
property p_SS_n_rx_assertion;
  @(posedge clk)
  disable iff (!rst_n)
  $rose(SS_n) |-> ##[0:2] (!rx_valid);
endproperty

assert_SS_n_rx_assertion : assert property (p_SS_n_rx_assertion)
  else $error("rx_valid not deasserted after SS_n rose!");

cover_SS_n_rx_assertion : cover property (
  @(posedge clk)
  disable iff (!rst_n)
  $rose(SS_n) ##[0:2] (!rx_valid)
);

endmodule
