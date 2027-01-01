class ahb_driver extends uvm_driver #(ahb_trans);

	`uvm_component_utils(ahb_driver)

	ahb_config a_cfg;

	virtual ahb_if.AHB_DRV_MP vif;

	function new(string name="ahb_driver", uvm_component parent);
		
		super.new(name,parent);
	
	endfunction

	function void build_phase(uvm_phase phase);
		
		super.build_phase(phase);

		if(!uvm_config_db #(ahb_config)::get(this,"","ahb_config",a_cfg))
		
		  `uvm_fatal(get_type_name(),"Cannot get config")

	endfunction

	function void connect_phase(uvm_phase phase);
  
		super.connect_phase(phase);
	
		vif=a_cfg.vif2;
 
	endfunction

	task run_phase(uvm_phase phase);
  	
		forever begin
    		
			seq_item_port.get_next_item(req);
    		
				send_to_dut(req);
    			
			seq_item_port.item_done();
  		end
	
	endtask

	task send_to_dut(ahb_trans req);

  		time start_t = $time;          
  		
			vif.ahb_drv_cb.hmaster<=4'b0;

  			vif.ahb_drv_cb.hgrant<=1'b1;  
			
			vif.ahb_drv_cb.hrdata <= 64'b0;

 		 if(req.resp==0) //okay
    			begin
      			
				if(vif.ahb_drv_cb.hwrite==1'b1)
      					begin
     					
						 vif.ahb_drv_cb.hready<=1'b1;
     				
						 vif.ahb_drv_cb.hresp<=2'b0;
      		
						@(vif.ahb_drv_cb);
     
						 vif.ahb_drv_cb.hready<=1'b1;
     			
						 vif.ahb_drv_cb.hresp<=2'b0;
   					 end

  				else if(vif.ahb_drv_cb.hwrite==1'b0)
   		
					 begin
     
						 vif.ahb_drv_cb.hready<=1'b1;
      
					   	 vif.ahb_drv_cb.hresp<=2'b0;
      			
						 vif.ahb_drv_cb.hrdata<=req.hrdata;
     		
						 @(vif.ahb_drv_cb);
    
					  end
  
			end
  
			else if(req.resp==1) //okay with wait state
    
				begin
    
					if(vif.ahb_drv_cb.hwrite==1'b1)
        				
						begin
         
							 vif.ahb_drv_cb.hready<=1'b0;

  							 vif.ahb_drv_cb.hresp<=2'b0;

						         repeat(req.delay_cycles)
           
							 @(vif.ahb_drv_cb);
            
							 @(vif.ahb_drv_cb);

            						 vif.ahb_drv_cb.hready<=1'b1;

						         vif.ahb_drv_cb.hresp<=2'b0;

           						 @(vif.ahb_drv_cb);
            
							 vif.ahb_drv_cb.hready<=1'b1;

						       	 vif.ahb_drv_cb.hresp<=2'b0;

           						 @(vif.ahb_drv_cb);
                      					
							 vif.ahb_drv_cb.hready<=1'b1;    
	
						         vif.ahb_drv_cb.hresp<=2'b0;
	
         					 end
	
        				else if(vif.ahb_drv_cb.hwrite==1'b0)
         		
						 begin
            
							vif.ahb_drv_cb.hready<=1'b0;
            
							repeat(req.delay_cycles)
              
							@(vif.ahb_drv_cb);
              
							vif.ahb_drv_cb.hready<=1'b0;
              
							vif.ahb_drv_cb.hresp<=2'b0;
             
							vif.ahb_drv_cb.hrdata<=req.hrdata;
              
							@(vif.ahb_drv_cb);
              
							vif.ahb_drv_cb.hready<=1'b1;
              
							vif.ahb_drv_cb.hresp<=2'b0;
              
							vif.ahb_drv_cb.hrdata<=req.hrdata;
              
							@(vif.ahb_drv_cb);
                           
							vif.ahb_drv_cb.hready<=1'b1;     
            
						end
          
			end
          
			else if(req.resp==2)  //error
           
				begin
              
					if(vif.ahb_drv_cb.hwrite==1'b1)
                
						begin
                  
							@(vif.ahb_drv_cb);
                  
								if(vif.ahb_drv_cb.htrans==2'b10) //non seq
                    
									begin
                      
										vif.ahb_drv_cb.hready<=1'b0;
                      
										vif.ahb_drv_cb.hresp<=2'b1;

                     								 @(vif.ahb_drv_cb);
                      
										vif.ahb_drv_cb.hready<=1'b1;
                      
										vif.ahb_drv_cb.hresp<=2'b1;
                      
										@(vif.ahb_drv_cb);
                      
										vif.ahb_drv_cb.hready<=1'b1;     
                      
										vif.ahb_drv_cb.hresp<=2'b0;     
                   
									end
                  
						end
                
				end

  		if($time == start_t)          
   			 @(vif.ahb_drv_cb);          

	endtask


endclass
