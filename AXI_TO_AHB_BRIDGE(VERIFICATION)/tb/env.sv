class env extends uvm_env;
	`uvm_component_utils(env)
	
	axi_agent_top axi_toph;
	ahb_agent_top ahb_toph;
	axi_rst_agent_top axi_rst_toph;
	ahb_rst_agent_top ahb_rst_toph;
	virtual_sequencer v_seqrh;
	scoreboard sbh;
	
	env_config env_cfgh;
	
//	int no_of_duts=1;

	function new(string name="env",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase( uvm_phase phase);	
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")

	//	env_cfgh.no_of_duts=no_of_duts;
		
		if(env_cfgh.has_axi_agent)
			begin				
				axi_toph=axi_agent_top::type_id::create("axi_toph",this);
			end
		
		if(env_cfgh.has_ahb_agent)
			begin
				ahb_toph=ahb_agent_top::type_id::create("ahb_toph",this);
			end
		if(env_cfgh.has_ahb_rst_agent)
			begin						
				ahb_rst_toph=ahb_rst_agent_top::type_id::create("ahb_rst_toph",this);
			end
		if(env_cfgh.has_axi_rst_agent)
			begin
				axi_rst_toph=axi_rst_agent_top::type_id::create("axi_rst_toph",this);
			end
		if(env_cfgh.has_scoreboard)
			begin
			sbh=scoreboard::type_id::create("sbh",this);
			end

	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		foreach(axi_toph.axi_agnth[i])
    			begin
    				  axi_toph.axi_agnth[i].monh.axi_mp.connect(sbh.fifo_axi_h[i].analysis_export);

      				axi_toph.axi_agnth[i].monh.axi_wd_mp.connect(sbh.fifo_axi_wdata_h[i].analysis_export);

    				  axi_toph.axi_agnth[i].monh.axi_rd_mp.connect(sbh.fifo_axi_rdata_h[i].analysis_export);
    			end
	  foreach(ahb_toph.ahb_agnth[i])
    			ahb_toph.ahb_agnth[i].monh.mp.connect(sbh.fifo_ahb_h[i].analysis_export);

	  foreach(axi_rst_toph.axi_rst_agnth[i])
  			  axi_rst_toph.axi_rst_agnth[i].monh.axi_rst_mp.connect(sbh.fifo_axi_rst_h[i].analysis_export);

	  foreach(ahb_rst_toph.ahb_rst_agnth[i])
  			  ahb_rst_toph.ahb_rst_agnth[i].monh.ahb_rst_mp.connect(sbh.fifo_ahb_rst_h[i].analysis_export);
	endfunction


endclass
					
