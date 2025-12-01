AXI4-Lite Channels (Master → Slave / Slave → Master)

    AXI is split into 5 independent channels:
    1) Write Address (AW) – master → slave

        AWADDR – address
        AWVALID – master says “address is valid”
        AWREADY – slave says “I accept your address now”

    2) Write Data (W) – master → slave

        WDATA – data
        WSTRB – byte strobes (which bytes are valid)
        WVALID – master: “data valid”
        WREADY – slave: “data accepted”

    3) Write Response (B) – slave → master

        BRESP[1:0] – response (00 = OKAY)
        BVALID – slave: “response valid”
        BREADY – master: “I accept response”

    4) Read Address (AR) – master → slave

        ARADDR
        ARVALID
        ARREADY

    5) Read Data (R) – slave → master

        RDATA
        RRESP[1:0]
        RVALID
        RREADY

VALID / READY Handshake Rule

    Master:

        Asserts VALID when data/control is ready
        Holds VALID stable until READY && VALID handshake occurs

    Slave:

        Asserts READY when it can accept data
        Can deassert READY to apply back-pressure (optional)

AXI-Lite write = address (AW) + data (W) + response (B); each uses VALID/READY handshake.

AXI-Lite read = address (AR) then data+resp (R).

AXI4-Lite vs AXI4

    Key simplifications in AXI4-Lite:
        No bursts → one address maps to one data transfer.
        No AWLEN, AWSIZE, AWBURST, IDs, etc.
        Only single outstanding transaction per channel.

    This makes it much easier to:
        Design the DUT
        Write a transaction class (cmd, addr, wdata, rdata, wstrb, resp)
        Reason about scoreboard behavior
