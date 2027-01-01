class axi_rst_monitor extends uvm_monitor;
	`uvm_component_utils(axi_rst_monitor)
	
	virtual axi_rst_if.AXI_RST_MON_MP vif;
uvm_analysis_port #(axi_rst_trans) axi_rst_mp;
	
	axi_rst_config axi_rst_cfgh;

	function new(string name="axi_rst_monitor",uvm_component parent);
		super.new(name,parent);
	axi_rst_mp=new("axi_rst_mp",this);

	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		if(!uvm_config_db#(axi_rst_config)::get(this,"","axi_rst_config",axi_rst_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET AXI_CONFIGURATION ?")
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
			vif=axi_rst_cfgh.vif4;
	endfunction
task run_phase(uvm_phase phase);
  axi_rst_trans xtn;

  super.run_phase(phase);

  forever begin
    @(vif.axi_rst_mon_cb);

    xtn = axi_rst_trans::type_id::create("xtn", this);
    xtn.aresetn = vif.axi_rst_mon_cb.aresetn;
    axi_rst_mp.write(xtn);
  end
endtask

endclass

