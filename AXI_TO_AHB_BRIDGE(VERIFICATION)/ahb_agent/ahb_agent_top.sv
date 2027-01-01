class ahb_agent_top extends uvm_env;

	`uvm_component_utils(ahb_agent_top);

	ahb_agent ahb_agnth[];	
	
	env_config env_cfgh;
	ahb_config ahb_cfgh[];
		
	function new(string name="ahb_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);	
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")

		ahb_agnth=new[env_cfgh.no_of_duts];

		if(env_cfgh.has_ahb_agent)
			begin
				foreach(ahb_agnth[i])
					begin
						uvm_config_db#(ahb_config)::set(this,$sformatf("ahb_agnth[%0d]*",i),"ahb_config",env_cfgh.ahb_cfgh[i]);

						ahb_agnth[i]=ahb_agent::type_id::create($sformatf("ahb_agnth[%0d]",i),this);
					end
			end
	endfunction
endclass
