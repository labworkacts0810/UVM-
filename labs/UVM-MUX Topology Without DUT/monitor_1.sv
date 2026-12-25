class monitor_1 extends uvm_monitor;

    `uvm_component_utils(monitor_1)

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

endclass
