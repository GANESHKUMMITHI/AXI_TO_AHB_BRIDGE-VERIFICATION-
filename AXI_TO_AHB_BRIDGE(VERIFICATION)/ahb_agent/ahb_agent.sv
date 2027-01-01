class ahb_agent extends uvm_agent;
	`uvm_component_utils(ahb_agent)
	
	ahb_driver drvh;
	ahb_monitor monh;
	ahb_sequencer seqrh;
	
	ahb_config ahb_cfgh;
	env_config env_cfgh;
	
	function new(string name="ahb_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
		
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db#(ahb_config)::get(this,"","ahb_config",ahb_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET AHB_CONFIGURATION ?")
			
		if(ahb_cfgh.is_active==UVM_ACTIVE)
			begin
				drvh=ahb_driver::type_id::create("drvh",this);
				seqrh=ahb_sequencer::type_id::create("seqrh",this);
			end
		monh=ahb_monitor::type_id::create("monh",this);
	endfunction
	
	function void connect_phase(uvm_phase phase);

		if(ahb_cfgh.is_active==UVM_ACTIVE)
			drvh.seq_item_port.connect(seqrh.seq_item_export);
	endfunction
endclass
		