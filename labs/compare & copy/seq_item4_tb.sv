`include "uvm_macros.svh"
        import uvm_pkg::*;
    `include "seq_item4.sv"

module seq_item_tb;
    mem_seq_item seq_item,seq_item1;
 initial begin
      seq_item = mem_seq_item::type_id::create("seq_item");
      seq_item1 = mem_seq_item::type_id::create("seq_item1");
      seq_item.randomize();
      seq_item1.randomize();
	 //compare before copy
	  seq_item.print();
	  seq_item1.print();

	  if(seq_item.compare(seq_item1))
         `uvm_info("TRUE CONDITION","[before_copy]seq_item matching with seq_item1", UVM_LOW)
   	   else
         `uvm_error("FALSE CONDITION FOR COMPARE METHOD","seq_item is not matching with seq_item1")

	 
	 seq_item1.copy(seq_item);

	// compare after copy

	  seq_item.print();
	  seq_item1.print();

	  if(seq_item.compare(seq_item1))
         `uvm_info("TRUE CONDITION","[after_copy]seq_item matching with seq_item1", UVM_LOW)
   	   else
         `uvm_error("get_full_name","seq_item is not matching with seq_item1")
	
	  

	end
endmodule


