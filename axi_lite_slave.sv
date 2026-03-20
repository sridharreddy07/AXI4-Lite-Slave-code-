
`timescale 1ns/1ps
module axi_lite_slave (

    input  logic clk,
    input  logic rst,

    // WRITE ADDRESS CHANNEL
    input  logic [7:0] AWADDR,
    input  logic       AWVALID,
    output logic       AWREADY,

    // WRITE DATA CHANNEL
    input  logic [7:0] WDATA,
    input  logic       WVALID,
    output logic       WREADY,

    // WRITE RESPONSE CHANNEL
    output logic       BVALID,
    input  logic       BREADY,

    // READ ADDRESS CHANNEL
    input  logic [7:0] ARADDR,
    input  logic       ARVALID,
    output logic       ARREADY,

    // READ DATA CHANNEL
    output logic [7:0] RDATA,
    output logic       RVALID,
    input  logic       RREADY
);

    // -------------------------
    // Internal Registers
    // -------------------------
    logic [7:0] reg0, reg1;

    // -------------------------
    // WRITE LOGIC
    // -------------------------
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            AWREADY <= 0;
            WREADY  <= 0;
            BVALID  <= 0;
            reg0    <= 0;
            reg1    <= 0;
        end
        else begin
            // Address handshake
            if (AWVALID && !AWREADY)
                AWREADY <= 1;
            else
                AWREADY <= 0;

            // Data handshake
            if (WVALID && !WREADY)
                WREADY <= 1;
            else
                WREADY <= 0;

            // Perform write when both valid
            if (AWVALID && WVALID) begin
                case (AWADDR)
                    8'h00: reg0 <= WDATA;
                    8'h04: reg1 <= WDATA;
                endcase
                BVALID <= 1; // response ready
            end

            // Complete response
            if (BVALID && BREADY)
                BVALID <= 0;
        end
    end

    // -------------------------
    // READ LOGIC
    // -------------------------
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            ARREADY <= 0;
            RVALID  <= 0;
            RDATA   <= 0;
        end
        else begin
            // Address handshake
            if (ARVALID && !ARREADY)
                ARREADY <= 1;
            else
                ARREADY <= 0;

            // Provide read data
            if (ARVALID) begin
                case (ARADDR)
                    8'h00: RDATA <= reg0;
                    8'h04: RDATA <= reg1;
                    default: RDATA <= 8'h00;
                endcase
                RVALID <= 1;
            end

            // Complete read
            if (RVALID && RREADY)
                RVALID <= 0;
        end
    end

endmodule