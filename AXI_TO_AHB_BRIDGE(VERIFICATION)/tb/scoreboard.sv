class scoreboard extends uvm_scoreboard;
	
	`uvm_component_utils(scoreboard)

	uvm_tlm_analysis_fifo#(axi_rst_trans)fifo_axi_rst_h[];
	uvm_tlm_analysis_fifo#(ahb_rst_trans)fifo_ahb_rst_h[];

	uvm_tlm_analysis_fifo#(axi_trans) fifo_axi_h[];
	uvm_tlm_analysis_fifo#(ahb_trans)fifo_ahb_h[];

	uvm_tlm_analysis_fifo#(axi_trans)fifo_axi_wdata_h[];
	uvm_tlm_analysis_fifo#(axi_trans)fifo_axi_rdata_h[];

	axi_trans wdata[$],rdata[$];

	axi_rst_trans axi_rst_xtn;
	axi_rst_trans axi_rst_cov_data;

	ahb_rst_trans ahb_rst_xtn;
	ahb_rst_trans ahb_rst_cov_data;

	axi_trans axi_xtn,axi_wdata,axi_rdata;
	axi_trans axi_cov_data;

	ahb_trans ahb_cov_data;
	ahb_trans ahb_xtn;

	env_config e_cfg;

//====================================COVERGROUP FOR AXI_RESET==============================================================//
	covergroup axi_rst_cg;
		option.per_instance=1;
		CP_A_RESETN : coverpoint axi_rst_cov_data.aresetn{bins RST[] = {0,1};}
	endgroup

//====================================COVERGROUP FOR AHB_RESET==============================================================//
	covergroup ahb_rst_cg;
		option.per_instance = 1;
		CP_H_REASETN : coverpoint ahb_rst_cov_data.hresetn{bins RST[] = {0,1};}
	endgroup

//========================================COVERGROUP FOR AXI================================================================//
	covergroup axi_cg;
		option.per_instance = 1;

	//----------------COVERPOINTS FOR AW-CHANNEL ------------------------------------//
		CP_AW_ID : coverpoint axi_cov_data.awid{bins low = {[0:$]};}
		CP_AW_ADDR : coverpoint axi_cov_data.awaddr{bins first_slave = {[32'h0000_0000:32'hffff_ffff]};}
		CP_AWLEN : coverpoint axi_cov_data.awlen{bins AWLEN = {[1:15]};}
		CP_AWSIZE : coverpoint axi_cov_data.awsize{bins first_size = {[0:3]};}
		CP_AWBURST : coverpoint axi_cov_data.awburst {bins AWBURST[] = {[0:2]};}
	
	//----------------COVERPOINTS FOR W-CHANNEL -----------------------------------//
		CP_W_ID : coverpoint axi_cov_data.wid{bins low = {[0:$]};}
		CP_W_LAST : coverpoint axi_cov_data.wlast{bins W_LAST[] = {0,1};}
	
	//----------------COVERPOINTS FOR B-CHANNEL -----------------------------------//
	
		CP_B_ID : coverpoint axi_cov_data.bid{bins low = {[0:$]};}
		CP_BRESP : coverpoint axi_cov_data.bresp{bins B_RESP[] = {0,1};}

	//----------------COVERPOINTS FOR AR-CHANNEL -----------------------------------//

		CP_AR_ID : coverpoint axi_cov_data.arid {bins low = {[0:$]};}
		CP_AR_ADDR : coverpoint axi_cov_data.araddr {bins slave_addr = {[32'h0000_0000:32'hffff_ffff]};}
		CP_ARLEN : coverpoint axi_cov_data.arlen{bins ARLEN = {[1:15]};}
		CP_ARSIZE : coverpoint axi_cov_data.arsize{bins ARSIZE[] = {0,1,2,3};}
		CP_ARBURST : coverpoint axi_cov_data.arburst {bins ARBURST[] = {[0:2]};}

	//----------------COVERPOINTS FOR R-CHANNEL -----------------------------------//
	
		CP_R_ID : coverpoint axi_cov_data.rid{bins low = {[0:$]};}
		CP_R_LAST : coverpoint axi_cov_data.rlast{bins R_LAST[] = {0,1};}

	endgroup

//======================================COVERGROUP FOR WDATA_IN_AXI========================================================//
	covergroup axi_wdata_dyn_cg with function sample(int i);
		CP_W_DATA : coverpoint axi_cov_data.wdata[i]{bins wdata = {[64'h0000_0000_0000_0000:64'hffff_ffff_ffff_ffff]};}

		CP_W_STRB  :coverpoint axi_cov_data.wstrb[i]{bins W_STRB[] = {1,2,4,8,16,32,64,128}; bins WSTRB1[]={3,12,48,192,15,240,255};}
	endgroup

//========================================COVERGROUP FOR RDATA_IN_AXI======================================================//
	covergroup axi_rdata_dyn_cg with function sample(int i);
		CP_R_DATA : coverpoint axi_cov_data.rdata[i]{bins rdata = {[64'h0000_0000_0000_0000:64'hffff_ffff_ffff_ffff]};}

		CP_RRESP  :coverpoint axi_cov_data.rresp[i]{bins RRESP[] = {0};}
	endgroup

//=========================================COVERGROUP FOR AHB=============================================================//
	covergroup ahb_cg;
		option.per_instance = 1;
		CP_HADDR : coverpoint ahb_cov_data.haddr {bins first_slave = {[32'h0000_0000:32'hffff_ffff]};}

		CP_HWRITE : coverpoint ahb_cov_data.hwrite{bins HWRITE[] = {0,1};}
		CP_HSIZE : coverpoint ahb_cov_data.hsize{bins HSIZE[] = {[0:3]};}
		CP_HREADY : coverpoint ahb_cov_data.hready { bins HREADY[] = {1};}
		CP_HRESP : coverpoint ahb_cov_data.hresp{bins HRESP[] = {[0:1]};}
		CP_HWDATA : coverpoint ahb_cov_data.hwdata{bins ahb_wdata = {[64'h0000_0000_0000_0000:64'hffff_ffff_ffff_ffff]};}
		CP_HRDATA : coverpoint ahb_cov_data.hrdata{bins ahb_rdata = {[64'h0000_0000_0000_0000:64'hffff_ffff_ffff_ffff]};}
	endgroup
		
	function new(string name = "scoreboard",uvm_component parent);
		super.new(name,parent);
		axi_cg = new();
		axi_rst_cg = new();
		ahb_cg = new();
		ahb_rst_cg = new();
		axi_wdata_dyn_cg = new();
		axi_rdata_dyn_cg = new();
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
			`uvm_fatal(get_type_name(),"configuration is not set")
		
		fifo_axi_rst_h = new[e_cfg.no_of_axi_rst_agents];
		fifo_ahb_rst_h = new[e_cfg.no_of_ahb_rst_agents];
		fifo_axi_h = new[e_cfg.no_of_axi_agents];
		fifo_ahb_h = new[e_cfg.no_of_ahb_agents];
		fifo_axi_wdata_h = new[e_cfg.no_of_axi_agents];
		fifo_axi_rdata_h = new[e_cfg.no_of_axi_agents];

		foreach(fifo_axi_rst_h[i])
			fifo_axi_rst_h[i] = new($sformatf("fifo_axi_rst_h[%0d]",i),this);

		foreach(fifo_ahb_rst_h[i])
			fifo_ahb_rst_h[i] = new($sformatf("fifo_ahb_rst_h[%0d]",i),this);

		foreach(fifo_axi_h[i])
			fifo_axi_h[i] = new($sformatf("fifo_axi_h[%0d]",i),this);
		
		foreach(fifo_ahb_h[i])
			fifo_ahb_h[i] = new($sformatf("fifo_ahb_h[%0d]",i),this);

		foreach(fifo_axi_wdata_h[i])
			fifo_axi_wdata_h[i] = new($sformatf("fifo_axi_wdata_h[%0d]",i),this);

		foreach(fifo_axi_rdata_h[i])
			fifo_axi_rdata_h[i] = new($sformatf("fifo_axi_rdata_h[%0d]",i),this);

	endfunction

	task run_phase(uvm_phase phase);
		fork
			begin
				forever
					begin
						fifo_axi_rst_h[0].get(axi_rst_xtn);
						axi_rst_check(axi_rst_xtn);
						axi_rst_cov_data = new axi_rst_xtn;
						axi_rst_cg.sample();
					//	axi_rst_xtn.print();
					end
			end
			begin
				forever
					begin
						fifo_ahb_rst_h[0].get(ahb_rst_xtn);
						ahb_rst_check(ahb_rst_xtn);
						ahb_rst_cov_data = new ahb_rst_xtn;
						ahb_rst_cg.sample();
						//ahb_rst_xtn.print();
					end
			end
			begin
				forever
					begin
						fifo_axi_h[0].get(axi_xtn);
						axi_cov_data = new axi_xtn;
						axi_cg.sample();
						foreach(axi_cov_data.wdata[i])
							axi_wdata_dyn_cg.sample(i);
						foreach(axi_cov_data.rdata[i])
							axi_rdata_dyn_cg.sample(i);
						axi_xtn.print();
					end
			end
			begin
				forever
					begin
						fifo_ahb_h[0].get(ahb_xtn);
						ahb_cov_data = new ahb_xtn;
						data_compare(ahb_xtn);
						ahb_cg.sample();
						ahb_xtn.print();
					end
			end
			begin
				forever
					begin
						fifo_axi_wdata_h[0].get(axi_wdata);
						wdata.push_back(axi_wdata);
					end
			end
			begin
				forever
					begin
						fifo_axi_rdata_h[0].get(axi_rdata);
						rdata.push_back(axi_rdata);
					end
			end
		join
	endtask

	task axi_rst_check(axi_rst_trans axi_rst_xtn);
		if(axi_rst_xtn.aresetn == 1'b0)
		
					`uvm_info(get_type_name(),"AXI_RESET OPERATION SUCCESSFUL",UVM_LOW)
	endtask

	task ahb_rst_check(ahb_rst_trans ahb_rst_xtn);
		if(ahb_rst_xtn.hresetn == 1'b0)
					`uvm_info(get_type_name(),"AHB_RESET OPERATION SUCCESSUFUL",UVM_LOW)
			
	endtask

	task data_compare(ahb_trans ahb_xtn);
		axi_trans axi_xtn;

		if(ahb_xtn.hwrite == 1)
			begin
				wait(wdata.size!=0);
				axi_xtn = wdata.pop_front();
				if(axi_xtn.temp_wdata == ahb_xtn.hwdata)
					begin
					`uvm_info(get_type_name(),"WDATA AND HWDATA MATCHED SUCCESSFULLY",UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("AXI TEM_WDATA: %0d, AHB_HWDATA: %0d",axi_xtn.temp_wdata,ahb_xtn.hwdata),UVM_LOW)
					end
				else
					begin
						`uvm_error(get_type_name(),"WDATA AND HWDATA IS MIS-MATCHED")
					end
			end
		else
			begin
			//	$display("HRDATA");
				wait(rdata.size!=0);
				axi_xtn = rdata.pop_front();
				if(axi_xtn.temp_rdata == ahb_xtn.hrdata)
					begin
						`uvm_info(get_type_name(),"RDATA AND HRDATA MATCHED SUCCESSFULLY",UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("AXI_TEM_RDATA: %0d, AHB_HRADATA: %0d",axi_xtn.temp_rdata,ahb_xtn.hrdata),UVM_LOW)
					end
				else
					begin
						`uvm_error(get_type_name(),"RDATA AND HRDATA IS MISMATCHED")
					end
			end
	endtask
	

endclass
