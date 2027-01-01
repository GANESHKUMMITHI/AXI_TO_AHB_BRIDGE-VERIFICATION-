class axi_rst_trans extends uvm_sequence_item;

	`uvm_object_utils(axi_rst_trans)
	
	rand bit aresetn;
	//bit bvalid;
	 //bit rvalid;

	function new(string name="axi_rst_trans");
		super.new(name);
	endfunction
	
	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("ARESETN",this.aresetn,1,UVM_BIN);
	//	printer.print_field("BVALID",this.bvalid,1,UVM_BIN);
	//	printer.print_field("RVALID",this.rvalid,1,UVM_BIN);
	endfunction

endclass