class axi_rst_agent_top extends uvm_env;

	`uvm_component_utils(axi_rst_agent_top);

	axi_rst_agent axi_rst_agnth[];	
	
	env_config env_cfgh;
	axi_rst_config axi_rst_cfgh[];
	
//	int no_of_duts=2;
	
	function new(string name="axi_rst_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);	
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")

		axi_rst_agnth=new[env_cfgh.no_of_duts];

		if(env_cfgh.has_axi_agent)
			begin
				foreach(axi_rst_agnth[i])
					begin
						uvm_config_db#(axi_rst_config)::set(this,$sformatf("axi_rst_agnth[%0d]*",i),"axi_rst_config",env_cfgh.axi_rst_cfgh[i]);

						axi_rst_agnth[i]=axi_rst_agent::type_id::create($sformatf("axi_rst_agnth[%0d]",i),this);
					end
			end
	endfunction
endclass