class sequence_item extends uvm_sequence_item;

    rand bit sel;
    rand bit i1;
	rand bit i0;
  

    function new(string name = "");
        super.new(name); 
    endfunction
    
    `uvm_object_utils_begin(sequence_item)
    `uvm_field_int(sel,UVM_DEC)
	`uvm_field_int(i1,UVM_DEC)
    `uvm_field_int(i0,UVM_DEC)
    `uvm_object_utils_end
    
    
   
endclass
