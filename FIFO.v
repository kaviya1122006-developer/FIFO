
module fifo (
    input clk,
    input reset,
    input wr_en,
    input rd_en,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output full,
    output empty
);

    reg [7:0] memory [0:15];

    reg [4:0] wr_ptr;
    reg [4:0] rd_ptr;

    assign empty = (wr_ptr == rd_ptr);
    assign full = (wr_ptr[4] != rd_ptr[4]) &&
                  (wr_ptr[3:0] == rd_ptr[3:0]);

    always @(posedge clk) begin
        if (reset) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            data_out <= 0;
        end
        else begin

            if (wr_en && !full) begin
                memory[wr_ptr[3:0]] <= data_in;
                wr_ptr <= wr_ptr + 1;
            end

            if (rd_en && !empty) begin
                data_out <= memory[rd_ptr[3:0]];
                rd_ptr <= rd_ptr + 1;
            end

        end
    end

endmodule

