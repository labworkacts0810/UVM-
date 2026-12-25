class mem_seq_item extends uvm_sequence_item;

    rand bit [3:0] addr;
    rand bit       wr_en;
    rand bit       rd_en;
    rand bit [7:0] wdata;
     bit [7:0] rdata;
    
    //Utility and Field macros,
    `uvm_object_utils_begin(mem_seq_item)
      `uvm_field_int(addr,UVM_HEX|UVM_ALL_ON) // field_macros + radix + flags
      `uvm_field_int(wr_en,UVM_HEX|UVM_ALL_ON)
      `uvm_field_int(rd_en,UVM_HEX|UVM_DEFAULT)
      `uvm_field_int(wdata,UVM_HEX|UVM_NOCOMPARE)
    `uvm_object_utils_end
    
    //Constructor
    function new(string name = "mem_seq_item");
      super.new(name); 
    endfunction
    
    constraint wr_rd_c { wr_en != rd_en; }
    constraint wdata_range {wdata inside {[10:20]};}
    
  endclass
