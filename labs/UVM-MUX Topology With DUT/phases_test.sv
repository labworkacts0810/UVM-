class phases_test extends uvm_test;

    `uvm_component_utils(phases_test)
    
    environment env_h;
    mem_sequence seq_h;
    
    function new(string name,uvm_component parent);
            super.new(name,parent);    
        endfunction
    
        function void build_phase(uvm_phase phase);
            env_h = environment::type_id::create("env_h",this);
        endfunction
    endclass
