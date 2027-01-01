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
	
/*	task run_phase(uvm_phase phase);
		super.run_phase(phase);
	 begin
axi_rst_trans xtn;
xtn=axi_rst_trans::type_id::create("xtn");
            @(vif.axi_rst_mon_cb);

            $display("TIME=%0t AXI ARESETN=%b",
                     $time,
                     vif.axi_rst_mon_cb.aresetn);

            if(vif.axi_rst_mon_cb.aresetn == 1'b0)begin
			xtn.aresetn = vif.axi_rst_mon_cb.aresetn ;

               		 `uvm_info("AXI_RST_MON", "RESET ASSERTED", UVM_LOW)
		end
            else if(vif.axi_rst_mon_cb.aresetn == 1'b1)begin
			xtn.aresetn = vif.axi_rst_mon_cb.aresetn ;

                `uvm_info("AXI_RST_MON", "RESET RELEASED", UVM_LOW)
		end
            else
                `uvm_error("AXI_RST_MON",
                           "RESET SIGNAL IS X OR Z")
//	axi_rst_mp.write(xtn);

        end
	axi_rst_mp.write(xtn);
	endtask*/
task run_phase(uvm_phase phase);
  axi_rst_trans xtn;

  super.run_phase(phase);

  forever begin
    @(vif.axi_rst_mon_cb);

    xtn = axi_rst_trans::type_id::create("xtn", this);
    xtn.aresetn = vif.axi_rst_mon_cb.aresetn;

   /* case (vif.axi_rst_mon_cb.aresetn)
      1'b0: `uvm_info("AXI_RST_MON", "RESET ASSERTED", UVM_LOW)
      1'b1: `uvm_info("AXI_RST_MON", "RESET RELEASED", UVM_LOW)
      default: `uvm_error("AXI_RST_MON", "HRESETn IS X OR Z")
    endcase*/

    axi_rst_mp.write(xtn);
  end
endtask

endclass

