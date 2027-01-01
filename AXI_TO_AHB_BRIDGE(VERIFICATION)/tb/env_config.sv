class env_config extends uvm_object;

	`uvm_object_utils(env_config)
	
	axi_config axi_cfgh[];
	ahb_config ahb_cfgh[];
	axi_rst_config axi_rst_cfgh[];
	ahb_rst_config ahb_rst_cfgh[];

	
	int has_scoreboard=1;
	int has_axi_agent=1;
	int has_ahb_agent=1;
	int has_axi_rst_agent=1;
	int has_ahb_rst_agent=1;
	int has_virtual_sequence=1;
	int has_virtual_sequencer=1;
	int no_of_duts;
	int no_of_axi_rst_agents=1;
	int no_of_ahb_rst_agents=1;
	int no_of_axi_agents=1;
	int no_of_ahb_agents=1;

	
	int ahb_lenth=1;

	
	function new(string name="env_config");
		super.new(name);
	endfunction

endclass