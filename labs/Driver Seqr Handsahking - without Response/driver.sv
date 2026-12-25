class driver extends uvm_driver#(seq_item);
  `uvm_component_utils(driver)
  
  function new(string name = "driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  

  task run_phase (uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      #50; 
      seq_item_port.item_done();

    end
  endtask
endclass