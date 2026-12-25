class base_seq extends uvm_sequence #(seq_item);
  seq_item req;
  `uvm_object_utils(base_seq)
  
  function new (string name = "base_seq");
    super.new(name);
  endfunction

 endclass

// Seq  01- all the 5 stepd are implemented 
class seq_1 extends base_seq;
  seq_item req;
  `uvm_object_utils(seq_1)
  
  function new (string name = "seq_1");
    super.new(name);
  endfunction

  task body();
    `uvm_info(get_type_name(), "sequence 1: Inside Body", UVM_LOW);
    req = seq_item::type_id::create("req");
    wait_for_grant();
    assert(req.randomize());
    send_request(req);
    `uvm_info(get_type_name(), "Before wait_for_item_done", UVM_LOW);
    wait_for_item_done();
    `uvm_info(get_type_name(), "After wait_for_item_done", UVM_LOW);
  endtask
endclass

//seq 02- implement `uvm_do()

//seq 03- implement `uvm_create(), `uvm_send(), 

//seq 04- implement `uvm_create(), `uvm_rand_send()

//seq 05- implement `uvm_do_with(req,{req.wr_en == 1;})
 
//seq 06- implement `uvm_create(), `uvm_rand_send_with(req,{req.rd_en == 1;})

//seq 07- implement wait_for_grant(), randomize(), send_request()

  