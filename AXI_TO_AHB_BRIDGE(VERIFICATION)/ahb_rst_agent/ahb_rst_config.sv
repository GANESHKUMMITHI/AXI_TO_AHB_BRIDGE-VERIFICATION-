class ahb_rst_config extends uvm_object;
	`uvm_object_utils(ahb_rst_config)

	virtual ahb_rst_if vif3;
	
	uvm_active_passive_enum is_active;
	int no_of_duts=1;
	function new(string name="ahb_rst_config");
		super.new(name);
	endfunction
endclass