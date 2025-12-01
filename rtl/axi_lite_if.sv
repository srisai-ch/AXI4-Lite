`timescale 1ns/1ps

interface axi_lite_if (input logic ACLK, input logic ARESETn);

  // -----------------------------
  // Write address channel (AW)
  // -----------------------------
  logic [31:0] AWADDR;
  logic        AWVALID;
  logic        AWREADY;

  // -----------------------------
  // Write data channel (W)
  // -----------------------------
  logic [31:0] WDATA;
  logic [3:0]  WSTRB;
  logic        WVALID;
  logic        WREADY;

  // -----------------------------
  // Write response channel (B)
  // -----------------------------
  logic [1:0]  BRESP;
  logic        BVALID;
  logic        BREADY;

  // -----------------------------
  // Read address channel (AR)
  // -----------------------------
  logic [31:0] ARADDR;
  logic        ARVALID;
  logic        ARREADY;

  // -----------------------------
  // Read data channel (R)
  // -----------------------------
  logic [31:0] RDATA;
  logic [1:0]  RRESP;
  logic        RVALID;
  logic        RREADY;

  // -----------------------------
  // Modport for a MASTER (drives requests)
  // -----------------------------
  modport master (
    input  ACLK, ARESETn,

    output AWADDR, AWVALID,
    input  AWREADY,

    output WDATA, WSTRB, WVALID,
    input  WREADY,

    input  BRESP, BVALID,
    output BREADY,

    output ARADDR, ARVALID,
    input  ARREADY,

    input  RDATA, RRESP, RVALID,
    output RREADY
  );

  // -----------------------------
  // Modport for a SLAVE (DUT)
  // -----------------------------
  modport slave (
    input  ACLK, ARESETn,

    input  AWADDR, AWVALID,
    output AWREADY,

    input  WDATA, WSTRB, WVALID,
    output WREADY,

    output BRESP, BVALID,
    input  BREADY,

    input  ARADDR, ARVALID,
    output ARREADY,

    output RDATA, RRESP, RVALID,
    input  RREADY
  );

endinterface
