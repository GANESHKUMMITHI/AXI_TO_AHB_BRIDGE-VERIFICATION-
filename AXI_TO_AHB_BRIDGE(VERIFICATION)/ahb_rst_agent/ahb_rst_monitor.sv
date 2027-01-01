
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
	
/*	task run_phase(uvm_phase phase);
		super.run_phase(phase)
begin
	ahb_rst_trans xtn;
	xtn=ahb_rst_trans::type_id::create("xtn");
        @(vif.ahb_rst_mon_cb);

        $display("AHB RESET MON: TIME=%0t HRESETn=%b",
                 $time, vif.ahb_rst_mon_cb.hresetn);

        if(vif.ahb_rst_mon_cb.hresetn == 1'b0)begin
		xtn.hresetn = vif.ahb_rst_mon_cb.hresetn ;
            `uvm_info("AHB_RST_MON", "RESET ASSERTED", UVM_LOW)
	end
        else if(vif.ahb_rst_mon_cb.hresetn == 1'b1)begin
	xtn.hresetn = vif.ahb_rst_mon_cb.hresetn ;
            `uvm_info("AHB_RST_MON", "RESET RELEASED", UVM_LOW)
	end
        else
            `uvm_error("AHB_RST_MON", "HRESETn IS X OR Z")
    end
ahb_rst_mp.write(xtn);
	endtask*/

task run_phase(uvm_phase phase);
  ahb_rst_trans xtn;

  super.run_phase(phase);

  forever begin
    @(vif.ahb_rst_mon_cb);

    xtn = ahb_rst_trans::type_id::create("xtn", this);
    xtn.hresetn = vif.ahb_rst_mon_cb.hresetn;

    /*case (vif.ahb_rst_mon_cb.hresetn)
      1'b0: `uvm_info("AHB_RST_MON", "RESET ASSERTED", UVM_LOW)
      1'b1: `uvm_info("AHB_RST_MON", "RESET RELEASED", UVM_LOW)
      default: `uvm_error("AHB_RST_MON", "HRESETn IS X OR Z")
    endcase*/

    ahb_rst_mp.write(xtn);
  end
endtask
	
/*	task collect_data();
		
		ahb_rst_trans xtn;
		xtn=ahb_rst_trans::type_id::create("xtn");
		
		@(vif.ahb_rst_mon_cb);
			
		wait(vif.ahb_rst_mon_cb.hresetn)
					
		xtn.hresetn = vif.ahb_rst_mon_cb.hresetn;
//	repeat(2)
		@(vif.ahb_rst_mon_cb);
	`uvm_info(get_full_name(),$sformatf("from AHB_RESET_MONITOR \n %s",xtn.sprint()),UVM_LOW);

	endtask	*/	
		


endclass

