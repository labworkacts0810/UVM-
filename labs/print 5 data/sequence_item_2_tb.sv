    //`include "uvm_pkg.sv"
    `include "uvm_macros.svh"
        import uvm_pkg::*;
    `include "sequence_item_2.sv"

module seq_item_tb;
//handle 
    mem_seq_item seq_item;
	
        initial begin
		seq_item = mem_seq_item::type_id::create("seq_item");
		repeat (3)begin
		seq_item.randomize();
			seq_item.print();	
		end
          end  
endmodule
