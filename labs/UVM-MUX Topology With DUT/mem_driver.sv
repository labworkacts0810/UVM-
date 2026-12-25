class mem_driver extends uvm_driver #(sequence_item);
	
	`uvm_component_utils(mem_driver)

 function new(string name, uvm_component parent);
        super.new(name,parent);    
    endfunction
function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
        `uvm_info(get_full_name(),"END OF ELABORATION",UVM_LOW)
        `uvm_info("ENVIRONMENT","ENVIRONMENT FUNCTION",UVM_HIGH)
    endfunction
    
endclass    
