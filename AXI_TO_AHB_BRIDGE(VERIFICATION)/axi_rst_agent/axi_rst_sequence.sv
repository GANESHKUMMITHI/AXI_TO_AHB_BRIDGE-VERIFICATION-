class axi_rst_sequence extends uvm_sequence #(axi_rst_trans);
	
	`uvm_object_utils(axi_rst_sequence)
	
	function new(string name="axi_rst_sequence");
		super.new(name);
	endfunction
	
	task body();
	//	super.body();
			req=axi_rst_trans::type_id::create("req");
			start_item(req);
				assert(req.randomize() );
			finish_item(req);	
	
	endtask

endclass