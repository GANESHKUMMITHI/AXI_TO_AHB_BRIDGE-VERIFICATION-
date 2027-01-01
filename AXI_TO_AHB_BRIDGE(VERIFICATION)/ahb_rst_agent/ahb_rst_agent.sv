class ahb_rst_agent extends uvm_agent;
	`uvm_component_utils(ahb_rst_agent)
	
	ahb_rst_driver drvh;
	ahb_rst_monitor monh;
	ahb_rst_sequencer seqrh;
	
	ahb_rst_config ahb_rst_cfgh;
	env_config env_cfgh;
	
	function new(string name="ahb_rst_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
		
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
//	if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfgh))
		//	`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")

		if(!uvm_config_db#(ahb_rst_config)::get(this,"","ahb_rst_config",ahb_rst_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET AHB_CONFIGURATION ?")
			
		//	ahb_cfgh=env_cfgh.ahb_cfgh;
		
		if(ahb_rst_cfgh.is_active==UVM_ACTIVE)
			begin
				drvh=ahb_rst_driver::type_id::create("drvh",this);
				seqrh=ahb_rst_sequencer::type_id::create("seqrh",this);
			end
		monh=ahb_rst_monitor::type_id::create("monh",this);
	endfunction
	
	function void connect_phase(uvm_phase phase);
		//	ahb_cfgh=env_cfgh.ahb_cfgh;

		if(ahb_rst_cfgh.is_active==UVM_ACTIVE)
			drvh.seq_item_port.connect(seqrh.seq_item_export);
	endfunction
endclass