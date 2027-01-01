class axi_driver extends uvm_driver #(axi_trans);

	`uvm_component_utils(axi_driver)

	axi_trans xtn;
	axi_trans q1[$],q2[$],q3[$],q4[$],q5[$];
	
	// Semaphores for controlling the channels
	semaphore sem1=new(); //wr_addr_data_dependent_channel
	semaphore sem2=new(); //wr_data_response channel
	semaphore sem3=new(1); //wr addr channel
	semaphore sem4=new(1); //wr data channel
	semaphore sem5=new(1); //wr response channel

	semaphore sem6=new(); //rd addr data dependent channel
	semaphore sem7=new(1); //rd addr channel
	semaphore sem8=new(1); //rd data

	axi_config a_cfg;

	virtual axi_if.AXI_DRV_MP vif;

	function new(string name="axi_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db #(axi_config)::get(this,"","axi_config",a_cfg))
 			 `uvm_fatal(get_type_name(),"Cannot get axi config")
	endfunction

	function void connect_phase(uvm_phase phase);
 		 super.connect_phase(phase);
  		 vif=a_cfg.vif1;
	endfunction

	task run_phase(uvm_phase phase);
		super.run_phase(phase);
  		vif.axi_drv_cb.awvalid <= 1'b0;   
 		vif.axi_drv_cb.wvalid  <= 1'b0;   
 		vif.axi_drv_cb.arvalid <= 1'b0;   
 		vif.axi_drv_cb.bready  <= 1'b1;   
  		vif.axi_drv_cb.rready  <= 1'b1;   
  
		forever begin
 			 seq_item_port.get_next_item(req);
  				send_to_dut(req);
  			 seq_item_port.item_done();
  		end
	endtask

	task send_to_dut(axi_trans req);
  		`uvm_info(get_full_name(),$sformatf("From axi_driver \n %s",req.sprint),UVM_LOW);
		
		  q1.push_back(req);
  		  q2.push_back(req);
 		  q3.push_back(req);
  		  q4.push_back(req);
		  q5.push_back(req);

		  fork
  			  begin
      				axi_trans t;
      				sem3.get(1);
      				t = q1.pop_front();
      				if(t.awvalid) write_address_channel(t);     
    				sem1.put(1);
     				sem3.put(1);
   			   end

   			  begin
    				 axi_trans t;
    				 sem4.get(1);
    				 sem1.get(1);
     				 t = q2.pop_front();
     				 if(t.awvalid) write_data_channel(t);        
     				 sem2.put(1);
     				 sem4.put(1);
    			   end

   			   begin
      				axi_trans t;
    				sem5.get(1);
      				sem2.get(1);
      				t = q3.pop_front();
      				if(t.awvalid) write_response_channel(t);    
      				sem5.put(1);
    				end

    			   begin
      				axi_trans t;
      				sem7.get(1);
     				t = q4.pop_front();
      				if(t.arvalid) read_address_channel(t);      
      				sem6.put(1);
      				sem7.put(1);
   			    end

   			   begin
      				axi_trans t;
      				sem8.get(1);
     				sem6.get(1);
     				t = q5.pop_front();
      				if(t.arvalid) read_data_channel(t);         
      				sem8.put(1);
    				end
  		join_any
	endtask

	task write_address_channel(axi_trans req);
  		@(vif.axi_drv_cb);
  		begin
       			 vif.axi_drv_cb.awvalid<=1'b1;           
   			 vif.axi_drv_cb.awid<=req.awid;
   			 vif.axi_drv_cb.awaddr<=req.awaddr;
   			 vif.axi_drv_cb.awlen<=req.awlen;
   			 vif.axi_drv_cb.awsize<=req.awsize;
   			 vif.axi_drv_cb.awburst<=req.awburst;

   			 @(vif.axi_drv_cb);
   			 wait(vif.axi_drv_cb.awready)
    			vif.axi_drv_cb.awvalid<=1'b0;
    			repeat(req.delay_cycles)
      			@(vif.axi_drv_cb);
  		end
	endtask

	task write_data_channel(axi_trans req);
  		begin
   			 foreach(req.wdata[i])
     				 begin
               				vif.axi_drv_cb.wvalid<=1'b1;          
       					vif.axi_drv_cb.wid<=req.wid;
        				vif.axi_drv_cb.wdata<=req.wdata[i];
        				vif.axi_drv_cb.wstrb<=req.wstrb[i];
        				
					if(i==(req.awlen))
         					 vif.axi_drv_cb.wlast<=1'b1;
        				else
         					 vif.axi_drv_cb.wlast<=1'b0;
        				@(vif.axi_drv_cb);

       					 wait(vif.axi_drv_cb.wready)
       						 vif.axi_drv_cb.wvalid<=1'b0;
       						 vif.axi_drv_cb.wlast<=1'b0;
       					 @(vif.axi_drv_cb);
        				repeat(req.delay_cycles)
          				@(vif.axi_drv_cb);
      				  end
 		 end
	endtask

	task write_response_channel(axi_trans req);
 		 vif.axi_drv_cb.bready<=1'b1;
 		 @(vif.axi_drv_cb);

 		 wait(vif.axi_drv_cb.bvalid)
  		repeat(req.delay_cycles)
   		 @(vif.axi_drv_cb);
	endtask

	task read_address_channel(axi_trans req);
 		 begin
   			 @(vif.axi_drv_cb);
        			vif.axi_drv_cb.arvalid<=1'b1;           
    				vif.axi_drv_cb.arid<=req.arid;
    				vif.axi_drv_cb.araddr<=req.araddr;
   				vif.axi_drv_cb.arlen<=req.arlen;
    				vif.axi_drv_cb.arsize<=req.arsize;
   				vif.axi_drv_cb.arburst<=req.arburst;
    			@(vif.axi_drv_cb);

    			wait(vif.axi_drv_cb.arready)
   				 vif.axi_drv_cb.arvalid<=1'b0;
  			repeat(req.delay_cycles)
      				@(vif.axi_drv_cb);
  		end
	endtask
	task read_data_channel(axi_trans req);
  		begin
   			 repeat(req.arlen +1'b1)
      				begin
       					 @(vif.axi_drv_cb);
        					vif.axi_drv_cb.rready<=1'b1;
        				 @(vif.axi_drv_cb);

       					 wait(vif.axi_drv_cb.rvalid)
       						 vif.axi_drv_cb.rready<=1'b0;
       					 repeat(req.delay_cycles)
         					 @(vif.axi_drv_cb);
      				end
    		end
	endtask

endclass



