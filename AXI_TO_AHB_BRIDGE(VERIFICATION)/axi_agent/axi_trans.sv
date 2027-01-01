class axi_trans extends uvm_sequence_item;
	
	`uvm_object_utils(axi_trans)
	
	// rand bit aresetn;
   //aw channel
   	rand bit [7:0] awid;
   	rand bit [31:0] awaddr;
   	rand bit [3:0] awlen;
   	rand bit [2:0] awsize;
   	rand bit [1:0] awburst;
   	rand bit awvalid;
   	bit awready;
   //w channel
   	rand bit [7:0] wid;
   	rand bit [63:0] wdata[];
   	rand bit [7:0] wstrb[];
   	rand bit wlast;
   	rand bit wvalid;
   	bit wready;
   //ar channel
   	rand bit [7:0] arid;
   	rand bit [31:0] araddr;
   	rand bit [3:0] arlen;
   	rand bit [2:0] arsize;
   	rand bit [1:0] arburst;
   	rand bit arvalid;
  	bit arready;
   //b response
   	rand bit [7:0] bid;
    bit [1:0] bresp;
   	 bit bvalid;
   	 bit bready;
   //r response
   	 rand bit [7:0] rid;
   	  bit [63:0] rdata[];
   	 bit [1:0] rresp[];
   	 bit rlast;
   	  bit rvalid;
       	 bit rready;
	
	bit [63:0] temp_wdata;
bit [63:0] temp_rdata;

	
	int delay_cycles=1;
//	foreach(wdata[i])
//		begin
//	constraint hhhh {rdata[i]==temp_rdata;}
//		end
	constraint write_id{ wid == awid;bid==wid;}

//	constraint write_id_c {wid == awid;}

	constraint read_id_c{rid == arid ;}
		
	constraint arburst_c {arburst inside {0,1,2};}
	
	constraint awburst_c {awburst inside {0,1,2};}

	constraint arsize_c {arsize inside {0,1,2,3};}

	constraint awsize_c {awsize inside {0,1,2,3};}
	
	constraint write_align1_c {((awburst == 2'b10) && awsize==1) -> awaddr%2==0;}

	constraint write_align2_c {((awburst == 2'b10) && awsize==2) -> awaddr%4==0;}

	constraint write_align3_c {((awburst == 2'b10) && awsize==3) -> awaddr%8==0;}

	constraint read_align1_c {((arburst == 2'b10) && arsize==1) -> araddr%2==0;}

	constraint read_align2_c {((arburst == 2'b10) && arsize==2) -> araddr%4==0;}

	constraint read_align3_c {((arburst == 2'b10) && arsize==3) -> araddr%8==0;}
	constraint wdata_c {wdata.size==awlen+1;}
constraint awlen_c {awlen inside {[0:15]};}
constraint arlen_c {arlen inside {[0:15]};}

	function new(string name="axi_trans");
		super.new(name);
	endfunction

	function void post_randomize();
		
		int j=0;
		bit[31:0]start_address = awaddr ;
		int number_of_bytes = 2**(awsize);
		int burst_length = awlen+1 ;
		bit [31:0]aligned_address =(start_address/number_of_bytes)*number_of_bytes;
		wstrb=new[awlen+1];
	//un_aligned claculation
		for(int i=(start_address%8);i<((aligned_address%8)+number_of_bytes);i++)
			begin
				wstrb[j][i]=1'b1;
			end
		for(int l=1;l<burst_length;l++)
			begin
				aligned_address=aligned_address+number_of_bytes;
				j++;
				for(int k=(aligned_address%8);k<((aligned_address%8)+number_of_bytes);k++)
					begin
						wstrb[j][k]=1'b1;
					end
			end
	endfunction

	function void do_print(uvm_printer printer);
		super.do_print(printer);
		
	//	printer.print_field("ARESETN",this.aresetn,1,UVM_DEC);
		printer.print_field("AWID",this.awid,8,UVM_DEC);
		printer.print_field("AWADDR",this.awaddr,32,UVM_DEC);
		printer.print_field("AWLEN",this.awlen,8,UVM_DEC);
		printer.print_field("AWSIZE",this.awsize,3,UVM_DEC);
		printer.print_field("AWBURST",this.awburst,2,UVM_DEC);
		printer.print_field("AWVALID",this.awvalid,1,UVM_DEC);
		printer.print_field("AWREADY",this.awready,1,UVM_DEC);

		printer.print_field("WID",this.wid,8,UVM_DEC);
		foreach(wdata[i])
			begin
				printer.print_field($sformatf("WDATA[%0d]",i),this.wdata[i],64,UVM_DEC);
			end
		foreach(wstrb[i])
			begin
				printer.print_field($sformatf("WSTRB[%0d]",i),this.wstrb[i],8,UVM_BIN);
			end
	//	printer.print_field("WSTRB",this.wstrb,8,UVM_DEC);
		printer.print_field("WLAST",this.wlast,1,UVM_DEC);
		printer.print_field("WVALID",this.wvalid,1,UVM_DEC);
		printer.print_field("WREADY",this.wready,1,UVM_DEC);

		printer.print_field("ARID",this.arid,8,UVM_DEC);
		printer.print_field("ARADDR",this.araddr,32,UVM_DEC);
		printer.print_field("ARLEN",this.arlen,8,UVM_DEC);
		printer.print_field("ARSIZE",this.arsize,3,UVM_DEC);
		printer.print_field("ARBURST",this.arburst,2,UVM_DEC);
		printer.print_field("ARVALID",this.arvalid,1,UVM_DEC);
		printer.print_field("ARREADY",this.arready,1,UVM_DEC);

		printer.print_field("BID",this.bid,8,UVM_DEC);
		printer.print_field("BRESP",this.bresp,2,UVM_DEC);
		printer.print_field("BVALID",this.bvalid,1,UVM_DEC);
		printer.print_field("BREADY",this.bready,1,UVM_DEC);

		printer.print_field("RID",this.rid,8,UVM_DEC);
	//	printer.print_field("RDATA",this.rdata,64,UVM_DEC);
	//	printer.print_field("RRESP",this.rresp,2,UVM_DEC);
		foreach(rdata[i])
			printer.print_field($sformatf("RDATA[%0d]",i),this.rdata[i],64,UVM_DEC);
		foreach(rresp[i])
			printer.print_field("RRESP",this.rresp[i],2,UVM_DEC);

		printer.print_field("RLAST",this.rlast,1,UVM_DEC);
		printer.print_field("RVALID",this.rvalid,1,UVM_DEC);
		printer.print_field("RREADY",this.rready,1,UVM_DEC);
	
	endfunction
	
endclass

	

/*	
	
class axi_trans extends uvm_sequence_item;

    `uvm_object_utils(axi_trans)

    // Write address channel
    rand bit [7:0]  awid;
    rand bit [31:0] awaddr;
    rand bit [3:0]  awlen;
    rand bit [2:0]  awsize;
    rand bit [1:0]  awburst;
    rand bit        awvalid;
         bit        awready;

    // Write data channel
    rand bit [7:0]  wid;
    rand bit [63:0] wdata[];
         bit [7:0]  wstrb[];
    rand bit        wlast;
    rand bit        wvalid;
         bit        wready;

    // Read address channel
    rand bit [7:0]  arid;
    rand bit [31:0] araddr;
    rand bit [3:0]  arlen;
    rand bit [2:0]  arsize;
    rand bit [1:0]  arburst;
    rand bit        arvalid;
         bit        arready;

    // Write response channel
    rand bit [7:0] bid;
         bit [1:0] bresp;
         bit       bvalid;
         bit       bready;

    // Read response channel
    rand bit [7:0]  rid;
         bit [63:0] rdata[];
         bit [1:0]  rresp[];
         bit        rlast;
         bit        rvalid;
         bit        rready;

    bit [63:0] temp_wdata;
    bit [63:0] temp_rdata;

    int delay_cycles = 1;

    constraint write_id {
        wid == awid;
        bid == wid;
    }

    constraint read_id_c {
        rid == arid;
    }

    constraint arburst_c {
        arburst inside {2'b00, 2'b01, 2'b10};
    }

    constraint awburst_c {
        awburst inside {2'b00, 2'b01, 2'b10};
    }

    constraint arsize_c {
        arsize inside {3'd0, 3'd1, 3'd2, 3'd3};
    }

    constraint awsize_c {
        awsize inside {3'd0, 3'd1, 3'd2, 3'd3};
    }

    constraint write_wrap_len_c {
        (awburst == 2'b10) ->
            (awlen inside {4'd1, 4'd3, 4'd7, 4'd15});
    }

    constraint read_wrap_len_c {
        (arburst == 2'b10) ->
            (arlen inside {4'd1, 4'd3, 4'd7, 4'd15});
    }

    constraint write_wrap_align_c {
        (awburst == 2'b10) ->
            (awaddr % (1 << awsize) == 0);
    }

    constraint read_wrap_align_c {
        (arburst == 2'b10) ->
            (araddr % (1 << arsize) == 0);
    }

    constraint wdata_size_c {
        wdata.size() == awlen + 1;
    }

    function new(string name = "axi_trans");
        super.new(name);
    endfunction

    function void post_randomize();
        int unsigned bytes_per_beat;
        int unsigned burst_length;
        int unsigned beat;
        int unsigned lane;

        longint unsigned start_address;
        longint unsigned aligned_address;
        longint unsigned wrap_span;
        longint unsigned wrap_boundary;
        longint unsigned beat_address;
        longint unsigned first_byte;
        longint unsigned last_byte;
        longint unsigned byte_address;

        bytes_per_beat = 1 << awsize;
        burst_length   = awlen + 1;
        start_address  = awaddr;
        aligned_address =
            (start_address / bytes_per_beat) * bytes_per_beat;
        wrap_span     = bytes_per_beat * burst_length;
        wrap_boundary = (start_address / wrap_span) * wrap_span;

        wstrb = new[burst_length];

        for (beat = 0; beat < burst_length; beat++) begin
            wstrb[beat] = '0;

            case (awburst)
                2'b00: beat_address = start_address; // FIXED
                2'b01: begin                          // INCR
                    if (beat == 0)
                        beat_address = start_address;
                    else
                        beat_address =
                            aligned_address + beat * bytes_per_beat;
                end
                2'b10: begin                          // WRAP
                    beat_address = wrap_boundary +
                        ((start_address - wrap_boundary +
                          beat * bytes_per_beat) % wrap_span);
                end
                default: beat_address = start_address;
            endcase

            if ((beat == 0) || (awburst == 2'b00)) begin
                first_byte = start_address;
                last_byte  = aligned_address + bytes_per_beat - 1;
            end
            else begin
                first_byte = beat_address;
                last_byte  = beat_address + bytes_per_beat - 1;
            end

            for (byte_address = first_byte;
                 byte_address <= last_byte;
                 byte_address++) begin
                lane = byte_address % 8;
                wstrb[beat][lane] = 1'b1;
            end
        end
    endfunction

    function void do_print(uvm_printer printer);
        super.do_print(printer);

        printer.print_field("AWID",    awid,    8,  UVM_DEC);
        printer.print_field("AWADDR",  awaddr,  32, UVM_HEX);
        printer.print_field("AWLEN",   awlen,   4,  UVM_DEC);
        printer.print_field("AWSIZE",  awsize,  3,  UVM_DEC);
        printer.print_field("AWBURST", awburst, 2,  UVM_BIN);
        printer.print_field("AWVALID", awvalid, 1,  UVM_DEC);
        printer.print_field("AWREADY", awready, 1,  UVM_DEC);

        printer.print_field("WID", wid, 8, UVM_DEC);
        foreach (wdata[i])
            printer.print_field($sformatf("WDATA[%0d]", i),
                                wdata[i], 64, UVM_HEX);
        foreach (wstrb[i])
            printer.print_field($sformatf("WSTRB[%0d]", i),
                                wstrb[i], 8, UVM_BIN);
        printer.print_field("WLAST",  wlast,  1, UVM_DEC);
        printer.print_field("WVALID", wvalid, 1, UVM_DEC);
        printer.print_field("WREADY", wready, 1, UVM_DEC);

        printer.print_field("ARID",    arid,    8,  UVM_DEC);
        printer.print_field("ARADDR",  araddr,  32, UVM_HEX);
        printer.print_field("ARLEN",   arlen,   4,  UVM_DEC);
        printer.print_field("ARSIZE",  arsize,  3,  UVM_DEC);
        printer.print_field("ARBURST", arburst, 2,  UVM_BIN);
        printer.print_field("ARVALID", arvalid, 1,  UVM_DEC);
        printer.print_field("ARREADY", arready, 1,  UVM_DEC);

        printer.print_field("BID",    bid,    8, UVM_DEC);
        printer.print_field("BRESP",  bresp,  2, UVM_BIN);
        printer.print_field("BVALID", bvalid, 1, UVM_DEC);
        printer.print_field("BREADY", bready, 1, UVM_DEC);

        printer.print_field("RID", rid, 8, UVM_DEC);
        foreach (rdata[i])
            printer.print_field($sformatf("RDATA[%0d]", i),
                                rdata[i], 64, UVM_HEX);
        foreach (rresp[i])
            printer.print_field($sformatf("RRESP[%0d]", i),
                                rresp[i], 2, UVM_BIN);
        printer.print_field("RLAST",  rlast,  1, UVM_DEC);
        printer.print_field("RVALID", rvalid, 1, UVM_DEC);
        printer.print_field("RREADY", rready, 1, UVM_DEC);
    endfunction

endclass
*/
