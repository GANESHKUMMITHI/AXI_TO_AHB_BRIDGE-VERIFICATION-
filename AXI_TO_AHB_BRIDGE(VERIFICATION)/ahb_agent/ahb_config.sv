class ahb_config extends uvm_object;
	`uvm_object_utils(ahb_config)

	virtual ahb_if vif2;
	
	uvm_active_passive_enum is_active;
	int no_of_duts=1;
	function new(string name="ahb_config");
		super.new(name);
	endfunction
endclass