class axi_sequence extends uvm_sequence#(axi_trans);
	
	`uvm_object_utils(axi_sequence)
axi_trans req;

	function new(string name="axi_sequence");	
		super.new(name);
	endfunction
	
	task body();
		super.body();
	endtask
endclass

//------------------------1)FIXED WRITE SEQUENCE-------------------------------//

class axi_fixed_write_sequence extends axi_sequence;
	`uvm_object_utils(axi_fixed_write_sequence)
	
	env_config env_cfgh;
axi_trans req;

	function new(string name="axi_fixed_write_sequence");	
		super.new(name);
	endfunction
	
	task body();
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{awburst==2'd0;awvalid==1;arvalid==0;wvalid==1;awlen inside{[0:15]};});
		finish_item(req);
			end
	endtask

endclass


//------------------------2)FIXED READ SEQUENCE-------------------------------//

class axi_fixed_read_sequence extends axi_sequence;
	`uvm_object_utils(axi_fixed_read_sequence)
	
	env_config env_cfgh;
axi_trans req;

	function new(string name="axi_fixed_read_sequence");	
		super.new(name);
	endfunction
	
	task body();
 $display("FRDH SEQUENCE STARTED");
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{arburst==2'd0;awvalid==0;arvalid==1;wvalid==0;arlen inside {[0:15]};});
		finish_item(req);
			end
	endtask

endclass
//------------------------3)INCREMENT WRITE SEQUENCE-------------------------------//

class axi_increment_write_sequence extends axi_sequence;
	`uvm_object_utils(axi_increment_write_sequence)
	
	env_config env_cfgh;
axi_trans req;


	function new(string name="axi_increment_write_sequence");	
		super.new(name);
	endfunction
	
	task body();
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{awburst==2'd1;awvalid==1;arvalid==0;wvalid==0;awlen==env_cfgh.ahb_lenth;});
		finish_item(req);
			end
	endtask

endclass
//------------------------4)INCREMENT READ SEQUENCE-------------------------------//

class axi_increment_read_sequence extends axi_sequence;
	`uvm_object_utils(axi_increment_read_sequence)
	
	env_config env_cfgh;
axi_trans req;


	function new(string name="axi_increment_read_sequence");	
		super.new(name);
	endfunction
	
	task body();
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{arburst==2'd1;awvalid==0;arvalid==1;wvalid==0;arlen==env_cfgh.ahb_lenth;});
		finish_item(req);
			end
	endtask

endclass//------------------------5)WRAP TYPE WRITE SEQUENCE-------------------------------//

class axi_wrap_write_sequence extends axi_sequence;
	`uvm_object_utils(axi_wrap_write_sequence)
	
	env_config env_cfgh;
axi_trans req;


	function new(string name="axi_wrap_write_sequence");	
		super.new(name);
	endfunction
	
	task body();
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{awburst==2'd2;awvalid==1;arvalid==0;wvalid==1;awlen inside {1,3,7,15};});
		finish_item(req);
			end
	endtask

endclass
//------------------------6)WRAP TYPE READ SEQUENCE-------------------------------//

class axi_wrap_read_sequence extends axi_sequence;
	`uvm_object_utils(axi_wrap_read_sequence)
	
	env_config env_cfgh;
axi_trans req;


	function new(string name="axi_wrap_read_sequence");	
		super.new(name);
	endfunction
	
	task body();
	if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
		`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
		repeat(1)
			begin
		req=axi_trans::type_id::create("req");

		start_item(req);
			assert(req.randomize() with{arburst==2'd2;awvalid==0;arvalid==1;wvalid==0;arlen inside{1,3,7,15};});
		finish_item(req);
			end
	endtask

endclass

