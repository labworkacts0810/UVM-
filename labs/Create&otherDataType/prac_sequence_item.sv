class prac_sequence_item extends uvm_object;
 rand bit[3:0]array[5];
rand bit[4:0]array1[];
 string car;
       	int que[$];
typedef enum {mango,strawberry,orange}fruits;
 randc fruits fr[3];

`uvm_object_utils_begin(prac_sequence_item)
   `uvm_field_sarray_int(array,UVM_ALL_ON+UVM_HEX+UVM_TIME)
   `uvm_field_array_int(array1,UVM_ALL_ON+UVM_BIN)
   `uvm_field_string(car,UVM_ALL_ON|UVM_STRING)
    `uvm_field_sarray_enum(fruits,fr,UVM_ALL_ON)
	`uvm_field_queue_int(que,UVM_ALL_ON)
`uvm_object_utils_end

function new(string name = "prac_sequence_item");
    super.new(name);
endfunction
endclass
