class ahb_sequence_base extends uvm_sequence#(ahb_trans) ;
	`uvm_object_utils(ahb_sequence_base)
	
	function new(string name="ahb_sequence_base");
		super.new(name);
	endfunction
	
endclass 

class ahb_sequence extends ahb_sequence_base;
	`uvm_object_utils(ahb_sequence)
	
	env_config env_cfgh;

	function new(string name="ahb_sequence");
		super.new(name);
	endfunction
	
	task body();

		req=ahb_trans::type_id::create("req");

		if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
	repeat((2*(env_cfgh.ahb_lenth)))
		begin
			start_item(req);
				assert(req.randomize() with {delay_cycles==2;});
			finish_item(req);
		end
	
	endtask

endclass

class ahb_sequence1 extends ahb_sequence_base;
	`uvm_object_utils(ahb_sequence1)
	
	env_config env_cfgh;
	function new(string name="ahb_sequence1");
		super.new(name);
	endfunction
	
	task body();

		req=ahb_trans::type_id::create("req");

		if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",env_cfgh))
			`uvm_fatal(get_type_name(),"HAVE YOU SET ENVIRONMENT_CONFIGURATION ?")
	repeat((2*((env_cfgh.ahb_lenth))))
		begin
			start_item(req);
				assert(req.randomize() with {delay_cycles==2;resp==0;});
			finish_item(req);
		end
	
	endtask

endclass
