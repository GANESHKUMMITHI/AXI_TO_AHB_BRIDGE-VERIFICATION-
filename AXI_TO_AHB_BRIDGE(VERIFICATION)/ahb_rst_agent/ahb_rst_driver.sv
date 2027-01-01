class ahb_rst_driver extends uvm_driver#(ahb_rst_trans);
	`uvm_component_utils(ahb_rst_driver)
		
	ahb_rst_config ahb_rst_cfgh;
	
	virtual ahb_rst_if.AHB_RST_DRV_MP vif;

	function new(string name="ahb_rst_driver",uvm_component parent);
		super.new(name,parent);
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
    forever begin
        $display("AHB RESET DRIVER: WAITING FOR SEQUENCE");

        seq_item_port.get_next_item(req);

        $display("AHB RESET DRIVER: GOT SEQUENCE ITEM");

        send_to_dut(req);

        seq_item_port.item_done();
    end
endtask
/*	task send_to_dut(ahb_rst_trans xtn);
		
		@(vif.ahb_rst_drv_cb);
	//	`uvm_info(get_full_name(),$sformatf("from AXI_RESET_DRIVER \n %s",xtn.sprint()),UVM_LOW);

			vif.ahb_rst_drv_cb.hresetn <= xtn.hresetn ;

		@(vif.ahb_rst_drv_cb);
			vif.ahb_rst_drv_cb.hresetn <= 1'b1; ;
				
`uvm_info(get_full_name(),$sformatf("from AXI_RESET_DRIVER \n %s",xtn.sprint()),UVM_LOW);

	endtask*/
task send_to_dut(ahb_rst_trans xtn);

    $display("AHB RESET DRIVER: ENTERED at %0t", $time);

    @(vif.ahb_rst_drv_cb);
    vif.ahb_rst_drv_cb.hresetn <= 1'b0;

    $display("AHB RESET ASSERTED at %0t", $time);

    repeat(5) @(vif.ahb_rst_drv_cb);

    vif.ahb_rst_drv_cb.hresetn <= 1'b1;

    $display("AHB RESET RELEASED at %0t", $time);

endtask

endclass
