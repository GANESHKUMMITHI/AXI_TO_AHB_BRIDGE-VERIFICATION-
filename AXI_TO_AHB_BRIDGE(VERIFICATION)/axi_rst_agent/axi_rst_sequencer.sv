class axi_rst_sequencer extends uvm_sequencer#(axi_rst_trans);
	`uvm_component_utils(axi_rst_sequencer)
	
	function new(string name="axi_rst_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
endclass