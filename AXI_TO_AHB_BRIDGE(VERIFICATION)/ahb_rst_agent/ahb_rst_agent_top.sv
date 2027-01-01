class ahb_rst_agent_top extends uvm_env;

	`uvm_component_utils(ahb_rst_agent_top);

	ahb_rst_agent ahb_rst_agnth[];	
	
	env_config env_cfgh;
	ahb_rst_config ahb_rst_cfgh[];
	
//	int no_of_duts=2;
	
	function new(string name="ahb_rst_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);	
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")


		ahb_rst_agnth=new[env_cfgh.no_of_duts];

		if(env_cfgh.has_ahb_agent)
			begin
				foreach(ahb_rst_agnth[i])
					begin
						uvm_config_db#(ahb_rst_config)::set(this,$sformatf("ahb_rst_agnth[%0d]*",i),"ahb_rst_config",env_cfgh.ahb_rst_cfgh[i]);

						ahb_rst_agnth[i]=ahb_rst_agent::type_id::create($sformatf("ahb_rst_agnth[%0d]",i),this);
					end
			end
	endfunction
endclass