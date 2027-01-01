class ahb_rst_sequencer extends uvm_sequencer#(ahb_rst_trans);
	`uvm_component_utils(ahb_rst_sequencer)
	
	function new(string name="ahb_rst_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
endclass