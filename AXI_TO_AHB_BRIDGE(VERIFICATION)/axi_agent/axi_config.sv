class axi_config extends uvm_object;
	`uvm_object_utils(axi_config)

	virtual axi_if vif1;

	uvm_active_passive_enum is_active;
	int no_of_duts=1;
	function new(string name="axi_config");
		super.new(name);
	endfunction
endclass