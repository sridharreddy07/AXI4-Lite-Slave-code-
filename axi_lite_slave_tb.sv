`timescale 1ns/1ps
module axi_lite_slave_tb;

    logic clk, rst;

    logic [7:0] AWADDR, WDATA, ARADDR;
    logic AWVALID, WVALID, BREADY, ARVALID, RREADY;
    logic AWREADY, WREADY, BVALID, ARREADY, RVALID;
    logic [7:0] RDATA;

    // DUT
    axi_lite_slave dut(
        .clk(clk),
        .rst(rst),
        .AWADDR(AWADDR),
        .AWVALID(AWVALID),
        .AWREADY(AWREADY),
        .WDATA(WDATA),
        .WVALID(WVALID),
        .WREADY(WREADY),
        .BVALID(BVALID),
        .BREADY(BREADY),
        .ARADDR(ARADDR),
        .ARVALID(ARVALID),
        .ARREADY(ARREADY),
        .RDATA(RDATA),
        .RVALID(RVALID),
        .RREADY(RREADY)
    );

    // Clock
    initial clk = 0;
    always #10 clk = ~clk;

    // -------------------------
    // AXI WRITE TASK
    // -------------------------
    task axi_write(input [7:0] addr, input [7:0] data);
    begin
        @(posedge clk);
        AWADDR  <= addr;
        AWVALID <= 1;
        WDATA   <= data;
        WVALID  <= 1;

        wait(AWREADY && WREADY);

        @(posedge clk);
        AWVALID <= 0;
        WVALID  <= 0;

        BREADY <= 1;
        wait(BVALID);

        @(posedge clk);
        BREADY <= 0;
    end
    endtask

    // -------------------------
    // AXI READ TASK
    // -------------------------
    task axi_read(input [7:0] addr, output [7:0] data);
    begin
        @(posedge clk);
        ARADDR  <= addr;
        ARVALID <= 1;

        wait(ARREADY);

        @(posedge clk);
        ARVALID <= 0;

        RREADY <= 1;
        wait(RVALID);

        data = RDATA;

        @(posedge clk);
        RREADY <= 0;
    end
    endtask

    // -------------------------
    // TEST
    // -------------------------
    logic [7:0] rdata;

    initial begin
        rst = 1;
        AWVALID = 0; WVALID = 0; BREADY = 0;
        ARVALID = 0; RREADY = 0;

        #50 rst = 0;

        // WRITE
        axi_write(8'h00, 8'hA5);

        // READ
        axi_read(8'h00, rdata);

        $display("Read Data = %h", rdata);

        if (rdata == 8'hA5)
            $display("? PASS");
        else
            $display("? FAIL");

        #100 $finish;
    end

endmodule
