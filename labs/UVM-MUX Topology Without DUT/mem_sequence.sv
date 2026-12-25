class mem_sequence extends uvm_sequence#(sequence_item);
    `uvm_object_utils(mem_sequence)

    function new(string name = "mem_sequence");
        super.new(name);
    endfunction
endclass

