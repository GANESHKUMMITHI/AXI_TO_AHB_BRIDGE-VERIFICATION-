
class ahb_rst_monitor extends uvm_monitor;
	`uvm_component_utils(ahb_rst_monitor)
	
	virtual ahb_rst_if.AHB_RST_MON_MP vif;
uvm_analysis_port #(ahb_rst_trans) ahb_rst_mp;

	ahb_rst_config ahb_rst_cfgh;

	function new(string name="ahb_rst_monitor",uvm_component parent);
		super.new(name,parent);
	ahb_rst_mp=new("ahb_rst_mp",this);

	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		if(!uvm_config_db#(ahb_rst_config)::get(this,"","ahb_rst_config",ahb_rst_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET AHB_CONFIGURATION ?")
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
			vif=ahb_rst_cfgh.vif3;
	endfunction
task run_phase(uvm_phase phase);
  ahb_rst_trans xtn;

  super.run_phase(phase);

  forever begin
    @(vif.ahb_rst_mon_cb);

    xtn = ahb_rst_trans::type_id::create("xtn", this);
    xtn.hresetn = vif.ahb_rst_mon_cb.hresetn;
    ahb_rst_mp.write(xtn);
  end
endtask
endclass

