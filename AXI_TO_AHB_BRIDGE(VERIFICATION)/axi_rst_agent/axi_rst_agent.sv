class axi_rst_agent extends uvm_agent;
	`uvm_component_utils(axi_rst_agent)
	
	axi_rst_driver drvh;
	axi_rst_monitor monh;
	axi_rst_sequencer seqrh;
	
	axi_rst_config axi_rst_cfgh;
	env_config env_cfgh;
	
	function new(string name="axi_rst_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
		
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(axi_rst_config)::get(this,"","axi_rst_config",axi_rst_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET AXI_CONFIGURATION ?")
	
		
		if(axi_rst_cfgh.is_active==UVM_ACTIVE)
			begin
				drvh=axi_rst_driver::type_id::create("drvh",this);
				seqrh=axi_rst_sequencer::type_id::create("seqrh",this);
			end
		monh=axi_rst_monitor::type_id::create("monh",this);
	endfunction
	
	function void connect_phase(uvm_phase phase);

		if(axi_rst_cfgh.is_active==UVM_ACTIVE)
			drvh.seq_item_port.connect(seqrh.seq_item_export);
	endfunction
endclass