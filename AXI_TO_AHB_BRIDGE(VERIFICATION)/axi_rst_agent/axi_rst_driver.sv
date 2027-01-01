class axi_rst_driver extends uvm_driver#(axi_rst_trans);
	`uvm_component_utils(axi_rst_driver)
	
	axi_rst_config axi_rst_cfgh;
	
	virtual axi_rst_if.AXI_RST_DRV_MP vif;

	function new(string name="axi_rst_driver",uvm_component parent);
		super.new(name,parent);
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
			
		forever
			begin
				seq_item_port.get_next_item(req);
					send_to_dut(req);
				seq_item_port.item_done();
			end
	endtask
	
	task send_to_dut(axi_rst_trans xtn);
	

    @(vif.axi_rst_drv_cb);
    vif.axi_rst_drv_cb.aresetn <= 1'b0;

    repeat(5)
        @(vif.axi_rst_drv_cb);

    vif.axi_rst_drv_cb.aresetn <= 1'b1;
		`uvm_info(get_full_name(),$sformatf("from AXI_RESET_DRIVER \n %s",xtn.sprint()),UVM_LOW);


	endtask
				
endclass


