class ahb_rst_sequence extends uvm_sequence #(ahb_rst_trans);
	
	`uvm_object_utils(ahb_rst_sequence)
	
	function new(string name="ahb_rst_sequence");
		super.new(name);
	endfunction
	
	task body();
		//super.body();
			req=ahb_rst_trans::type_id::create("req");
			start_item(req);
			//	assert(req.randomize());
				req.hresetn = 1'b0;
			finish_item(req);
	endtask

endclass