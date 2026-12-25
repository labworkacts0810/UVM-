`include "uvm_macros.svh"
        import uvm_pkg::*;
    `include "seq_item5.sv"

module seq_item_tb;
    mem_seq_item seq_item,seq_item1;
 initial begin
      seq_item = mem_seq_item::type_id::create("seq_item");
      seq_item.randomize(); //generation of transaction or data or frame or packet 
	  seq_item.print();
	 //clone method

	$cast(seq_item1,seq_item.clone());
	
	 if(seq_item.compare(seq_item1))
	     `uvm_error("TRUE CONDITION","seq_item matching with seq_item1")
         //`uvm_info("TRUE CONDITION","[after_copy]seq_item matching with seq_item1", UVM_LOW)
   	   else
         `uvm_error("get_full_name","seq_item is not matching with seq_item1")

	// seq_item.print();
	 seq_item1.print();

	 seq_item1.addr = 4'd15;
	 seq_item1.wdata = 8'd40;

	//`uvm_info("","Printing seq_item", UVM_LOW)
  	 seq_item.print();
	// `uvm_info("","Printing seq_item1", UVM_LOW)
    seq_item1.print();
	
  end
endmodule

