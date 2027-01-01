package test_pkg;
	import uvm_pkg::*;

	`include "uvm_macros.svh"	

	`include "axi_rst_config.sv"
	`include "ahb_rst_config.sv"
	`include "axi_config.sv"
	`include "ahb_config.sv"

	`include "env_config.sv"
	
	`include "axi_rst_trans.sv"
	`include "ahb_rst_trans.sv"
	`include "axi_trans.sv"
	`include "ahb_trans.sv"


	`include "axi_rst_sequence.sv"
	`include "axi_sequencer.sv"
	`include "axi_driver.sv"
	`include "axi_monitor.sv"
	`include "axi_agent.sv"
	`include "axi_agent_top.sv"

	`include "axi_sequence.sv"
	`include "axi_rst_sequencer.sv"
	`include "axi_rst_driver.sv"
	`include "axi_rst_monitor.sv"
	`include "axi_rst_agent.sv"
	`include "axi_rst_agent_top.sv"

	`include "ahb_sequence.sv"
	`include "ahb_sequencer.sv"
	`include "ahb_driver.sv"
	`include "ahb_monitor.sv"
	`include "ahb_agent.sv"
	`include "ahb_agent_top.sv"

	`include "ahb_rst_sequence.sv"
	`include "ahb_rst_sequencer.sv"
	`include "ahb_rst_driver.sv"
	`include "ahb_rst_monitor.sv"
	`include "ahb_rst_agent.sv"
	`include "ahb_rst_agent_top.sv"


	`include "virtual_sequencer.sv"
	`include "virtual_sequence.sv"
	`include "scoreboard.sv"	

	`include "env.sv"
	`include "axi_ahb_test.sv"

endpackage

