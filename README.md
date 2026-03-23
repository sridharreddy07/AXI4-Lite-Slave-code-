it's not about the programming just understand the protocol of AXI4-Lite the programming is easy
Difference between AXI4 and AXI4_lite slave code
Here both are from same family, but used fpor different purposes
Here AXI4(full) is high performance data transfer, here multiple data travel in single go which is burst transfer. here its protocol works on parellelism, it can solve complex work. used for memory transfer and large data moment.
Here AXI4-Lite is simple control access or register access . Its single data transfer in single go.
BURST CONCEPT:
AXI4:         8 BYTES TRANSFER IN ONE TRANSACTION
AXI4_LITE :   1 BYTE TRANSFER IN ONE TRANSACTION (REPEAT 8  TIMES, SIMPLE BUT SLOWER)
AXI4 REAL WORLD USAGE CPU <-> RAM CPU <-> DMA
AXI4-LITE USAGE CPU <-> UART CPU <->GPIO
SO BASIC PINS ARE

ADDRESS CHANNEL:
AWADDR
AWVALID
AWREADY

DATA CHANNEL:
WDATA
WVALID
WREADY

SLAVE RESPONSE:
BVALID
BREADY

ALWAYS MAKE SURE DATA OR ADDRESS ACCEPTED ONLY WHEN
VALID AND READY ==1.

MASTER SENDS ADDRESS:
AWADDR =0X08:
AWVALID = 1:

WHEN SLAVE ACCEPT ADDRESS BY
AWREADY = 1:

WHEN AWADDR && AWVALID ==1:
ADDRESS ACCEPTED

MASTER SENDS DATA:
WDATA = 0XA5;
WVALID = 1; WHICH MEANS DATA IS PRESENT AND ITS VALID.

SLAVE WILL ACCEPT DATA WHEN
WREADY = 1;

SO WVALID && WREADY == 1 data accepeted

slave response 


similarly for read transaction


After  receiving data 0xA5 in addr 0x08 the data is approved
means Bvalid = 1;

And slave sends acknowlege to master 
Bready  =1;
Transaction approved.

when ARVALID AND ARREADY ==1 THEN READ ADDRESS ACCEPTED WHICH IS ARADDR

READ DATA HAPPENS AND, CAN BE READ FROM FULL REG1 WHICH IS A5

WHEN THIS HAPPENS WE HAVE TO SET RREADY AND RVALID ==1 SO THE READ IS COMPLETED.
