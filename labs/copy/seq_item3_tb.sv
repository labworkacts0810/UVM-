 `include "uvm_macros.svh"
  import uvm_pkg::*;
 `include "seq_item3.sv"

module seq_item_tb;
    mem_seq_item seq_item,seq_item1;
 initial begin
      seq_item = mem_seq_item::type_id::create("seq_item");
      seq_item1 = mem_seq_item::type_id::create("seq_item1");
      seq_item.randomize();
      seq_item1.randomize();
	 // prints before copy
     	 seq_item.print();  
     	 seq_item1.print();
        `uvm_info("seq_item","before_copy",UVM_LOW)
     	 seq_item1.copy(seq_item); // copy_method
	// prints after copy
	        seq_item.print();  
            seq_item1.print();
			
			seq_item.addr = 4'd15;
	 seq_item.wdata = 8'd40;
	 
	  seq_item.print();  
            seq_item1.print();
        `uvm_info("seq_item","after_copy",UVM_LOW)
   end
endmodule

	
