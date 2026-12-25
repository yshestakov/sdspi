// Generic bidirectional IO buffer with the interface of the Xilinx IOBUF that sdio/sdfrontend.v instantiates, for tools that have no such primitive
// (Quartus infers the tri-state pin from this description, Icarus simulates it). Part of the FuseSoC core only; Vivado uses its own IOBUF
// (the core is used with the flag xilinx then, no generic one). Unlike bench/verilog/IOBUF.v the read value is the pin itself, so it is synthesizable.
module IOBUF (input wire T, input wire I, inout wire IO, output wire O);
	assign	IO = T ? 1'bz : I;
	assign	O  = IO;
endmodule
