class ahb_rst_trans extends uvm_sequence_item;

	`uvm_object_utils(ahb_rst_trans)
	
	 bit hresetn;
//	rand bit rvalid;
//	rand bit bvalid;
	function new(string name="ahb_rst_trans");
		super.new(name);
	endfunction
	
	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("HRESETN",this.hresetn,1,UVM_BIN);
	//	printer.print_field("RVALID",this.rvalid,1,UVM_BIN);
	//	printer.print_field("BVALID",this.bvalid,1,UVM_BIN);

	endfunction

endclass