module SPI_slave (MOSI,MISO,SS_n,clk,rst_n,rx_data,rx_valid,tx_data,tx_valid);

localparam IDLE      = 3'b000;
localparam CHK_CMD   = 3'b001;
localparam WRITE     = 3'b010;
localparam READ_ADD  = 3'b011;
localparam READ_DATA = 3'b100;

input            MOSI, clk, rst_n, SS_n, tx_valid;
input      [7:0] tx_data;
output reg [9:0] rx_data;
output reg       rx_valid, MISO;

reg [3:0] counter;
reg       received_address;

reg [2:0] cs, ns;

always @(posedge clk) begin
    if (~rst_n) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        IDLE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        CHK_CMD : begin
            if (SS_n)
                ns = IDLE;
            else begin
                if (~MOSI)
                    ns = WRITE;
                else begin
                    if (received_address) 
                        ns = READ_DATA; 
                    else
                        ns = READ_ADD;
                end
            end
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_DATA;
        end
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        MISO <= 0;
    end
    else begin
        case (cs)
            IDLE : begin
                rx_valid <= 0;
            end
            CHK_CMD : begin
                counter <= 10;      
            end
            WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            READ_DATA : begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 8;
                    end
                end
            end
        endcase
    end
end


`ifdef SIM
  property idle_to_chkcmd;
    @(posedge clk) disable iff (!rst_n) (cs == IDLE) |-> (cs == CHK_CMD);
  endproperty
  assert_idle_to_chkcmd: assert property (idle_to_chkcmd);
  cover_idle_to_chkcmd : cover  property (idle_to_chkcmd);

  property write_to_idle;
    @(posedge clk) disable iff (!rst_n) (cs == WRITE) |-> (cs == IDLE);
  endproperty
  assert_write_to_idle: assert property (write_to_idle);
  cover_write_to_idle : cover  property (write_to_idle);

  property readadd_to_idle;
    @(posedge clk) disable iff (!rst_n) (cs == READ_ADD) |-> (cs == IDLE);
  endproperty
  assert_readadd_to_idle: assert property (readadd_to_idle);
  cover_readadd_to_idle : cover  property (readadd_to_idle);

  property readdata_to_idle;
    @(posedge clk) disable iff (!rst_n) (cs == READ_DATA) |-> (cs == IDLE);
  endproperty
  assert_readdata_to_idle: assert property (readdata_to_idle);
  cover_readdata_to_idle : cover  property (readdata_to_idle);

  property chkcmd_legal_next;
    @(posedge clk) disable iff (!rst_n) (cs == CHK_CMD) |-> (cs inside {WRITE, READ_ADD, READ_DATA});
  endproperty
  assert_chkcmd_legal_next: assert property (chkcmd_legal_next);
  cover_chkcmd_legal_next : cover  property (chkcmd_legal_next);
`endif

endmodule