class base_test extends uvm_test;
  env env_o;
  base_seq bseq;

  `uvm_component_utils(base_test)
  
  function new(string name = "base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env_o = env::type_id::create("env_o", this);
  endfunction
 
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    bseq = base_seq::type_id::create("bseq");    
    bseq.start(env_o.agt.seqr);
    phase.drop_objection(this);
  endtask
endclass

//Run the Seq 1 with testcase 1 
class test1 extends uvm_test;
  env env_o;
  seq_1 bs1;

  `uvm_component_utils(test1)
  
  function new(string name = "test1", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env_o = env::type_id::create("env_o", this);
  endfunction
 
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    bs1 = seq_1::type_id::create("seq_1");    
    bs1.start(env_o.agt.seqr);
    phase.drop_objection(this);
  endtask
endclass

//Run the Seq 2 with testcase 2 

//Run the Seq 3 with testcase 3 

//Run the Seq 4 with testcase 4

//Run the Seq 5 with testcase 5 

//Run the Seq 6 with testcase 6

//Run the Seq 7 with testcase 7 

