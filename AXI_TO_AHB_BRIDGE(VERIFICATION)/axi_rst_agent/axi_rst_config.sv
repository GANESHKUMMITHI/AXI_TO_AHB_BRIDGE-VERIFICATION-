class axi_rst_config extends uvm_object;
	`uvm_object_utils(axi_rst_config)
	
	virtual axi_rst_if vif4;

	uvm_active_passive_enum is_active;
	int no_of_duts=1;
	function new(string name="axi_rst_config");
		super.new(name);
	endfunction
endclass