class ahb_monitor extends uvm_monitor;

	`uvm_component_utils(ahb_monitor)

	ahb_config a_cfg;
	
	virtual ahb_if.AHB_MON_MP vif;

	uvm_analysis_port #(ahb_trans) mp;

	function new(string name="ahb_monitor",uvm_component parent);
	
		super.new(name,parent);
	
			mp=new("mp",this);  
	
	endfunction

	function void build_phase(uvm_phase phase);
	
		super.build_phase(phase);

		if(!uvm_config_db #(ahb_config)::get(this,"","ahb_config",a_cfg))
  		
			`uvm_fatal(get_type_name(),"cannot get config")

	endfunction

	function void connect_phase(uvm_phase phase);
  	
		super.connect_phase(phase);

			vif=a_cfg.vif2;
	endfunction

	task run_phase(uvm_phase phase);
  
		super.run_phase(phase);

		forever

			begin
            
				collect_data();
         		end
  	endtask


  	task collect_data();
    		
		ahb_trans req;
    	
		req=ahb_trans::type_id::create("req");

   		 begin
          		 while(!((vif.ahb_mon_cb.hready===1'b1) &&((vif.ahb_mon_cb.htrans===2'b10) || (vif.ahb_mon_cb.htrans===2'b11))))
       
				 @(vif.ahb_mon_cb);
            
				req.haddr = vif.ahb_mon_cb.haddr;
      
				req.htrans = vif.ahb_mon_cb.htrans;
      
				req.hburst = vif.ahb_mon_cb.hburst;
      
				req.hsize = vif.ahb_mon_cb.hsize;
      
				req.hwrite = vif.ahb_mon_cb.hwrite;
            
				if(vif.ahb_mon_cb.hwrite==1'b1)
       
					begin
         
						@(vif.ahb_mon_cb);
                    
							while(vif.ahb_mon_cb.hready!==1'b1) @(vif.ahb_mon_cb);   
          
								req.hwdata = vif.ahb_mon_cb.hwdata;
          
								req.hready = vif.ahb_mon_cb.hready;  
          
								req.hresp  = vif.ahb_mon_cb.hresp;   
          
						mp.write(req);
        
					end
       
				else
          
					begin
            
						@(vif.ahb_mon_cb);
           
						 while(vif.ahb_mon_cb.hready!==1'b1) @(vif.ahb_mon_cb);   
            
							req.hrdata = vif.ahb_mon_cb.hrdata;
            
							req.hready = vif.ahb_mon_cb.hready;  
            
							req.hresp  = vif.ahb_mon_cb.hresp;             
	
						mp.write(req);
            
					end
          
			end
         
		 `uvm_info(get_full_name(),$sformatf("Printing Transaction from ahb_slave_monitor \n %0s",req.sprint()),UVM_LOW);


         endtask

endclass

