
`include "uvm_macros.svh"
import uvm_pkg::*;
`include "prac_sequence_item.sv"


module prac_seq_item_tb;
prac_sequence_item seq_item,seq_item1;
initial begin
    seq_item = prac_sequence_item::type_id::create("seq_item");
    seq_item1 = prac_sequence_item::type_id::create("seq_item1");
	
     seq_item.array1 = new[10];
     seq_item.car = "phani,shashi,nitin,sravan";
	 
     seq_item1.array1 = new[10];
     seq_item1.car = "shiva,nagesh,anil,divya";
	 
	seq_item.que = '{10,25,36,5,6};
	seq_item.que.push_front(8);
    //seq_item.que.pop_front();
    seq_item.que.push_back(6);
    assert(seq_item.randomize());
    assert(seq_item1.randomize());
    seq_item.print();
    seq_item1.print();
   if(seq_item.compare(seq_item1))
    `uvm_info("","matching",UVM_HIGH)
    else
    `uvm_info("","not_matching",UVM_HIGH)
    seq_item.copy(seq_item1);
    if(seq_item.compare(seq_item1))
    `uvm_info("","matching",UVM_HIGH)
    else
    `uvm_info("","not_matching",UVM_HIGH)
	seq_item.print();
    seq_item1.print();

    end

endmodule
