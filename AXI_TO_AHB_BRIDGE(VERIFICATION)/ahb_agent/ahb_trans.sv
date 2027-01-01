class ahb_trans extends uvm_sequence_item;
	
	`uvm_object_utils(ahb_trans)

	  // rand bit hresetn;
   //ahb output 
    bit [31:0]	haddr;
    bit [1:0] 	htrans;
    bit		hwrite;
    bit [2:0]  	hsize;
    bit  [2:0] 	hburst;
    bit [63:0] 	hwdata;
    bit         hbusreq;
    bit         hlock;
   //ahb input
   rand bit [63:0]hrdata;
   bit       hready;
     bit  [1:0]hresp;
     bit       hgrant;
  bit [3:0] hmaster;
	rand bit [1:0]delay_cycles;
	rand enum {okay,okay_with_wait_state,error}resp;
 
	constraint delay_c{delay_cycles inside {[0:3]};}
//	constraint hrespXresp {hresp == resp ; }
	constraint h_resp_c {hresp inside {[0:1]};}

	function new(string name="ahb_trans");
		super.new(name);
	endfunction

	function void do_print(uvm_printer printer);
		super.do_print(printer);
		
	//	printer.print_field("HRESETN",this.hresetn,1,UVM_DEC);
		printer.print_field("HADDR",this.haddr,32,UVM_DEC);
		printer.print_field("HTRANS",this.htrans,2,UVM_DEC);
		printer.print_field("HWRITE",this.hwrite,1,UVM_DEC);
		printer.print_field("HSIZE",this.hsize,3,UVM_DEC);
		printer.print_field("HBURST",this.hburst,3,UVM_DEC);
		printer.print_field("HWDATA",this.hwdata,64,UVM_HEX);
		printer.print_field("HBUSREQ",this.hbusreq,1,UVM_DEC);
		printer.print_field("HLOCK",this.hlock,1,UVM_DEC);
		printer.print_field("HRDATA",this.hrdata,64,UVM_HEX);
		printer.print_field("HREADY",this.hready,1,UVM_DEC);
		printer.print_field("HRESP",this.hresp,2,UVM_DEC);
		printer.print_field("HGRANT",this.hgrant,1,UVM_DEC);
		printer.print_field("HMASTER",this.hmaster,4,UVM_DEC);
		printer.print_field("RESP",this.resp,2,UVM_DEC);
	
	endfunction

endclass

